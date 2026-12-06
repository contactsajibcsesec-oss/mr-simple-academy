-- v2.0-migration.sql: Custom Exam Availability Window (window_hours)

-- 1. Add window_hours column to public.exams (default 12 hours)
ALTER TABLE public.exams
  ADD COLUMN IF NOT EXISTS window_hours integer NOT NULL DEFAULT 12;

-- 2. Update admin_schedule_template to accept p_window_hours
CREATE OR REPLACE FUNCTION public.admin_schedule_template(
  p_template_id uuid,
  p_starts_at timestamptz,
  p_duration_minutes integer,
  p_student_ids uuid[],
  p_window_hours integer DEFAULT 12
)
RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = ''
AS $$
DECLARE
  t public.exam_templates%rowtype;
  eid uuid;
  assigned_count integer := 0;
  q record;
  new_qid uuid;
  v_window_hours integer := GREATEST(1, COALESCE(p_window_hours, 12));
BEGIN
  IF NOT public.is_academy_admin() THEN RAISE EXCEPTION 'Not authorized'; END IF;
  SELECT * INTO t FROM public.exam_templates WHERE id = p_template_id;
  IF t.id IS NULL THEN RAISE EXCEPTION 'Question Bank exam not found'; END IF;
  IF p_starts_at IS NULL OR p_duration_minutes IS NULL OR p_duration_minutes < 1 THEN
    RAISE EXCEPTION 'Invalid exam schedule';
  END IF;
  IF coalesce(array_length(p_student_ids, 1), 0) = 0 THEN
    RAISE EXCEPTION 'Select at least one student';
  END IF;

  INSERT INTO public.exams(title, subject, description, starts_at, duration_minutes, window_hours, total_marks, is_published)
  VALUES (t.title, t.subject, t.description, p_starts_at, p_duration_minutes, v_window_hours, t.total_marks, true)
  RETURNING id INTO eid;

  INSERT INTO public.exam_students(exam_id, student_id)
  SELECT eid, s.id FROM public.students s WHERE s.id = ANY(p_student_ids) AND s.is_active
  ON CONFLICT DO NOTHING;
  GET DIAGNOSTICS assigned_count = ROW_COUNT;
  IF assigned_count = 0 THEN RAISE EXCEPTION 'No active students selected'; END IF;

  FOR q IN SELECT * FROM public.template_questions WHERE template_id = p_template_id ORDER BY created_at LOOP
    INSERT INTO public.exam_questions(exam_id, question_text, question_type, options, correct_answer, marks, explanation, created_at)
    VALUES (eid, q.question_text, q.question_type, q.options, q.correct_answer, q.marks, q.explanation, q.created_at)
    RETURNING id INTO new_qid;

    INSERT INTO public.exam_question_files(question_id, storage_path, file_name, mime_type, created_at)
    SELECT new_qid, tf.storage_path, tf.file_name, tf.mime_type, tf.created_at
    FROM public.template_question_files tf WHERE tf.question_id = q.id;
  END LOOP;

  RETURN jsonb_build_object('success', true, 'exam_id', eid, 'assigned_count', assigned_count);
END $$;

-- 3. Update admin_list_exams to return window_hours
CREATE OR REPLACE FUNCTION public.admin_list_exams()
RETURNS jsonb LANGUAGE plpgsql SECURITY DEFINER SET search_path = ''
AS $$
BEGIN
  IF NOT public.is_academy_admin() THEN RAISE EXCEPTION 'Not authorized'; END IF;
  RETURN coalesce((
    SELECT jsonb_agg(jsonb_build_object(
      'id', e.id,
      'title', e.title,
      'subject', e.subject,
      'description', e.description,
      'starts_at', e.starts_at,
      'duration_minutes', e.duration_minutes,
      'window_hours', e.window_hours,
      'total_marks', e.total_marks,
      'is_published', e.is_published,
      'assigned_count', (SELECT count(*) FROM public.exam_students es WHERE es.exam_id = e.id)
    ) ORDER BY e.starts_at DESC)
    FROM public.exams e
  ), '[]'::jsonb);
END $$;

-- 4. Update student_portal_login to return window_hours
CREATE OR REPLACE FUNCTION public.student_portal_login(p_code text)
RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = ''
AS $$
DECLARE
  s  public.students%rowtype;
  ed jsonb;
  sub_exams jsonb;
BEGIN
  SELECT * INTO s
    FROM public.students
   WHERE is_active
     AND access_code_hash = extensions.crypt(trim(coalesce(p_code,'')), access_code_hash)
   LIMIT 1;
  IF s.id IS NULL THEN RETURN jsonb_build_object('success', false); END IF;

  SELECT coalesce(jsonb_agg(jsonb_build_object(
    'id', e.id,
    'title', e.title,
    'subject', e.subject,
    'description', e.description,
    'starts_at', e.starts_at,
    'duration_minutes', e.duration_minutes,
    'window_hours', e.window_hours,
    'total_marks', e.total_marks,
    'assigned_at', es.assigned_at,
    'attempt_status', (
      SELECT ea.status FROM public.exam_attempts ea
      WHERE ea.exam_id = e.id AND ea.student_id = s.id
      ORDER BY ea.started_at DESC LIMIT 1
    )
  ) ORDER BY e.starts_at DESC),'[]'::jsonb)
  INTO ed
  FROM public.exams e
  JOIN public.exam_students es ON es.exam_id = e.id AND es.student_id = s.id
  WHERE e.is_published
    AND NOT EXISTS (
      SELECT 1 FROM public.exam_attempts ea
       WHERE ea.exam_id = e.id
         AND ea.student_id = s.id
         AND ea.status = 'submitted'
    );

  SELECT coalesce(jsonb_agg(jsonb_build_object(
    'attempt_id', a.id,
    'exam_id', e.id,
    'title', e.title,
    'subject', e.subject,
    'total_marks', e.total_marks,
    'submitted_at', a.submitted_at,
    'mcq_score', a.mcq_score,
    'mcq_total', a.mcq_total
  ) ORDER BY a.submitted_at DESC),'[]'::jsonb)
  INTO sub_exams
  FROM public.exam_attempts a
  JOIN public.exams e ON e.id = a.exam_id
  WHERE a.student_id = s.id
    AND a.status = 'submitted'
    AND a.graded_at IS NULL;

  RETURN jsonb_build_object(
    'success', true,
    'student', jsonb_build_object(
      'id', s.id,
      'name', s.name,
      'class_name', s.class_name,
      'roll_no', s.roll_no,
      'monthly_target', s.monthly_target
    ),
    'exams', ed,
    'submitting_exams', sub_exams
  );
END $$;

-- 5. Permissions & Reload PostgREST schema cache
GRANT EXECUTE ON FUNCTION public.admin_schedule_template(uuid, timestamptz, integer, uuid[], integer) TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_list_exams() TO authenticated;
GRANT EXECUTE ON FUNCTION public.student_portal_login(text) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
