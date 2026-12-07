-- v2.1-migration.sql: Enforce exam start time (starts_at) and availability window (window_hours)

CREATE OR REPLACE FUNCTION public.student_start_exam(p_code text, p_exam_id uuid)
RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = ''
AS $$
DECLARE
  s  public.students%rowtype;
  e  public.exams%rowtype;
  a  public.exam_attempts%rowtype;
  qd jsonb;
  v_window_hours integer;
BEGIN
  SELECT * INTO s
    FROM public.students
   WHERE is_active
     AND access_code_hash = extensions.crypt(trim(coalesce(p_code,'')), access_code_hash)
   LIMIT 1;
  IF s.id IS NULL THEN RAISE EXCEPTION 'Invalid access code'; END IF;

  IF NOT EXISTS(SELECT 1 FROM public.exam_students WHERE exam_id = p_exam_id AND student_id = s.id) THEN
    RAISE EXCEPTION 'You are not assigned to this exam';
  END IF;

  SELECT * INTO e FROM public.exams WHERE id = p_exam_id AND is_published;
  IF e.id IS NULL THEN RAISE EXCEPTION 'Exam not found or unpublished'; END IF;

  -- Block if already submitted
  IF EXISTS(SELECT 1 FROM public.exam_attempts WHERE exam_id = e.id AND student_id = s.id AND status = 'submitted') THEN
    RAISE EXCEPTION 'Already submitted';
  END IF;

  -- Block before scheduled start time
  IF now() < e.starts_at THEN
    RAISE EXCEPTION 'পরীক্ষা এখনো শুরু হয়নি! নির্ধারিত সময়ের পর চেষ্টা করুন।';
  END IF;

  v_window_hours := GREATEST(1, COALESCE(e.window_hours, 12));

  -- Find or create in_progress attempt
  SELECT * INTO a FROM public.exam_attempts WHERE exam_id = e.id AND student_id = s.id AND status = 'in_progress';
  IF a.id IS NULL THEN
    -- Block starting new attempt after availability window expires
    IF now() > (e.starts_at + make_interval(hours => v_window_hours)) THEN
      RAISE EXCEPTION 'পরীক্ষায় বসার নির্ধারিত সময় শেষ হয়ে গেছে।';
    END IF;
    INSERT INTO public.exam_attempts(exam_id, student_id) VALUES(e.id, s.id) RETURNING * INTO a;
  END IF;

  SELECT coalesce(jsonb_agg(jsonb_build_object(
    'id',q.id,'question_text',q.question_text,'question_type',q.question_type,
    'options',q.options,'marks',q.marks,
    'files',coalesce((SELECT jsonb_agg(jsonb_build_object('id',f.id,'file_name',f.file_name,'mime_type',f.mime_type))
                      FROM public.exam_question_files f WHERE f.question_id = q.id),'[]'::jsonb)
  ) ORDER BY q.created_at),'[]'::jsonb)
  INTO qd
  FROM public.exam_questions q WHERE q.exam_id = e.id;

  RETURN jsonb_build_object(
    'success', true,
    'exam', jsonb_build_object(
      'id',e.id,
      'title',e.title,
      'subject',e.subject,
      'duration_minutes',e.duration_minutes,
      'total_marks',e.total_marks,
      'started_at', a.started_at
    ),
    'questions', qd,
    'answers', a.answers
  );
END $$;

GRANT EXECUTE ON FUNCTION public.student_start_exam(text, uuid) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
