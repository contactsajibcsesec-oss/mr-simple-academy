-- v2.3-migration.sql: Practice MCQ Access Control & Student Practice Mode

CREATE TABLE IF NOT EXISTS public.practice_access (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id uuid NOT NULL REFERENCES public.students(id) ON DELETE CASCADE,
  template_id uuid NOT NULL REFERENCES public.exam_templates(id) ON DELETE CASCADE,
  created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE(student_id, template_id)
);

CREATE INDEX IF NOT EXISTS idx_practice_access_student
  ON public.practice_access(student_id);

CREATE INDEX IF NOT EXISTS idx_practice_access_template
  ON public.practice_access(template_id);

ALTER TABLE public.practice_access ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Admin full access on practice_access" ON public.practice_access;
CREATE POLICY "Admin full access on practice_access"
  ON public.practice_access
  FOR ALL
  TO authenticated
  USING (public.is_academy_admin())
  WITH CHECK (public.is_academy_admin());

-- 1. List all practice access mappings (Admin)
CREATE OR REPLACE FUNCTION public.admin_list_practice_access()
RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = ''
AS $$
BEGIN
  IF NOT public.is_academy_admin() THEN RAISE EXCEPTION 'Not authorized'; END IF;
  RETURN coalesce((
    SELECT jsonb_agg(jsonb_build_object(
      'id', pa.id,
      'student_id', pa.student_id,
      'template_id', pa.template_id,
      'created_at', pa.created_at
    ))
    FROM public.practice_access pa
  ), '[]'::jsonb);
END $$;

-- 2. Replace practice access sets for a single student (Admin)
CREATE OR REPLACE FUNCTION public.admin_set_student_practice_access(
  p_student_id uuid,
  p_template_ids uuid[]
)
RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = ''
AS $$
BEGIN
  IF NOT public.is_academy_admin() THEN RAISE EXCEPTION 'Not authorized'; END IF;
  IF p_student_id IS NULL THEN RAISE EXCEPTION 'Student ID is required'; END IF;

  DELETE FROM public.practice_access WHERE student_id = p_student_id;

  IF p_template_ids IS NOT NULL AND array_length(p_template_ids, 1) > 0 THEN
    INSERT INTO public.practice_access(student_id, template_id)
    SELECT p_student_id, tid
    FROM unnest(p_template_ids) AS tid
    ON CONFLICT (student_id, template_id) DO NOTHING;
  END IF;

  RETURN jsonb_build_object('success', true);
END $$;

-- 3. Grant a set of templates to multiple students at once (Admin)
CREATE OR REPLACE FUNCTION public.admin_bulk_grant_practice_access(
  p_student_ids uuid[],
  p_template_ids uuid[]
)
RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = ''
AS $$
BEGIN
  IF NOT public.is_academy_admin() THEN RAISE EXCEPTION 'Not authorized'; END IF;
  IF p_student_ids IS NULL OR array_length(p_student_ids, 1) IS NULL THEN
    RAISE EXCEPTION 'At least one student is required';
  END IF;
  IF p_template_ids IS NULL OR array_length(p_template_ids, 1) IS NULL THEN
    RAISE EXCEPTION 'At least one question set is required';
  END IF;

  INSERT INTO public.practice_access(student_id, template_id)
  SELECT sid, tid
  FROM unnest(p_student_ids) AS sid
  CROSS JOIN unnest(p_template_ids) AS tid
  ON CONFLICT (student_id, template_id) DO NOTHING;

  RETURN jsonb_build_object('success', true);
END $$;

-- 4. List allowed practice MCQ sets for a student (Student)
CREATE OR REPLACE FUNCTION public.student_list_practice_sets(p_code text)
RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = ''
AS $$
DECLARE s public.students%rowtype;
BEGIN
  SELECT * INTO s
    FROM public.students
   WHERE is_active
     AND access_code_hash = extensions.crypt(trim(coalesce(p_code, '')), access_code_hash)
   LIMIT 1;
  IF s.id IS NULL THEN RAISE EXCEPTION 'Invalid access code'; END IF;

  RETURN coalesce((
    SELECT jsonb_agg(jsonb_build_object(
      'id', t.id,
      'title', t.title,
      'subject', t.subject,
      'chapter_name', coalesce(nullif(trim(t.chapter_name), ''), 'অন্যান্য'),
      'description', t.description,
      'mcq_count', (
        SELECT count(*)
        FROM public.template_questions tq
        WHERE tq.template_id = t.id AND tq.question_type = 'mcq'
      )
    ) ORDER BY t.subject, t.chapter_name, t.title)
    FROM public.practice_access pa
    JOIN public.exam_templates t ON t.id = pa.template_id
    WHERE pa.student_id = s.id
      AND coalesce(t.is_archived, false) = false
      AND EXISTS (
        SELECT 1 FROM public.template_questions tq
        WHERE tq.template_id = t.id AND tq.question_type = 'mcq'
      )
  ), '[]'::jsonb);
END $$;

-- 5. Get MCQ questions with answers & explanations for practice (Student)
CREATE OR REPLACE FUNCTION public.student_get_practice_questions(
  p_code text,
  p_template_id uuid
)
RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = ''
AS $$
DECLARE
  s public.students%rowtype;
  t public.exam_templates%rowtype;
  qd jsonb;
BEGIN
  SELECT * INTO s
    FROM public.students
   WHERE is_active
     AND access_code_hash = extensions.crypt(trim(coalesce(p_code, '')), access_code_hash)
   LIMIT 1;
  IF s.id IS NULL THEN RAISE EXCEPTION 'Invalid access code'; END IF;

  IF NOT EXISTS (
    SELECT 1 FROM public.practice_access
    WHERE student_id = s.id AND template_id = p_template_id
  ) THEN
    RAISE EXCEPTION 'এই অধ্যায়টি আপনার জন্য প্র্যাকটিস মোডে অনুমোদিত নয়।';
  END IF;

  SELECT * INTO t
    FROM public.exam_templates
   WHERE id = p_template_id AND coalesce(is_archived, false) = false;
  IF t.id IS NULL THEN RAISE EXCEPTION 'প্রশ্ন সেটটি পাওয়া যায়নি।'; END IF;

  SELECT coalesce(jsonb_agg(jsonb_build_object(
    'id', q.id,
    'question_text', q.question_text,
    'options', q.options,
    'correct_answer', q.correct_answer,
    'explanation', q.explanation,
    'marks', q.marks
  ) ORDER BY q.created_at), '[]'::jsonb)
  INTO qd
  FROM public.template_questions q
  WHERE q.template_id = t.id AND q.question_type = 'mcq';

  RETURN jsonb_build_object(
    'success', true,
    'template', jsonb_build_object(
      'id', t.id,
      'title', t.title,
      'subject', t.subject,
      'chapter_name', coalesce(nullif(trim(t.chapter_name), ''), 'অন্যান্য')
    ),
    'questions', qd
  );
END $$;

GRANT EXECUTE ON FUNCTION public.admin_list_practice_access() TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_set_student_practice_access(uuid, uuid[]) TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_bulk_grant_practice_access(uuid[], uuid[]) TO authenticated;
GRANT EXECUTE ON FUNCTION public.student_list_practice_sets(text) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.student_get_practice_questions(text, uuid) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
