-- Template: MATH EXAM-01
-- Subject: Mathematics | Chapter: অন্যান্য | Questions: 2
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'MATH EXAM-01', 'Mathematics', 'অন্যান্য', 20.00,
        'Binomial Theorem - Creative Questions',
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
    ('
প্রশ্ন ১:

$f(x)=3+\frac{x}{2}$ এবং $g(p)=1-\frac{1}{2}p$

ক. $(3-y)^3$ বিস্তৃতির প্যাসকেলের ত্রিভুজ তৈরি কর।

খ. $\{f(x)\}^{n}$ এর বিস্তৃতিতে $x^7$ এবং $x^8$ এর সহগদ্বয় সমান হলে, $n$-এর মান নির্ণয় কর, যেখানে $n\in\mathbb{N}$।

গ. দেখাও যে, $\{g(4x)\}^{-\frac{1}{2}}$ বিস্তৃতির $(n+1)$ তম পদের সহগ $\frac{(2n)!}{(n!)^2\cdot 2^n}$।
', 'written', '[]'::jsonb, '', 10.00, ''),
    ('
প্রশ্ন ২:

$f(x)=a+bx$

ক. $\left(y^2-2+\frac{1}{y^2}\right)^8$ এর পদসংখ্যা কত?

খ. $a=1,\ b=-2$ হলে $\{f(x)\}^{2m}$ এর মধ্যপদ নির্ণয় কর, যেখানে $m\in\mathbb{N}$।

গ. $b=2$ এর জন্য $\{f(x)\}^{m}$ এর প্রথম তিনটি পদ $k,\ \frac{10}{3}kx$ এবং $\frac{40}{9}kx^2$ হলে $a,\ k$ এবং $m$ এর মান নির্ণয় কর।
', 'written', '[]'::jsonb, '', 10.00, '')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);
