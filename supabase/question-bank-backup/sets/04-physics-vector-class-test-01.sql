-- Template: Vector class test-01
-- Subject: Physics | Chapter: অন্যান্য | Questions: 2
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'Vector class test-01', 'Physics', 'অন্যান্য', 20.00,
        '',
        FALSE
    )
    RETURNING id
)
INSERT INTO public.template_questions (
    template_id, question_text, question_type, options, correct_answer, marks, explanation
)
SELECT
    (SELECT id FROM new_set),
    q.question_text,
    q.question_type,
    q.options,
    q.correct_answer,
    q.marks,
    q.explanation
FROM (
    VALUES
    ('What the name of bangladesh?', 'mcq', '["PM","DM","RM","CM"]'::jsonb, 'RM', 0.50, ''),
    ('Tumar somporke 5ti question likho', 'written', '[]'::jsonb, '', 1.00, '')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);
