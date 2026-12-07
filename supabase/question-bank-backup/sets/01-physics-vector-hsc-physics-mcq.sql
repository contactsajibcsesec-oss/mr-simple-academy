-- Template: HSC PHYSICS MCQ
-- Subject: PHYSICS_VECTOR | Chapter: অন্যান্য | Questions: 10
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'HSC PHYSICS MCQ', 'PHYSICS_VECTOR', 'অন্যান্য', 20.00,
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
    ('যদি $|\vec A+\vec B|=|\vec A-\vec B|$ হয়, তবে $\vec A$ এবং $\vec B$ এর মধ্যবর্তী কোণ কত?', 'mcq', '["ক) $0^\\circ$","খ) $45^\\circ$","গ) $90^\\circ$","ঘ) $180^\\circ$"]'::jsonb, 'গ) $90^\circ$', 1.00, ''),
    ('দুটি সমমানের ভেক্টরের লব্ধির মান যেকোনো একটি ভেক্টরের মানের সমান হলে, ভেক্টরদ্বয়ের মধ্যবর্তী কোণ কত?', 'mcq', '["ক) $60^\\circ$","খ) $90^\\circ$","গ) $120^\\circ$","ঘ) $180^\\circ$"]'::jsonb, 'গ) $120^\circ$', 1.00, ''),
    ('নিচের কোন ভেক্টরের নির্দিষ্ট কোনো দিক নেই?', 'mcq', '["ক) একক ভেক্টর","খ) অবস্থান ভেক্টর","গ) নাল বা শূন্য ভেক্টর","ঘ) বিপ্রতীপ ভেক্টর"]'::jsonb, 'গ) নাল বা শূন্য ভেক্টর', 1.00, ''),
    ('কোনো ভেক্টর ক্ষেত্রের ডাইভারজেন্স (Divergence) শূন্য হলে, ওই ভেক্টর ক্ষেত্রকে কী বলা হয়?', 'mcq', '["ক) অঘূর্ণনশীল (Irrotational)","খ) সলিনয়ডাল (Solenoidal)","গ) সংরক্ষণশীল (Conservative)","ঘ) ঘূর্ণনশীল (Rotational)"]'::jsonb, 'খ) সলিনয়ডাল (Solenoidal)', 1.00, ''),
    ('6 N এবং 8 N মানের দুটি বল একটি বিন্দুতে ক্রিয়া করলে তাদের লব্ধির মান নিচের কোনটি হতে পারে না?', 'mcq', '["ক) 2 N","খ) 10 N","গ) 14 N","ঘ) 15 N"]'::jsonb, 'ঘ) 15 N', 1.00, ''),
    ('$(\hat i\times\hat j)\cdot\hat k$ এর মান কত?', 'mcq', '["ক) 0","খ) 1","গ) -1","ঘ) $\\hat k$"]'::jsonb, 'খ) 1', 1.00, ''),
    ('$\vec A$ ভেক্টরের ওপর $\vec B$ ভেক্টরের Scalar Projection কোনটি?', 'mcq', '["ক) $\\frac{\\vec A\\cdot\\vec B}{|\\vec A|}$","খ) $\\frac{\\vec A\\cdot\\vec B}{|\\vec B|}$","গ) $A\\cos\\theta$","ঘ) $\\vec A\\times\\vec B$"]'::jsonb, 'ক) $\frac{\vec A\cdot\vec B}{|\vec A|}$', 1.00, ''),
    ('$\vec A = 2\hat i + 3\hat j - 6\hat k$ ভেক্টরটির মান (Magnitude) কত?', 'mcq', '["ক) 5","খ) 7","গ) 11","ঘ) $\\sqrt{13}$"]'::jsonb, 'খ) 7', 1.00, ''),
    ('অবস্থান ভেক্টর $\vec r$ এবং বল $\vec F$ হলে, টর্ক ($\vec\tau$)-এর সঠিক সমীকরণ কোনটি?', 'mcq', '["ক) $\\vec F\\times\\vec r$","খ) $\\vec r\\cdot\\vec F$","গ) $\\vec r\\times\\vec F$","ঘ) $rF\\cos\\theta$"]'::jsonb, 'গ) $\vec r\times\vec F$', 1.00, ''),
    ('$\vec A=2\hat i+m\hat j+\hat k$ এবং $\vec B=4\hat i-2\hat j-2\hat k$ ভেক্টর দুটি পরস্পর লম্ব হলে $m$-এর মান কত?', 'mcq', '["ক) 2","খ) 3","গ) 4","ঘ) -3"]'::jsonb, 'খ) 3', 1.00, '')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);
