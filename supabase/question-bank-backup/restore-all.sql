-- Full Question Bank Restore Script for Mr. Simple Academy
-- Generated automatically from Supabase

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
    ('নিচের কোন ভেক্টরের নির্দিষ্ট কোনো দিক নেই?', 'mcq', '["ক) একক ভেক্টর","খ) অবস্থান ভেক্টর","গ) নাল বা শূন্য ভেক্টর","ঘ) বিপ্রতীপ ভেক্টর"]'::jsonb, 'গ) নাল বা শূন্য ভেক্টর', 1.00, ''),
    ('দুটি সমমানের ভেক্টরের লব্ধির মান যেকোনো একটি ভেক্টরের মানের সমান হলে, ভেক্টরদ্বয়ের মধ্যবর্তী কোণ কত?', 'mcq', '["ক) $60^\\circ$","খ) $90^\\circ$","গ) $120^\\circ$","ঘ) $180^\\circ$"]'::jsonb, 'গ) $120^\circ$', 1.00, ''),
    ('$\vec A = 2\hat i + 3\hat j - 6\hat k$ ভেক্টরটির মান (Magnitude) কত?', 'mcq', '["ক) 5","খ) 7","গ) 11","ঘ) $\\sqrt{13}$"]'::jsonb, 'খ) 7', 1.00, ''),
    ('যদি $|\vec A+\vec B|=|\vec A-\vec B|$ হয়, তবে $\vec A$ এবং $\vec B$ এর মধ্যবর্তী কোণ কত?', 'mcq', '["ক) $0^\\circ$","খ) $45^\\circ$","গ) $90^\\circ$","ঘ) $180^\\circ$"]'::jsonb, 'গ) $90^\circ$', 1.00, ''),
    ('$\vec A=2\hat i+m\hat j+\hat k$ এবং $\vec B=4\hat i-2\hat j-2\hat k$ ভেক্টর দুটি পরস্পর লম্ব হলে $m$-এর মান কত?', 'mcq', '["ক) 2","খ) 3","গ) 4","ঘ) -3"]'::jsonb, 'খ) 3', 1.00, ''),
    ('$(\hat i\times\hat j)\cdot\hat k$ এর মান কত?', 'mcq', '["ক) 0","খ) 1","গ) -1","ঘ) $\\hat k$"]'::jsonb, 'খ) 1', 1.00, ''),
    ('অবস্থান ভেক্টর $\vec r$ এবং বল $\vec F$ হলে, টর্ক ($\vec\tau$)-এর সঠিক সমীকরণ কোনটি?', 'mcq', '["ক) $\\vec F\\times\\vec r$","খ) $\\vec r\\cdot\\vec F$","গ) $\\vec r\\times\\vec F$","ঘ) $rF\\cos\\theta$"]'::jsonb, 'গ) $\vec r\times\vec F$', 1.00, ''),
    ('6 N এবং 8 N মানের দুটি বল একটি বিন্দুতে ক্রিয়া করলে তাদের লব্ধির মান নিচের কোনটি হতে পারে না?', 'mcq', '["ক) 2 N","খ) 10 N","গ) 14 N","ঘ) 15 N"]'::jsonb, 'ঘ) 15 N', 1.00, ''),
    ('$\vec A$ ভেক্টরের ওপর $\vec B$ ভেক্টরের Scalar Projection কোনটি?', 'mcq', '["ক) $\\frac{\\vec A\\cdot\\vec B}{|\\vec A|}$","খ) $\\frac{\\vec A\\cdot\\vec B}{|\\vec B|}$","গ) $A\\cos\\theta$","ঘ) $\\vec A\\times\\vec B$"]'::jsonb, 'ক) $\frac{\vec A\cdot\vec B}{|\vec A|}$', 1.00, ''),
    ('কোনো ভেক্টর ক্ষেত্রের ডাইভারজেন্স (Divergence) শূন্য হলে, ওই ভেক্টর ক্ষেত্রকে কী বলা হয়?', 'mcq', '["ক) অঘূর্ণনশীল (Irrotational)","খ) সলিনয়ডাল (Solenoidal)","গ) সংরক্ষণশীল (Conservative)","ঘ) ঘূর্ণনশীল (Rotational)"]'::jsonb, 'খ) সলিনয়ডাল (Solenoidal)', 1.00, '')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: Demon Exam
-- Subject: Physics | Chapter: অন্যান্য | Questions: 1
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'Demon Exam', 'Physics', 'অন্যান্য', 20.00,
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
    ('hello', 'mcq', '["hi","hello","hemon","hi"]'::jsonb, 'hemon', 1.00, '')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: Vector CQ exam part-01
-- Subject: Physics | Chapter: অন্যান্য | Questions: 0
INSERT INTO public.exam_templates (title, subject, chapter_name, total_marks, description, is_archived)
VALUES ('Vector CQ exam part-01', 'Physics', 'অন্যান্য', 20.00, '', FALSE);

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

-- Template: WORK ENERGY POWER CQ EXAM-01
-- Subject: Physics | Chapter: অন্যান্য | Questions: 3
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'WORK ENERGY POWER CQ EXAM-01', 'Physics', 'অন্যান্য', 30.00,
        'Work, Energy and Power - Creative Questions 16, 17 and 18',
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
    ('সৃজনশীল প্রশ্ন ১৬: কাপ্তাই পানি বিদ্যুৎ কেন্দ্রের বাঁধের উচ্চতা 200 m এবং এর উৎপাদন ক্ষমতা 500 W।

ক. শক্তির সংরক্ষণশীলতা নীতি কী?

খ. 500 Nm বলতে কী বোঝায়?

গ. বাঁধের উপর থেকে একটি বল ফেলে দিলে নীচে উচ্চতায় গতিশক্তি তার বিভব শক্তির কারণ হবে?

ঘ. টারবাইনের দক্ষতা 80% হলে কী পরিমাণ পানি প্রতি সেকেন্ডে প্রবাহিত হয়- গাণিতিক বিশ্লেষণের মাধ্যমে তোমার মতামত দাও।', 'written', '[]'::jsonb, '', 10.00, ''),
    ('সৃজনশীল প্রশ্ন ১৭: একটি পানিপূর্ণ কুয়ার গভীরতা 10 m এবং ব্যাস 2 m। একটি পাম্প 20 মিনিটে কুয়াটিকে পানিশূন্য করতে পারে। উক্ত পাম্পের সাথে আরও একটি 1 HP ক্ষমতার পাম্প যুক্ত করে কুয়াটিকে পানিশূন্য করতে কিছু সময় সাশ্রয় হয়।

ক. কৌণিক ভরবেগ কাকে বলে?

খ. কাজ কীভাবে ঋণাত্মক হতে পারে?

গ. প্রথম পাম্পের কৃত কাজ নির্ণয় করো।

ঘ. উদ্দীপকের আলোকে কত সময় সাশ্রয় হবে- গাণিতিক যুক্তিসহ মতামত দাও।', 'written', '[]'::jsonb, '', 10.00, ''),
    ('সৃজনশীল প্রশ্ন ১৮: একটি পানিপূর্ণ কুয়ার গভীরতা 20 m ও ব্যাস 2 m। কুয়াটিকে পানিশূন্য করার জন্য 5 HP-এর একটি পাম্প লাগানো হলো। অর্ধেক পানি তোলার পর পাম্পটি নষ্ট হয়ে গেল। বাকি পানি তোলার জন্য একই ক্ষমতাসম্পন্ন আর একটি পাম্প লাগানো হলো।

ক. টর্কের সংজ্ঞা দাও।

খ. পৃথিবী সূর্যের নিকটবর্তী হলে পৃথিবীর বেগ বৃদ্ধি পায় কেপলারের সূত্রের আলোকে ব্যাখ্যা করো।

গ. প্রথম পাম্প দ্বারা সম্পাদিত কাজের পরিমাণ নির্ণয় করো।

ঘ. প্রথম ও দ্বিতীয় পাম্প দ্বারা পানি তুলতে একই সময় লাগবে কি না- গাণিতিক বিশ্লেষণের মাধ্যমে দেখাও।', 'written', '[]'::jsonb, '', 10.00, '')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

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

-- Template: ম্যাট্রিক্স সেট ০১
-- Subject: গণিত ১ম পত্র | Chapter: ম্যাট্রিক্স | Questions: 50
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'ম্যাট্রিক্স সেট ০১', 'গণিত ১ম পত্র', 'ম্যাট্রিক্স', 50.00,
        'পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('$A$ ম্যাট্রিক্সের ক্রম $2 \times 3$ এবং $B$ ম্যাট্রিক্সের ক্রম $3 \times 4$ হলে, $AB$ ম্যাট্রিক্সের ক্রম কোনটি?', 'mcq', '["$2 \\times 3$","$3 \\times 3$","$2 \\times 4$","$3 \\times 4$"]'::jsonb, '$2 \times 4$', 1.00, '$A$ এর ক্রম $2 \times 3$ এবং $B$ এর ক্রম $3 \times 4$ হলে, নতুন ম্যাট্রিক্স $AB$ এর ক্রম হবে (প্রথমটির সারি $\times$ দ্বিতীয়টির কলাম) অর্থাৎ $2 \times 4$।'),
    ('$A$, $B$ এবং $C$ ম্যাট্রিক্সগুলোর আকার যথাক্রমে $4 \times 5$, $5 \times 4$ এবং $4 \times 2$ হলে, $(A^T + B)C$ ম্যাট্রিক্সের আকার কোনটি?', 'mcq', '["$5 \\times 4$","$4 \\times 2$","$5 \\times 2$","$2 \\times 5$"]'::jsonb, '$5 \times 2$', 1.00, '$A$ এর আকার $4 \times 5$ হওয়ায় $A^T$ এর আকার হবে $5 \times 4$। ফলে $(A^T + B)$ এর আকার $5 \times 4$। এর সাথে $C$ ($4 \times 2$) গুণ করলে আকার হবে $5 \times 2$।'),
    ('$A$ একটি $3 \times 3$ ক্রমের ম্যাট্রিক্স এবং $B$ একটি $3 \times 1$ ক্রমের ম্যাট্রিক্স হলে, $AB$ ম্যাট্রিক্সের মোট উপাদান সংখ্যা কতটি?', 'mcq', '["$1$","$3$","$6$","$9$"]'::jsonb, '$3$', 1.00, '$AB$ ম্যাট্রিক্সের ক্রম হবে $3 \times 1$। সুতরাং মোট উপাদান সংখ্যা $= 3 \times 1 = 3$টি।'),
    ('কোনো ম্যাট্রিক্সের সারি সংখ্যা ও কলাম সংখ্যা সমান হলে তাকে কী ম্যাট্রিক্স বলে?', 'mcq', '["আয়তাকার ম্যাট্রিক্স","বর্গ ম্যাট্রিক্স","কলাম ম্যাট্রিক্স","সারি ম্যাট্রিক্স"]'::jsonb, 'বর্গ ম্যাট্রিক্স', 1.00, 'সংজ্ঞানুসারে, কোনো ম্যাট্রিক্সের সারি ও কলাম সংখ্যা সমান হলে তাকে বর্গ ম্যাট্রিক্স (Square Matrix) বলে।'),
    ('$A = [a_{ij}]_{3 \times 3}$ একটি বর্গ ম্যাট্রিক্স যেখানে $a_{ij} = 2i - j$ হলে, $a_{23}$ তম ভুক্তিটি কত?', 'mcq', '["$1$","$-1$","$4$","$7$"]'::jsonb, '$1$', 1.00, 'এখানে $i = 2$ এবং $j = 3$ বসালে, $a_{23} = 2(2) - 3 = 4 - 3 = 1$ পাওয়া যায়।'),
    ('একটি বিপ্রতিসম ম্যাট্রিক্সের প্রধান কর্ণের ভুক্তিগুলো সর্বদা কত হয়?', 'mcq', '["$1$","$-1$","$0$","যেকোনো বাস্তব সংখ্যা"]'::jsonb, '$0$', 1.00, 'বিপ্রতিসম ম্যাট্রিক্সের শর্ত $a_{ij} = -a_{ji}$ হওয়ায় প্রধান কর্ণের ভুক্তিগুলো সর্বদা শূন্য ($0$) হয়।'),
    ('$A$ ম্যাট্রিক্সের ক্রম $m \times n$ এবং $B$ ম্যাট্রিক্সের ক্রম $p \times q$ হলে, $AB$ সংজ্ঞায়িত হওয়ার শর্ত কোনটি?', 'mcq', '["$m = p$","$n = q$","$n = p$","$m = q$"]'::jsonb, '$n = p$', 1.00, 'দুইটি ম্যাট্রিক্স গুণনযোগ্য হওয়ার শর্ত হলো প্রথম ম্যাট্রিক্সের কলাম সংখ্যা ($n$) এবং দ্বিতীয় ম্যাট্রিক্সের সারি সংখ্যা ($p$) সমান হতে হবে। অর্থাৎ $n = p$।'),
    ('একটি কর্ণ ম্যাট্রিক্সের অশূন্য ভুক্তিগুলো পরস্পর সমান হলে তাকে কী বলে?', 'mcq', '["একক ম্যাট্রিক্স","স্কেলার ম্যাট্রিক্স","সমঘাতী ম্যাট্রিক্স","উর্ধ্ব ত্রিভুজাকার ম্যাট্রিক্স"]'::jsonb, 'স্কেলার ম্যাট্রিক্স', 1.00, 'একটি কর্ণ ম্যাট্রিক্সের প্রধান কর্ণের অশূন্য ভুক্তিগুলো পরস্পর সমান হলে তাকে স্কেলার ম্যাট্রিক্স বলে।'),
    ('নিচের কোনটি অভেদক (Identity) ম্যাট্রিক্স?', 'mcq', '["$\\begin{bmatrix} 1 \\quad 0 \\\\ 0 \\quad 1 \\end{bmatrix}$","$\\begin{bmatrix} 0 \\quad 1 \\\\ 1 \\quad 0 \\end{bmatrix}$","$\\begin{bmatrix} 1 \\quad 1 \\\\ 1 \\quad 1 \\end{bmatrix}$","$\\begin{bmatrix} 2 \\quad 0 \\\\ 0 \\quad 2 \\end{bmatrix}$"]'::jsonb, '$\begin{bmatrix} 1 \quad 0 \\ 0 \quad 1 \end{bmatrix}$', 1.00, 'বর্গ ম্যাট্রিক্সের প্রধান কর্ণের সকল ভুক্তি $1$ এবং বাকি ভুক্তিগুলো $0$ হলে তাকে অভেদক বা একক ম্যাট্রিক্স বলে।'),
    ('$\begin{bmatrix} 5 \quad 0 \quad 0 \\ 0 \quad 5 \quad 0 \\ 0 \quad 0 \quad 5 \end{bmatrix}$ ম্যাট্রিক্সটি নিচের কোন ধরনের ম্যাট্রিক্স?', 'mcq', '["অভেদক ম্যাট্রিক্স","স্কেলার ম্যাট্রিক্স","শূন্য ম্যাট্রিক্স","বিপ্রতিসম ম্যাট্রিক্স"]'::jsonb, 'স্কেলার ম্যাট্রিক্স', 1.00, 'কর্ণ ম্যাট্রিক্সের প্রধান কর্ণের ভুক্তিগুলো পরস্পর সমান ($5$) হওয়ায় এটি একটি স্কেলার ম্যাট্রিক্স।'),
    ('$A = \begin{bmatrix} 2 \quad -1 \quad 3 \\ 0 \quad 4 \quad 5 \\ -2 \quad 1 \quad -3 \end{bmatrix}$ ম্যাট্রিক্সটির ট্রেস (Trace) কত?', 'mcq', '["$3$","$6$","$9$","$-3$"]'::jsonb, '$3$', 1.00, 'বর্গ ম্যাট্রিক্সের প্রধান কর্ণের ভুক্তিগুলোর যোগফলকে ট্রেস বলে। সুতরাং $\text{Trace} = 2 + 4 + (-3) = 3$।'),
    ('$A = \begin{bmatrix} 1 \quad 2 \quad 3 \\ 4 \quad -5 \quad 6 \\ -7 \quad 8 \quad 9 \end{bmatrix}$ হলে, $\text{Trace}(A)$ এর মান কত?', 'mcq', '["$15$","$5$","$-5$","$9$"]'::jsonb, '$5$', 1.00, 'প্রধান কর্ণের ভুক্তিগুলোর যোগফল, $\text{Trace}(A) = 1 + (-5) + 9 = 5$।'),
    ('যদি কোনো বর্গ ম্যাট্রিক্স $A$ এর ক্ষেত্রে $A^2 = A$ হয়, তবে $A$ কে কী ম্যাট্রিক্স বলে?', 'mcq', '["অভেদঘাতী ম্যাট্রিক্স","সমঘাতী ম্যাট্রিক্স","শূন্যঘাতী ম্যাট্রিক্স","লম্ব ম্যাট্রিক্স"]'::jsonb, 'সমঘাতী ম্যাট্রিক্স', 1.00, 'কোনো বর্গ ম্যাট্রিক্স $A$ এর জন্য $A^2 = A$ হলে তাকে সমঘাতী (Idempotent) ম্যাট্রিক্স বলে।'),
    ('যদি কোনো বর্গ ম্যাট্রিক্স $A$ এর ক্ষেত্রে $A^2 = I$ হয়, তবে $A$ কে কী ম্যাট্রিক্স বলে?', 'mcq', '["সমঘাতী ম্যাট্রিক্স","অভেদঘাতী ম্যাট্রিক্স","প্রতিসম ম্যাট্রিক্স","শূন্যঘাতী ম্যাট্রিক্স"]'::jsonb, 'অভেদঘাতী ম্যাট্রিক্স', 1.00, 'কোনো বর্গ ম্যাট্রিক্স $A$ এর জন্য $A^2 = I$ (অভেদক ম্যাট্রিক্স) হলে তাকে অভেদঘাতী (Involutory) ম্যাট্রিক্স বলে।'),
    ('কোনো বর্গ ম্যাট্রিক্স $A$ শূন্যঘাতী (Nilpotent) হবে যদি (যেখানে $n$ ধনাত্মক পূর্ণসংখ্যা)—', 'mcq', '["$A^n = A$","$A^n = I$","$A^n = 0$","$A^T = -A$"]'::jsonb, '$A^n = 0$', 1.00, 'শূন্যঘাতী ম্যাট্রিক্সের সংজ্ঞানুসারে, কোনো ধনাত্মক পূর্ণসংখ্যা $n$ এর জন্য $A^n = 0$ হতে হবে।'),
    ('কোনো বর্গ ম্যাট্রিক্স $A$ প্রতিসম (Symmetric) হওয়ার শর্ত কোনটি?', 'mcq', '["$A^2 = A$","$A^T = A$","$A^T = -A$","$AA^T = I$"]'::jsonb, '$A^T = A$', 1.00, 'কোনো বর্গ ম্যাট্রিক্সকে ট্রান্সপোজ করলে যদি একই ম্যাট্রিক্স পাওয়া যায় অর্থাৎ $A^T = A$ হয়, তবে তাকে প্রতিসম ম্যাট্রিক্স বলে।'),
    ('কোনো বর্গ ম্যাট্রিক্স $A$ বিপ্রতিসম (Skew-symmetric) হওয়ার শর্ত কোনটি?', 'mcq', '["$A^T = A$","$A^T = -A$","$A^2 = -I$","$A^{-1} = A$"]'::jsonb, '$A^T = -A$', 1.00, 'কোনো বর্গ ম্যাট্রিক্সের ক্ষেত্রে $A^T = -A$ হলে তাকে বিপ্রতিসম ম্যাট্রিক্স বলে।'),
    ('$A = \begin{bmatrix} 1 \quad x-2 \\ 3 \quad 5 \end{bmatrix}$ ম্যাট্রিক্সটি প্রতিসম হলে, $x$ এর মান কত?', 'mcq', '["$1$","$3$","$5$","$-1$"]'::jsonb, '$5$', 1.00, 'ম্যাট্রিক্সটি প্রতিসম হওয়ায় $a_{12} = a_{21}$ হবে। অর্থাৎ $x - 2 = 3 \implies x = 5$।'),
    ('কোনো বর্গ ম্যাট্রিক্স $A$ লম্ব (Orthogonal) ম্যাট্রিক্স হবে যদি—', 'mcq', '["$AA^T = 0$","$AA^T = I$","$A^2 = I$","$A + A^T = I$"]'::jsonb, '$AA^T = I$', 1.00, 'কোনো বর্গ ম্যাট্রিক্স এবং তার ট্রান্সপোজ ম্যাট্রিক্সের গুণফল অভেদক ম্যাট্রিক্স হলে অর্থাৎ $AA^T = I$ হলে তাকে লম্ব ম্যাট্রিক্স বলে।'),
    ('যেকোনো বর্গ ম্যাট্রিক্স $A$ এর জন্য $(A + A^T)$ কোন ধরনের ম্যাট্রিক্স?', 'mcq', '["বিপ্রতিসম ম্যাট্রিক্স","প্রতিসম ম্যাট্রিক্স","কর্ণ ম্যাট্রিক্স","অভেদক ম্যাট্রিক্স"]'::jsonb, 'প্রতিসম ম্যাট্রিক্স', 1.00, '$(A + A^T)^T = A^T + (A^T)^T = A^T + A = A + A^T$। সুতরাং এটি সর্বদা প্রতিসম ম্যাট্রিক্স।'),
    ('$A$ ও $B$ গুণনযোগ্য দুইটি ম্যাট্রিক্স হলে, $(AB)^T$ এর সমান নিচের কোনটি?', 'mcq', '["$A^T B^T$","$B^T A^T$","$AB$","$BA$"]'::jsonb, '$B^T A^T$', 1.00, 'ট্রান্সপোজ ম্যাট্রিক্সের বিপরীত ক্রম নিয়ম (Reversal Law) অনুসারে $(AB)^T = B^T A^T$।'),
    ('$A$ এবং $B$ দুইটি অব্যতিক্রমী বর্গ ম্যাট্রিক্স হলে, $(AB)^{-1}$ এর সমান কোনটি?', 'mcq', '["$A^{-1}B^{-1}$","$B^{-1}A^{-1}$","$(BA)^{-1}$","$AB$"]'::jsonb, '$B^{-1}A^{-1}$', 1.00, 'বিপরীত ম্যাট্রিক্সের ধর্ম (Reversal Law of Inverse) অনুসারে, $(AB)^{-1} = B^{-1}A^{-1}$।'),
    ('$I$ একটি $3 \times 3$ ক্রমের অভেদক ম্যাট্রিক্স হলে, $I^5$ এর মান নিচের কোনটি?', 'mcq', '["$5I$","$I$","$0$","$25I$"]'::jsonb, '$I$', 1.00, 'অভেদক ম্যাট্রিক্সকে যতবারই নিজের সাথে গুণ করা হোক না কেন, ফলাফল অভেদক ম্যাট্রিক্স ($I$)-ই থাকে। তাই $I^5 = I$।'),
    ('কোন শর্তে একটি বর্গ ম্যাট্রিক্স $A$ এর বিপরীত ম্যাট্রিক্স ($A^{-1}$) নির্ণয় করা সম্ভব নয়?', 'mcq', '["যখন $A$ একটি অভেদক ম্যাট্রিক্স","যখন $A$ একটি প্রতিসম ম্যাট্রিক্স","যখন $A$ একটি ব্যতিক্রমী ম্যাট্রিক্স","যখন $A$ একটি কর্ণ ম্যাট্রিক্স"]'::jsonb, 'যখন $A$ একটি ব্যতিক্রমী ম্যাট্রিক্স', 1.00, 'কোনো ম্যাট্রিক্স ব্যতিক্রমী (Singular) হলে অর্থাৎ তার নির্ণায়কের মান শূন্য ($|A| = 0$) হলে তার বিপরীত ম্যাট্রিক্স নির্ণয় করা সম্ভব নয়।'),
    ('নিচের কোনটি সমঘাতী (Idempotent) ম্যাট্রিক্স?', 'mcq', '["$\\begin{bmatrix} 1 \\quad 0 \\\\ 0 \\quad 0 \\end{bmatrix}$","$\\begin{bmatrix} 0 \\quad 1 \\\\ 1 \\quad 0 \\end{bmatrix}$","$\\begin{bmatrix} 2 \\quad 0 \\\\ 0 \\quad 2 \\end{bmatrix}$","$\\begin{bmatrix} 0 \\quad 1 \\\\ 0 \\quad 0 \\end{bmatrix}$"]'::jsonb, '$\begin{bmatrix} 1 \quad 0 \\ 0 \quad 0 \end{bmatrix}$', 1.00, 'এখানে $\begin{bmatrix} 1 \quad 0 \\ 0 \quad 0 \end{bmatrix}^2 = \begin{bmatrix} 1 \quad 0 \\ 0 \quad 0 \end{bmatrix} = A$, অর্থাৎ $A^2 = A$ হওয়ায় এটি সমঘাতী ম্যাট্রিক্স।'),
    ('নিচের কোনটি অভেদঘাতী (Involutory) ম্যাট্রিক্স?', 'mcq', '["$\\begin{bmatrix} 0 \\quad 1 \\\\ 1 \\quad 0 \\end{bmatrix}$","$\\begin{bmatrix} 1 \\quad 1 \\\\ 1 \\quad 1 \\end{bmatrix}$","$\\begin{bmatrix} 1 \\quad 0 \\\\ 0 \\quad 0 \\end{bmatrix}$","$\\begin{bmatrix} 2 \\quad 0 \\\\ 0 \\quad 2 \\end{bmatrix}$"]'::jsonb, '$\begin{bmatrix} 0 \quad 1 \\ 1 \quad 0 \end{bmatrix}$', 1.00, 'এখানে $\begin{bmatrix} 0 \quad 1 \\ 1 \quad 0 \end{bmatrix} \begin{bmatrix} 0 \quad 1 \\ 1 \quad 0 \end{bmatrix} = \begin{bmatrix} 1 \quad 0 \\ 0 \quad 1 \end{bmatrix} = I$, অর্থাৎ $A^2 = I$ হওয়ায় এটি অভেদঘাতী ম্যাট্রিক্স।'),
    ('$A = \begin{bmatrix} 2 \quad 3 \\ -1 \quad -2 \end{bmatrix}$ ম্যাট্রিক্সটি নিচের কোন ধরনের?', 'mcq', '["সমঘাতী","অভেদঘাতী","শূন্যঘাতী","প্রতিসম"]'::jsonb, 'অভেদঘাতী', 1.00, '$A^2 = \begin{bmatrix} 2 \quad 3 \\ -1 \quad -2 \end{bmatrix} \begin{bmatrix} 2 \quad 3 \\ -1 \quad -2 \end{bmatrix} = \begin{bmatrix} 4-3 \quad 6-6 \\ -2+2 \quad -3+4 \end{bmatrix} = \begin{bmatrix} 1 \quad 0 \\ 0 \quad 1 \end{bmatrix} = I$। যেহেতু $A^2 = I$, তাই এটি অভেদঘাতী।'),
    ('$A = \begin{bmatrix} 0 \quad 2 \\ 0 \quad 0 \end{bmatrix}$ ম্যাট্রিক্সটি কোন ধরনের ম্যাট্রিক্স?', 'mcq', '["সমঘাতী ম্যাট্রিক্স","অভেদঘাতী ম্যাট্রিক্স","শূন্যঘাতী ম্যাট্রিক্স","স্কেলার ম্যাট্রিক্স"]'::jsonb, 'শূন্যঘাতী ম্যাট্রিক্স', 1.00, 'এখানে $A^2 = \begin{bmatrix} 0 \quad 2 \\ 0 \quad 0 \end{bmatrix} \begin{bmatrix} 0 \quad 2 \\ 0 \quad 0 \end{bmatrix} = \begin{bmatrix} 0 \quad 0 \\ 0 \quad 0 \end{bmatrix} = 0$, তাই এটি শূন্যঘাতী ম্যাট্রিক্স।'),
    ('$A = \begin{bmatrix} 0 \quad -3 \quad 2 \\ 3 \quad 0 \quad -5 \\ -2 \quad 5 \quad x \end{bmatrix}$ ম্যাট্রিক্সটি বিপ্রতিসম হলে, $x$ এর মান কত?', 'mcq', '["$-3$","$0$","$2$","$5$"]'::jsonb, '$0$', 1.00, 'বিপ্রতিসম ম্যাট্রিক্সের প্রধান কর্ণের সকল ভুক্তি শূন্য হয়। যেহেতু $x$ প্রধান কর্ণের একটি ভুক্তি, তাই $x = 0$।'),
    ('$\begin{bmatrix} x-y \quad 2 \\ 3 \quad x+y \end{bmatrix} = \begin{bmatrix} 2 \quad 2 \\ 3 \quad 8 \end{bmatrix}$ হলে, $(x, y)$ এর মান কত?', 'mcq', '["$(5, 3)$","$(3, 5)$","$(6, 2)$","$(4, 4)$"]'::jsonb, '$(5, 3)$', 1.00, 'ম্যাট্রিক্সের সমতা অনুসারে, $x - y = 2$ এবং $x + y = 8$। সমীকরণ দুটি যোগ করে পাই $2x = 10 \implies x = 5$ এবং বিয়োগ করে পাই $y = 3$।'),
    ('$A = \begin{bmatrix} 2 \quad -3 \\ 1 \quad 5 \end{bmatrix}$ এবং $B = \begin{bmatrix} 1 \quad 3 \\ -1 \quad 2 \end{bmatrix}$ হলে, $A + B$ কত?', 'mcq', '["$\\begin{bmatrix} 3 \\quad 0 \\\\ 0 \\quad 7 \\end{bmatrix}$","$\\begin{bmatrix} 3 \\quad 6 \\\\ 2 \\quad 7 \\end{bmatrix}$","$\\begin{bmatrix} 1 \\quad -6 \\\\ 2 \\quad 3 \\end{bmatrix}$","$\\begin{bmatrix} 3 \\quad 0 \\\\ 2 \\quad 7 \\end{bmatrix}$"]'::jsonb, '$\begin{bmatrix} 3 \quad 0 \\ 0 \quad 7 \end{bmatrix}$', 1.00, 'অনুরূপ ভুক্তিগুলো যোগ করে পাই: $A + B = \begin{bmatrix} 2+1 \quad -3+3 \\ 1-1 \quad 5+2 \end{bmatrix} = \begin{bmatrix} 3 \quad 0 \\ 0 \quad 7 \end{bmatrix}$।'),
    ('$A = \begin{bmatrix} 1 \quad 2 \\ 3 \quad 4 \end{bmatrix}$ এবং $I = \begin{bmatrix} 1 \quad 0 \\ 0 \quad 1 \end{bmatrix}$ হলে, $A - 2I$ এর মান কোনটি?', 'mcq', '["$\\begin{bmatrix} -1 \\quad 2 \\\\ 3 \\quad 2 \\end{bmatrix}$","$\\begin{bmatrix} -1 \\quad 0 \\\\ 1 \\quad 2 \\end{bmatrix}$","$\\begin{bmatrix} 3 \\quad 2 \\\\ 3 \\quad 6 \\end{bmatrix}$","$\\begin{bmatrix} 1 \\quad 2 \\\\ 3 \\quad 2 \\end{bmatrix}$"]'::jsonb, '$\begin{bmatrix} -1 \quad 2 \\ 3 \quad 2 \end{bmatrix}$', 1.00, '$A - 2I = \begin{bmatrix} 1 \quad 2 \\ 3 \quad 4 \end{bmatrix} - \begin{bmatrix} 2 \quad 0 \\ 0 \quad 2 \end{bmatrix} = \begin{bmatrix} 1-2 \quad 2-0 \\ 3-0 \quad 4-2 \end{bmatrix} = \begin{bmatrix} -1 \quad 2 \\ 3 \quad 2 \end{bmatrix}$।'),
    ('যদি $2X + \begin{bmatrix} 1 \quad 2 \\ 3 \quad 4 \end{bmatrix} = \begin{bmatrix} 3 \quad 8 \\ 7 \quad 2 \end{bmatrix}$ হয়, তবে $X$ ম্যাট্রিক্স কোনটি?', 'mcq', '["$\\begin{bmatrix} 1 \\quad 3 \\\\ 2 \\quad -1 \\end{bmatrix}$","$\\begin{bmatrix} 2 \\quad 6 \\\\ 4 \\quad -2 \\end{bmatrix}$","$\\begin{bmatrix} 2 \\quad 5 \\\\ 5 \\quad 3 \\end{bmatrix}$","$\\begin{bmatrix} 1 \\quad 5 \\\\ 2 \\quad 1 \\end{bmatrix}$"]'::jsonb, '$\begin{bmatrix} 1 \quad 3 \\ 2 \quad -1 \end{bmatrix}$', 1.00, '$2X = \begin{bmatrix} 3-1 \quad 8-2 \\ 7-3 \quad 2-4 \end{bmatrix} = \begin{bmatrix} 2 \quad 6 \\ 4 \quad -2 \end{bmatrix}$। সুতরাং $X = \frac{1}{2}\begin{bmatrix} 2 \quad 6 \\ 4 \quad -2 \end{bmatrix} = \begin{bmatrix} 1 \quad 3 \\ 2 \quad -1 \end{bmatrix}$।'),
    ('$\begin{bmatrix} x+3 \quad 4 \\ 5 \quad y-2 \end{bmatrix} = \begin{bmatrix} 5 \quad 4 \\ 5 \quad 3 \end{bmatrix}$ হলে, $x + y$ এর মান কত?', 'mcq', '["$3$","$5$","$7$","$8$"]'::jsonb, '$7$', 1.00, 'সমতা অনুসারে, $x + 3 = 5 \implies x = 2$ এবং $y - 2 = 3 \implies y = 5$। অতএব, $x + y = 2 + 5 = 7$।'),
    ('$A = \begin{bmatrix} 3 \quad 0 \\ 0 \quad 3 \end{bmatrix}$ হলে, $A^3$ এর মান নিচের কোনটি?', 'mcq', '["$\\begin{bmatrix} 9 \\quad 0 \\\\ 0 \\quad 9 \\end{bmatrix}$","$\\begin{bmatrix} 27 \\quad 0 \\\\ 0 \\quad 27 \\end{bmatrix}$","$\\begin{bmatrix} 3 \\quad 0 \\\\ 0 \\quad 3 \\end{bmatrix}$","$\\begin{bmatrix} 1 \\quad 0 \\\\ 0 \\quad 1 \\end{bmatrix}$"]'::jsonb, '$\begin{bmatrix} 27 \quad 0 \\ 0 \quad 27 \end{bmatrix}$', 1.00, 'দেওয়া আছে $A = 3I$। সুতরাং $A^3 = (3I)^3 = 27I^3 = 27I = \begin{bmatrix} 27 \quad 0 \\ 0 \quad 27 \end{bmatrix}$।'),
    ('$A + B = \begin{bmatrix} 2 \quad 4 \\ 6 \quad 8 \end{bmatrix}$ এবং $A - B = \begin{bmatrix} 0 \quad 2 \\ 4 \quad 0 \end{bmatrix}$ হলে, $A$ ম্যাট্রিক্স কোনটি?', 'mcq', '["$\\begin{bmatrix} 1 \\quad 3 \\\\ 5 \\quad 4 \\end{bmatrix}$","$\\begin{bmatrix} 2 \\quad 6 \\\\ 10 \\quad 8 \\end{bmatrix}$","$\\begin{bmatrix} 1 \\quad 1 \\\\ 1 \\quad 4 \\end{bmatrix}$","$\\begin{bmatrix} 0 \\quad 2 \\\\ 2 \\quad 8 \\end{bmatrix}$"]'::jsonb, '$\begin{bmatrix} 1 \quad 3 \\ 5 \quad 4 \end{bmatrix}$', 1.00, 'সমীকরণ দুটি যোগ করে পাই, $2A = \begin{bmatrix} 2+0 \quad 4+2 \\ 6+4 \quad 8+0 \end{bmatrix} = \begin{bmatrix} 2 \quad 6 \\ 10 \quad 8 \end{bmatrix} \implies A = \begin{bmatrix} 1 \quad 3 \\ 5 \quad 4 \end{bmatrix}$।'),
    ('$A = \begin{bmatrix} 1 \quad 2 \quad 3 \end{bmatrix}$ এবং $B = \begin{bmatrix} 4 \\ 5 \\ 6 \end{bmatrix}$ হলে, $AB$ এর মান কোনটি?', 'mcq', '["$\\begin{bmatrix} 32 \\end{bmatrix}$","$\\begin{bmatrix} 4 \\quad 10 \\quad 18 \\end{bmatrix}$","$32$","$\\begin{bmatrix} 14 \\end{bmatrix}$"]'::jsonb, '$\begin{bmatrix} 32 \end{bmatrix}$', 1.00, 'গুণ করে পাই, $AB = \begin{bmatrix} (1 \times 4) + (2 \times 5) + (3 \times 6) \end{bmatrix} = \begin{bmatrix} 4 + 10 + 18 \end{bmatrix} = \begin{bmatrix} 32 \end{bmatrix}$।'),
    ('$A = \begin{bmatrix} 1 \\ 2 \\ 3 \end{bmatrix}$ এবং $B = \begin{bmatrix} 4 \quad 5 \quad 6 \end{bmatrix}$ হলে, $AB$ ম্যাট্রিক্সের ক্রম কত?', 'mcq', '["$1 \\times 1$","$3 \\times 1$","$1 \\times 3$","$3 \\times 3$"]'::jsonb, '$3 \times 3$', 1.00, 'এখানে $A$ এর ক্রম $3 \times 1$ এবং $B$ এর ক্রম $1 \times 3$। সুতরাং $AB$ ম্যাট্রিক্সের ক্রম হবে $3 \times 3$।'),
    ('$A = \begin{bmatrix} 1 \quad 2 \\ 3 \quad 4 \end{bmatrix}$ হলে, $A^2$ ম্যাট্রিক্স নিচের কোনটি?', 'mcq', '["$\\begin{bmatrix} 1 \\quad 4 \\\\ 9 \\quad 16 \\end{bmatrix}$","$\\begin{bmatrix} 7 \\quad 10 \\\\ 15 \\quad 22 \\end{bmatrix}$","$\\begin{bmatrix} 5 \\quad 6 \\\\ 12 \\quad 15 \\end{bmatrix}$","$\\begin{bmatrix} 7 \\quad 15 \\\\ 10 \\quad 22 \\end{bmatrix}$"]'::jsonb, '$\begin{bmatrix} 7 \quad 10 \\ 15 \quad 22 \end{bmatrix}$', 1.00, '$A^2 = \begin{bmatrix} 1 \quad 2 \\ 3 \quad 4 \end{bmatrix} \begin{bmatrix} 1 \quad 2 \\ 3 \quad 4 \end{bmatrix} = \begin{bmatrix} 1+6 \quad 2+8 \\ 3+12 \quad 6+16 \end{bmatrix} = \begin{bmatrix} 7 \quad 10 \\ 15 \quad 22 \end{bmatrix}$।'),
    ('$A = \begin{bmatrix} 1 \quad -1 \\ -1 \quad 1 \end{bmatrix}$ হলে, $A^2$ এর মান নিচের কোনটি?', 'mcq', '["$A$","$2A$","$I$","$0$"]'::jsonb, '$2A$', 1.00, '$A^2 = \begin{bmatrix} 1 \quad -1 \\ -1 \quad 1 \end{bmatrix} \begin{bmatrix} 1 \quad -1 \\ -1 \quad 1 \end{bmatrix} = \begin{bmatrix} 1+1 \quad -1-1 \\ -1-1 \quad 1+1 \end{bmatrix} = \begin{bmatrix} 2 \quad -2 \\ -2 \quad 2 \end{bmatrix} = 2\begin{bmatrix} 1 \quad -1 \\ -1 \quad 1 \end{bmatrix} = 2A$।'),
    ('$A = \begin{bmatrix} \cos\theta \quad -\sin\theta \\ \sin\theta \quad \cos\theta \end{bmatrix}$ হলে, $A^2$ নিচের কোনটি?', 'mcq', '["$\\begin{bmatrix} \\cos 2\\theta \\quad -\\sin 2\\theta \\\\ \\sin 2\\theta \\quad \\cos 2\\theta \\end{bmatrix}$","$\\begin{bmatrix} \\cos^2\\theta \\quad \\sin^2\\theta \\\\ \\sin^2\\theta \\quad \\cos^2\\theta \\end{bmatrix}$","$\\begin{bmatrix} 1 \\quad 0 \\\\ 0 \\quad 1 \\end{bmatrix}$","$\\begin{bmatrix} \\cos 2\\theta \\quad \\sin 2\\theta \\\\ -\\sin 2\\theta \\quad \\cos 2\\theta \\end{bmatrix}$"]'::jsonb, '$\begin{bmatrix} \cos 2\theta \quad -\sin 2\theta \\ \sin 2\theta \quad \cos 2\theta \end{bmatrix}$', 1.00, 'গুণ করে ত্রিকোণমিতির সূত্র প্রয়োগ করলে পাই: $\begin{bmatrix} \cos^2\theta-\sin^2\theta \quad -2\sin\theta\cos\theta \\ 2\sin\theta\cos\theta \quad \cos^2\theta-\sin^2\theta \end{bmatrix} = \begin{bmatrix} \cos 2\theta \quad -\sin 2\theta \\ \sin 2\theta \quad \cos 2\theta \end{bmatrix}$।'),
    ('$A = \begin{bmatrix} 1 \quad 2 \\ 0 \quad -1 \end{bmatrix}$ এবং $B = \begin{bmatrix} 2 \quad 1 \\ 1 \quad 0 \end{bmatrix}$ হলে, $AB$ নিচের কোনটি?', 'mcq', '["$\\begin{bmatrix} 4 \\quad 1 \\\\ -1 \\quad 0 \\end{bmatrix}$","$\\begin{bmatrix} 2 \\quad 2 \\\\ 0 \\quad 0 \\end{bmatrix}$","$\\begin{bmatrix} 4 \\quad -1 \\\\ 1 \\quad 0 \\end{bmatrix}$","$\\begin{bmatrix} 2 \\quad 3 \\\\ 1 \\quad -1 \\end{bmatrix}$"]'::jsonb, '$\begin{bmatrix} 4 \quad 1 \\ -1 \quad 0 \end{bmatrix}$', 1.00, '$AB = \begin{bmatrix} (1\times2)+(2\times1) \quad (1\times1)+(2\times0) \\ (0\times2)+(-1\times1) \quad (0\times1)+(-1\times0) \end{bmatrix} = \begin{bmatrix} 4 \quad 1 \\ -1 \quad 0 \end{bmatrix}$।'),
    ('$A = \begin{bmatrix} 2 \quad 1 \\ 3 \quad 2 \end{bmatrix}$ এবং $f(x) = x^2 - 4x + I$ হলে, $f(A)$ এর মান কত?', 'mcq', '["$\\begin{bmatrix} 1 \\quad 0 \\\\ 0 \\quad 1 \\end{bmatrix}$","$\\begin{bmatrix} 0 \\quad 0 \\\\ 0 \\quad 0 \\end{bmatrix}$","$\\begin{bmatrix} 2 \\quad 1 \\\\ 3 \\quad 2 \\end{bmatrix}$","$\\begin{bmatrix} 4 \\quad 0 \\\\ 0 \\quad 4 \\end{bmatrix}$"]'::jsonb, '$\begin{bmatrix} 0 \quad 0 \\ 0 \quad 0 \end{bmatrix}$', 1.00, 'এখানে $A^2 = \begin{bmatrix} 7 \quad 4 \\ 12 \quad 7 \end{bmatrix}$। সুতরাং $f(A) = A^2 - 4A + I = \begin{bmatrix} 7-8+1 \quad 4-4+0 \\ 12-12+0 \quad 7-8+1 \end{bmatrix} = \begin{bmatrix} 0 \quad 0 \\ 0 \quad 0 \end{bmatrix}$।'),
    ('$A = \begin{bmatrix} i \quad 0 \\ 0 \quad i \end{bmatrix}$ (যেখানে $i = \sqrt{-1}$) হলে, $A^2$ এর মান কোনটি?', 'mcq', '["$I$","$-I$","$A$","$0$"]'::jsonb, '$-I$', 1.00, '$A^2 = \begin{bmatrix} i^2 \quad 0 \\ 0 \quad i^2 \end{bmatrix} = \begin{bmatrix} -1 \quad 0 \\ 0 \quad -1 \end{bmatrix} = -\begin{bmatrix} 1 \quad 0 \\ 0 \quad 1 \end{bmatrix} = -I$।'),
    ('$A = \begin{bmatrix} x \quad 4 \\ 3 \quad 6 \end{bmatrix}$ ম্যাট্রিক্সটি ব্যতিক্রমী (Singular) হলে, $x$ এর মান কত?', 'mcq', '["$2$","$-2$","$3$","$6$"]'::jsonb, '$2$', 1.00, 'ম্যাট্রিক্সটি ব্যতিক্রমী হলে এর নির্ণায়ক মান শূন্য হবে। অর্থাৎ $6x - 12 = 0 \implies 6x = 12 \implies x = 2$।'),
    ('$A = \begin{bmatrix} k+3 \quad 2 \\ 4 \quad k+1 \end{bmatrix}$ ম্যাট্রিক্সটি ব্যতিক্রমী হলে, $k$ এর মান কত?', 'mcq', '["$1, -5$","$-1, 5$","$2, -3$","$1, 5$"]'::jsonb, '$1, -5$', 1.00, 'নির্ণায়ক মান শূন্য ধরে, $(k+3)(k+1) - 8 = 0 \implies k^2 + 4k + 3 - 8 = 0 \implies k^2 + 4k - 5 = 0 \implies (k+5)(k-1) = 0 \implies k = 1, -5$।'),
    ('$A = \begin{bmatrix} 2 \quad 3 \\ 5 \quad 7 \end{bmatrix}$ হলে, $\text{adj}(A)$ নিচের কোনটি?', 'mcq', '["$\\begin{bmatrix} 7 \\quad -3 \\\\ -5 \\quad 2 \\end{bmatrix}$","$\\begin{bmatrix} -7 \\quad 3 \\\\ 5 \\quad -2 \\end{bmatrix}$","$\\begin{bmatrix} 2 \\quad -3 \\\\ -5 \\quad 7 \\end{bmatrix}$","$\\begin{bmatrix} 7 \\quad 3 \\\\ 5 \\quad 2 \\end{bmatrix}$"]'::jsonb, '$\begin{bmatrix} 7 \quad -3 \\ -5 \quad 2 \end{bmatrix}$', 1.00, '$2 \times 2$ ক্রমের ম্যাট্রিক্সের অ্যাডজয়েন্ট নির্ণয়ে প্রধান কর্ণের ভুক্তি দুটি স্থান বিনিময় করে ($2$ ও $7$) এবং অপর কর্ণের ভুক্তি দুটির চিহ্ন পরিবর্তন হয় ($-3$ ও $-5$)।'),
    ('$A = \begin{bmatrix} 3 \quad 5 \\ 1 \quad 2 \end{bmatrix}$ হলে, $A^{-1}$ নিচের কোনটি?', 'mcq', '["$\\begin{bmatrix} 2 \\quad -5 \\\\ -1 \\quad 3 \\end{bmatrix}$","$\\begin{bmatrix} 2 \\quad 5 \\\\ 1 \\quad 3 \\end{bmatrix}$","$\\begin{bmatrix} -2 \\quad 5 \\\\ 1 \\quad -3 \\end{bmatrix}$","$\\begin{bmatrix} 3 \\quad -5 \\\\ -1 \\quad 2 \\end{bmatrix}$"]'::jsonb, '$\begin{bmatrix} 2 \quad -5 \\ -1 \quad 3 \end{bmatrix}$', 1.00, 'এখানে $|A| = (3 \times 2) - (5 \times 1) = 6 - 5 = 1$। সুতরাং $A^{-1} = \frac{1}{|A|}\text{adj}(A) = \frac{1}{1}\begin{bmatrix} 2 \quad -5 \\ -1 \quad 3 \end{bmatrix} = \begin{bmatrix} 2 \quad -5 \\ -1 \quad 3 \end{bmatrix}$।'),
    ('$A = \begin{bmatrix} 4 \quad 3 \\ 2 \quad 2 \end{bmatrix}$ হলে, $A^{-1}$ কোনটি?', 'mcq', '["$\\frac{1}{2}\\begin{bmatrix} 2 \\quad -3 \\\\ -2 \\quad 4 \\end{bmatrix}$","$\\frac{1}{2}\\begin{bmatrix} 4 \\quad -3 \\\\ -2 \\quad 2 \\end{bmatrix}$","$\\begin{bmatrix} 2 \\quad -3 \\\\ -2 \\quad 4 \\end{bmatrix}$","$\\frac{1}{2}\\begin{bmatrix} 2 \\quad 3 \\\\ 2 \\quad 4 \\end{bmatrix}$"]'::jsonb, '$\frac{1}{2}\begin{bmatrix} 2 \quad -3 \\ -2 \quad 4 \end{bmatrix}$', 1.00, 'এখানে $|A| = (4 \times 2) - (3 \times 2) = 8 - 6 = 2$। সুতরাং $A^{-1} = \frac{1}{2}\begin{bmatrix} 2 \quad -3 \\ -2 \quad 4 \end{bmatrix}$।'),
    ('$A = \begin{bmatrix} 2 \quad 0 \\ 0 \quad 4 \end{bmatrix}$ হলে, $A^{-1}$ নিচের কোনটি?', 'mcq', '["$\\begin{bmatrix} \\frac{1}{2} \\quad 0 \\\\ 0 \\quad \\frac{1}{4} \\end{bmatrix}$","$\\begin{bmatrix} 4 \\quad 0 \\\\ 0 \\quad 2 \\end{bmatrix}$","$\\begin{bmatrix} -2 \\quad 0 \\\\ 0 \\quad -4 \\end{bmatrix}$","$\\begin{bmatrix} \\frac{1}{4} \\quad 0 \\\\ 0 \\quad \\frac{1}{2} \\end{bmatrix}$"]'::jsonb, '$\begin{bmatrix} \frac{1}{2} \quad 0 \\ 0 \quad \frac{1}{4} \end{bmatrix}$', 1.00, 'কর্ণ ম্যাট্রিক্সের বিপরীত ম্যাট্রিক্স নির্ণয়ের ক্ষেত্রে শুধু প্রধান কর্ণের ভুক্তিগুলো উল্টে যায় (ব্যস্তানুপাতিক হয়)। তাই $A^{-1} = \begin{bmatrix} \frac{1}{2} \quad 0 \\ 0 \quad \frac{1}{4} \end{bmatrix}$।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: Demo Question
-- Subject: Physics | Chapter: Work | Questions: 0
INSERT INTO public.exam_templates (title, subject, chapter_name, total_marks, description, is_archived)
VALUES ('Demo Question', 'Physics', 'Work', 10.00, '', FALSE);

-- Template: নির্ণায়ক সেট ০১
-- Subject: গণিত ১ম পত্র | Chapter: নির্ণায়ক | Questions: 50
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'নির্ণায়ক সেট ০১', 'গণিত ১ম পত্র', 'নির্ণায়ক', 50.00,
        'সময়: ৪৫ মিনিট। পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('$\begin{vmatrix} 4 \quad -3 \\ 2 \quad 5 \end{vmatrix}$ নির্ণায়কটির মান কত?', 'mcq', '["$14$","$26$","$-26$","$20$"]'::jsonb, '$26$', 1.00, 'নির্ণায়কের মান $= (4 \times 5) - (-3 \times 2) = 20 - (-6) = 20 + 6 = 26$।'),
    ('$\begin{vmatrix} \cos\theta \quad -\sin\theta \\ \sin\theta \quad \cos\theta \end{vmatrix}$ এর মান নিচের কোনটি?', 'mcq', '["$0$","$-1$","$1$","$\\cos 2\\theta$"]'::jsonb, '$1$', 1.00, 'মান $= \cos^2\theta - (-\sin^2\theta) = \cos^2\theta + \sin^2\theta = 1$।'),
    ('$\begin{vmatrix} \sec\theta \quad \tan\theta \\ \tan\theta \quad \sec\theta \end{vmatrix}$ নির্ণায়কটির মান কত?', 'mcq', '["$0$","$1$","$-1$","$2$"]'::jsonb, '$1$', 1.00, 'মান $= \sec^2\theta - \tan^2\theta = 1$।'),
    ('$\begin{vmatrix} 1 \quad 2 \quad 3 \\ 0 \quad 4 \quad 5 \\ 0 \quad 0 \quad 6 \end{vmatrix}$ নির্ণায়কটির মান কত?', 'mcq', '["$0$","$11$","$24$","$30$"]'::jsonb, '$24$', 1.00, 'উর্ধ্ব ত্রিভুজাকার নির্ণায়কের মান তার প্রধান কর্ণের ভুক্তিগুলোর গুণফলের সমান। অর্থাৎ $1 \times 4 \times 6 = 24$।'),
    ('$\begin{vmatrix} 0 \quad 3 \quad 0 \\ 2 \quad 0 \quad 4 \\ 0 \quad 5 \quad 0 \end{vmatrix}$ নির্ণায়কটির মান কত?', 'mcq', '["$0$","$30$","$-30$","$60$"]'::jsonb, '$0$', 1.00, '১ম সারি বরাবর বিস্তার করে পাই, $-3(0 - 0) = 0$।'),
    ('$\begin{vmatrix} a \quad 0 \quad 0 \\ 0 \quad b \quad 0 \\ 0 \quad 0 \quad c \end{vmatrix}$ নির্ণায়কটির মান কোনটি?', 'mcq', '["$a+b+c$","$abc$","$0$","$1$"]'::jsonb, '$abc$', 1.00, 'কর্ণ ম্যাট্রিক্সের নির্ণায়কের মান প্রধান কর্ণের ভুক্তিগুলোর গুণফলের সমান, অর্থাৎ $abc$।'),
    ('$\begin{vmatrix} \ln x \quad \ln y \\ \ln y \quad \ln x \end{vmatrix}$ এর মান নিচের কোনটি?', 'mcq', '["$\\ln(x^2 - y^2)$","$(\\ln x)^2 - (\\ln y)^2$","$0$","$1$"]'::jsonb, '$(\ln x)^2 - (\ln y)^2$', 1.00, 'আড়াআড়ি গুণ করে পাই, $(\ln x \times \ln x) - (\ln y \times \ln y) = (\ln x)^2 - (\ln y)^2$।'),
    ('যদি $i = \sqrt{-1}$ হয়, তবে $\begin{vmatrix} i \quad 1 \\ -1 \quad i \end{vmatrix}$ এর মান কত?', 'mcq', '["$-2$","$0$","$2$","$2i$"]'::jsonb, '$0$', 1.00, 'মান $= (i \times i) - (1 \times -1) = i^2 + 1 = -1 + 1 = 0$।'),
    ('$\begin{vmatrix} 2 \quad -1 \quad 3 \\ 1 \quad 0 \quad 2 \\ 0 \quad 2 \quad 1 \end{vmatrix}$ নির্ণায়কটির মান কত?', 'mcq', '["$-1$","$1$","$-5$","$5$"]'::jsonb, '$-1$', 1.00, '১ম কলাম বরাবর বিস্তার করে পাই: $2(0 - 4) - 1(-1 - 6) + 0 = -8 + 7 = -1$।'),
    ('$\begin{vmatrix} 10 \quad 20 \quad 30 \\ 40 \quad 50 \quad 60 \\ 70 \quad 80 \quad 90 \end{vmatrix}$ নির্ণায়কটির মান কত?', 'mcq', '["$0$","$100$","$1000$","$-100$"]'::jsonb, '$0$', 1.00, 'নির্ণায়কের ভুক্তিগুলো সমান্তর প্রগমনে ( সমান ব্যবধানে) থাকলে তার মান সর্বদা $0$ হয়।'),
    ('কোনো নির্ণায়কের $(i, j)$ তম ভুক্তির অনুরাশি $M_{ij}$ এবং সহগুণক $A_{ij}$ হলে, এদের মধ্যে সম্পর্ক কোনটি?', 'mcq', '["$A_{ij} = M_{ij}$","$A_{ij} = (-1)^{i+j} M_{ij}$","$A_{ij} = (-1)^{i-j} M_{ij}$","$M_{ij} = -A_{ij}$"]'::jsonb, '$A_{ij} = (-1)^{i+j} M_{ij}$', 1.00, 'সংজ্ঞানুসারে, সহগুণক $A_{ij} = (-1)^{i+j} \times \text{অনুরাশি } (M_{ij})$।'),
    ('$\begin{vmatrix} 2 \quad -3 \quad 5 \\ 6 \quad 0 \quad 4 \\ 1 \quad 5 \quad -7 \end{vmatrix}$ নির্ণায়কের $0$ ভুক্তিটির অনুরাশি (Minor) কত?', 'mcq', '["$-19$","$19$","$-9$","$9$"]'::jsonb, '$-19$', 1.00, '$0$ এর অবস্থান $(2,2)$ তম স্থানে। এর সারি ও কলাম বাদ দিলে অনুরাশি $= \begin{vmatrix} 2 \quad 5 \\ 1 \quad -7 \end{vmatrix} = -14 - 5 = -19$।'),
    ('$\begin{vmatrix} 1 \quad -2 \quad 3 \\ 4 \quad 5 \quad -6 \\ 7 \quad -8 \quad 9 \end{vmatrix}$ নির্ণায়কের $4$ ভুক্তিটির সহগুণক (Cofactor) কত?', 'mcq', '["$6$","$-6$","$42$","$-42$"]'::jsonb, '$-6$', 1.00, '$4$ এর অবস্থান $(2,1)$ তম স্থানে। তাই সহগুণক $= (-1)^{2+1} \begin{vmatrix} -2 \quad 3 \\ -8 \quad 9 \end{vmatrix} = -(-18 + 24) = -6$।'),
    ('$\begin{vmatrix} 3 \quad 1 \quad -2 \\ 2 \quad -3 \quad 4 \\ 5 \quad 2 \quad 1 \end{vmatrix}$ নির্ণায়কের $(2, 3)$ তম ভুক্তির সহগুণক কত?', 'mcq', '["$1$","$-1$","$11$","$-11$"]'::jsonb, '$-1$', 1.00, '$(2,3)$ তম ভুক্তির সহগুণক $= (-1)^{2+3} \begin{vmatrix} 3 \quad 1 \\ 5 \quad 2 \end{vmatrix} = -(6 - 5) = -1$।'),
    ('$\begin{vmatrix} -1 \quad 4 \\ 2 \quad 3 \end{vmatrix}$ নির্ণায়কে $2$ এর সহগুণক কোনটি?', 'mcq', '["$4$","$-4$","$3$","$-1$"]'::jsonb, '$-4$', 1.00, '$2$ এর অবস্থান $(2,1)$ তম স্থানে। এর অনুরাশি $4$ এবং সহগুণক $= (-1)^{2+1} \times 4 = -4$।'),
    ('একটি $3 \times 3$ নির্ণায়কের $a_{32}$ তম ভুক্তির সহগুণকের চিহ্ন নিচের কোনটি?', 'mcq', '["$+$ (ধনাত্মক)","$-$ (ঋণাত্মক)","$\\pm$","চিহ্নহীন"]'::jsonb, '$-$ (ঋণাত্মক)', 1.00, '$a_{32}$ এর ক্ষেত্রে $(-1)^{3+2} = (-1)^5 = -1$, অর্থাৎ চিহ্ন হবে ঋণাত্মক ($-$)।'),
    ('কোনো নির্ণায়কের যেকোনো সারির ভুক্তিগুলোকে তাদের নিজ নিজ সহগুণক দ্বারা গুণ করে যোগ করলে যোগফল কী হবে?', 'mcq', '["$0$ হবে","$1$ হবে","নির্ণায়কের মানের সমান হবে","নির্ণায়কের মানের ঋণাত্মক হবে"]'::jsonb, 'নির্ণায়কের মানের সমান হবে', 1.00, 'নির্ণায়কের ধর্ম অনুযায়ী, কোনো সারি বা কলামের ভুক্তি ও তাদের নিজ নিজ সহগুণকের গুণফলের সমষ্টি নির্ণায়কের মানের ($\Delta$) সমান।'),
    ('কোনো নির্ণায়কের একটি সারির ভুক্তিগুলোকে অন্য একটি সারির অনুরূপ ভুক্তির সহগুণক দ্বারা গুণ করে যোগ করলে ফলাফল কত হবে?', 'mcq', '["নির্ণায়কের মানের সমান","$0$","$1$","$-1$"]'::jsonb, '$0$', 1.00, 'একটি সারির ভুক্তিগুলোর সাথে অন্য সারির সহগুণকগুলোর গুণফলের সমষ্টি সর্বদা শূন্য ($0$) হয়।'),
    ('কোনো নির্ণায়কের দুইটি সারি বা কলাম অভিন্ন (সমান) হলে, ওই নির্ণায়কের মান কত হয়?', 'mcq', '["$1$","$-1$","$0$","অসংজ্ঞায়িত"]'::jsonb, '$0$', 1.00, 'নির্ণায়কের মৌলিক ধর্ম অনুসারে, যেকোনো দুটি সারি বা কলাম একই হলে নির্ণায়কের মান $0$ হয়।'),
    ('কোনো নির্ণায়কের পাশাপাশি দুইটি সারি বা কলাম পরস্পর স্থান বিনিময় করলে নির্ণায়কের মানের কী পরিবর্তন হয়?', 'mcq', '["মান অপরিবর্তিত থাকে","মান শূন্য হয়ে যায়","শুধু চিহ্ন পরিবর্তিত হয়","মান দ্বিগুণ হয়"]'::jsonb, 'শুধু চিহ্ন পরিবর্তিত হয়', 1.00, 'দুইটি সারি বা কলাম পরস্পর স্থান বিনিময় করলে নির্ণায়কের সাংখ্যিক মান একই থাকে, শুধু চিহ্ন পরিবর্তিত হয় ($\Delta$ থাকলে $-\Delta$ হয়)।'),
    ('$\begin{vmatrix} 2 \quad 3 \quad 5 \\ 7 \quad 8 \quad 9 \\ 4 \quad 6 \quad 10 \end{vmatrix}$ নির্ণায়কটির মান কত?', 'mcq', '["$0$","$15$","$30$","$-15$"]'::jsonb, '$0$', 1.00, 'এখানে ৩য় সারিটি ১ম সারির দ্বিগুণ ($R_3 = 2R_1$)। দুটি সারি সমানুপাতিক হওয়ায় নির্ণায়কের মান $0$।'),
    ('$\begin{vmatrix} x+y \quad z \quad 1 \\ y+z \quad x \quad 1 \\ z+x \quad y \quad 1 \end{vmatrix}$ নির্ণায়কটির মান নিচের কোনটি?', 'mcq', '["$x+y+z$","$1$","$0$","$xyz$"]'::jsonb, '$0$', 1.00, '$C_1^{\prime} = C_1 + C_2$ প্রয়োগ করলে ১ম কলামের সব ভুক্তি $(x+y+z)$ হয়। এটি কমন নিলে ১ম ও ৩য় কলাম অভিন্ন ($1, 1, 1$) হয়ে যায়, তাই মান $0$।'),
    ('$\begin{vmatrix} a-b \quad b-c \quad c-a \\ b-c \quad c-a \quad a-b \\ c-a \quad a-b \quad b-c \end{vmatrix}$ এর মান কত?', 'mcq', '["$0$","$1$","$a+b+c$","$3abc$"]'::jsonb, '$0$', 1.00, '$C_1^{\prime} = C_1 + C_2 + C_3$ প্রয়োগ করলে ১ম কলামের সকল ভুক্তি $0$ হয়ে যায়। তাই নির্ণায়কের মান $0$।'),
    ('কোনো নির্ণায়কের একটি সারির সকল ভুক্তিকে $k$ দ্বারা গুণ করলে নির্ণায়কের মান কত গুণ হয়?', 'mcq', '["$k$ গুণ","$k^2$ গুণ","$k^3$ গুণ","অপরিবর্তিত থাকে"]'::jsonb, '$k$ গুণ', 1.00, 'নির্ণায়কের যেকোনো একটি সারি বা কলামকে $k$ দ্বারা গুণ করলে পুরো নির্ণায়কের মান $k$ গুণ বৃদ্ধি পায়।'),
    ('যদি $A$ একটি বর্গ ম্যাট্রিক্স হয় এবং $|A| = 5$ হয়, তবে $|A^T|$ এর মান কত?', 'mcq', '["$-5$","$\\frac{1}{5}$","$5$","$25$"]'::jsonb, '$5$', 1.00, 'কোনো ম্যাট্রিক্সকে ট্রান্সপোজ করলে তার নির্ণায়কের মানের কোনো পরিবর্তন হয় না, অর্থাৎ $|A^T| = |A| = 5$।'),
    ('$\begin{vmatrix} 13 \quad 16 \quad 19 \\ 14 \quad 17 \quad 20 \\ 15 \quad 18 \quad 21 \end{vmatrix}$ নির্ণায়কটির মান কত?', 'mcq', '["$0$","$1$","$-3$","$9$"]'::jsonb, '$0$', 1.00, '$R_2^{\prime} = R_2 - R_1$ এবং $R_3^{\prime} = R_3 - R_2$ প্রয়োগ করলে দুটি সারির সকল ভুক্তি $1$ হয়ে যায় (অভিন্ন সারি)। তাই মান $0$।'),
    ('$\begin{vmatrix} 1 \quad bc \quad a(b+c) \\ 1 \quad ca \quad b(c+a) \\ 1 \quad ab \quad c(a+b) \end{vmatrix}$ এর মান নিচের কোনটি?', 'mcq', '["$abc$","$ab+bc+ca$","$0$","$1$"]'::jsonb, '$0$', 1.00, '$C_3^{\prime} = C_3 + C_2$ করলে ৩য় কলামের ভুক্তিগুলো সব $(ab+bc+ca)$ হয়। কমন নিলে ১ম ও ৩য় কলাম অভিন্ন হওয়ায় মান $0$ হবে।'),
    ('বিজোড় ক্রমের (যেমন: $3 \times 3$) যেকোনো বিপ্রতিসম (Skew-symmetric) ম্যাট্রিক্সের নির্ণায়কের মান সর্বদা কত হয়?', 'mcq', '["$1$","$-1$","$0$","পূর্ণবর্গ সংখ্যা"]'::jsonb, '$0$', 1.00, 'বিজোড় ক্রমের বিপ্রতিসম নির্ণায়কের মান সর্বদা শূন্য ($0$) হয়।'),
    ('$\begin{vmatrix} 1 \quad 1 \quad 1 \\ a \quad b \quad c \\ a^2 \quad b^2 \quad c^2 \end{vmatrix}$ এর উৎপাদকে বিশ্লেষিত রূপ কোনটি?', 'mcq', '["$(a+b)(b+c)(c+a)$","$(a-b)(b-c)(c-a)$","$a^2+b^2+c^2$","$abc(a-b)(b-c)$"]'::jsonb, '$(a-b)(b-c)(c-a)$', 1.00, 'এটি একটি আদর্শ চক্রক্রমিক নির্ণায়ক যার সূত্র: $(a-b)(b-c)(c-a)$।'),
    ('$\begin{vmatrix} 1 \quad 1 \quad 1 \\ 1 \quad 2 \quad 3 \\ 1 \quad 4 \quad 9 \end{vmatrix}$ নির্ণায়কটির মান কত?', 'mcq', '["$0$","$1$","$2$","$6$"]'::jsonb, '$2$', 1.00, 'সূত্র $(a-b)(b-c)(c-a)$ এ $a=1, b=2, c=3$ বসিয়ে পাই: $(1-2)(2-3)(3-1) = (-1)(-1)(2) = 2$।'),
    ('এককের একটি কাল্পনিক ঘনমূল $\omega$ হলে, $\begin{vmatrix} 1 \quad \omega \quad \omega^2 \\ \omega \quad \omega^2 \quad 1 \\ \omega^2 \quad 1 \quad \omega \end{vmatrix}$ এর মান কত?', 'mcq', '["$0$","$1$","$-3$","$3$"]'::jsonb, '$0$', 1.00, '$C_1^{\prime} = C_1 + C_2 + C_3$ প্রয়োগ করলে ১ম কলামের প্রতিটি ভুক্তি $(1 + \omega + \omega^2) = 0$ হয়। তাই মান $0$।'),
    ('এককের একটি কাল্পনিক ঘনমূল $\omega$ হলে, $\begin{vmatrix} 1 \quad -\omega \quad \omega^2 \\ -\omega \quad \omega^2 \quad 1 \\ \omega^2 \quad 1 \quad -\omega \end{vmatrix}$ এর মান কত?', 'mcq', '["$0$","$-4$","$4$","$1$"]'::jsonb, '$-4$', 1.00, 'বিস্তার করে পাই: $1(-\omega^3 - 1) + \omega(\omega^2 - \omega^2) + \omega^2(-\omega - \omega^4) = -2 + 0 + \omega^2(-2\omega) = -2 - 2\omega^3 = -4$।'),
    ('$\begin{vmatrix} a \quad b \quad c \\ b \quad c \quad a \\ c \quad a \quad b \end{vmatrix}$ নির্ণায়কটির মান নিচের কোনটি?', 'mcq', '["$a^3+b^3+c^3$","$3abc - a^3 - b^3 - c^3$","$a^3+b^3+c^3-3abc$","$0$"]'::jsonb, '$3abc - a^3 - b^3 - c^3$', 1.00, 'চক্রক্রমিক নির্ণায়কটি বিস্তার করলে পাওয়া যায়: $-(a^3 + b^3 + c^3 - 3abc) = 3abc - a^3 - b^3 - c^3$।'),
    ('$\begin{vmatrix} 1 \quad 1 \quad 1 \\ a \quad b \quad c \\ a^3 \quad b^3 \quad c^3 \end{vmatrix}$ নির্ণায়কটির মান কোনটি?', 'mcq', '["$(a-b)(b-c)(c-a)$","$(a-b)(b-c)(c-a)(a+b+c)$","$(a+b+c)^3$","$3abc$"]'::jsonb, '$(a-b)(b-c)(c-a)(a+b+c)$', 1.00, 'আদর্শ সূত্রানুসারে এই নির্ণায়কের মান $= (a-b)(b-c)(c-a)(a+b+c)$।'),
    ('$\begin{vmatrix} 2 \quad 1 \quad 1 \\ 1 \quad 3 \quad 1 \\ 1 \quad 1 \quad 4 \end{vmatrix}$ নির্ণায়কটির মান কত?', 'mcq', '["$15$","$17$","$24$","$12$"]'::jsonb, '$17$', 1.00, '১ম সারি বরাবর বিস্তার করে পাই: $2(12 - 1) - 1(4 - 1) + 1(1 - 3) = 22 - 3 - 2 = 17$।'),
    ('$\begin{vmatrix} \log x \quad \log y \quad \log z \\ \log 2x \quad \log 2y \quad \log 2z \\ \log 3x \quad \log 3y \quad \log 3z \end{vmatrix}$ এর মান কত?', 'mcq', '["$\\log(6xyz)$","$0$","$1$","$\\log 6$"]'::jsonb, '$0$', 1.00, '$R_2^{\prime} = R_2 - R_1$ এবং $R_3^{\prime} = R_3 - R_1$ করলে ২য় সারিতে সব $\log 2$ এবং ৩য় সারিতে সব $\log 3$ আসে, যা সমানুপাতিক। তাই মান $0$।'),
    ('$\begin{vmatrix} x \quad 2 \\ 8 \quad x \end{vmatrix} = 0$ হলে, $x$ এর মান কত?', 'mcq', '["$4$","$-4$","$\\pm 4$","$\\pm 16$"]'::jsonb, '$\pm 4$', 1.00, 'বিস্তার করে পাই, $x^2 - 16 = 0 \implies x^2 = 16 \implies x = \pm 4$।'),
    ('$\begin{vmatrix} x-1 \quad 2 \\ 3 \quad x-2 \end{vmatrix} = 0$ সমীকরণের মূলগুলো নিচের কোনটি?', 'mcq', '["$4, -1$","$-4, 1$","$2, 3$","$1, 2$"]'::jsonb, '$4, -1$', 1.00, '$(x-1)(x-2) - 6 = 0 \implies x^2 - 3x + 2 - 6 = 0 \implies x^2 - 3x - 4 = 0 \implies (x-4)(x+1) = 0 \implies x = 4, -1$।'),
    ('$\begin{vmatrix} x \quad a \quad a \\ a \quad x \quad a \\ a \quad a \quad x \end{vmatrix} = 0$ সমীকরণের একটি মূল $x = -2a$ হলে, অপর মূলটি কত?', 'mcq', '["$0$","$a$","$-a$","$2a$"]'::jsonb, '$a$', 1.00, 'নির্ণায়কটি সমাধান করলে পাওয়া যায় $(x + 2a)(x - a)^2 = 0$। সুতরাং অপর মূলটি হলো $x = a$।'),
    ('$\begin{vmatrix} 1 \quad 2 \quad 3 \\ 2 \quad x \quad 6 \\ 3 \quad 4 \quad 7 \end{vmatrix} = 0$ হলে, $x$ এর মান কত?', 'mcq', '["$2$","$4$","$6$","$0$"]'::jsonb, '$4$', 1.00, 'দেখা যাচ্ছে ২য় সারিটি ১ম সারির দ্বিগুণ হলে নির্ণায়কটি শূন্য হবে ($R_2 = 2R_1$)। তাই $x = 2 \times 2 = 4$।'),
    ('$\begin{vmatrix} 1 \quad 1 \quad 1 \\ 1 \quad x \quad 1 \\ 1 \quad 1 \quad x \end{vmatrix} = 0$ হলে, $x$ এর মান কত?', 'mcq', '["$0$","$1$","$-1$","$2$"]'::jsonb, '$1$', 1.00, '$x = 1$ বসালে নির্ণায়কের তিনটি সারিই অভিন্ন ($1, 1, 1$) হয়ে যায় এবং মান $0$ হয়। তাই $x = 1$।'),
    ('$\begin{vmatrix} x+4 \quad 2 \quad 2 \\ 2 \quad x+4 \quad 2 \\ 2 \quad 2 \quad x+4 \end{vmatrix} = 0$ হলে, $x$ এর মানগুলো কী কী?', 'mcq', '["$8, 2, 2$","$-8, -2, -2$","$-4, -2, -2$","$4, -2, -2$"]'::jsonb, '$-8, -2, -2$', 1.00, 'সবগুলো সারি যোগ করলে $(x+8)$ এবং বিয়োগ করলে $(x+2)$ উৎপাদক পাওয়া যায়। অর্থাৎ $(x+8)(x+2)^2 = 0 \implies x = -8, -2, -2$।'),
    ('যদি $\begin{vmatrix} p \quad 2 \\ 2 \quad p \end{vmatrix} = \begin{vmatrix} 3 \quad 4 \\ 1 \quad 3 \end{vmatrix}$ হয়, তবে $p$ এর মান কত?', 'mcq', '["$\\pm 2$","$\\pm 3$","$3$","$\\pm 5$"]'::jsonb, '$\pm 3$', 1.00, 'উভয়পক্ষে বিস্তার করে পাই, $p^2 - 4 = 9 - 4 \implies p^2 - 4 = 5 \implies p^2 = 9 \implies p = \pm 3$।'),
    ('$\begin{vmatrix} 1 \quad 2 \quad 1 \\ 3 \quad 4 \quad 1 \\ 5 \quad 6 \quad 1 \end{vmatrix}$ নির্ণায়কটির মান কত?', 'mcq', '["$0$","$2$","$-2$","$4$"]'::jsonb, '$0$', 1.00, '$R_2^{\prime} = R_2 - R_1$ এবং $R_3^{\prime} = R_3 - R_2$ প্রয়োগ করলে ২য় ও ৩য় সারি অভিন্ন ($2, 2, 0$) হয়ে যায়। তাই মান $0$।'),
    ('$A$ একটি $3 \times 3$ ক্রমের বর্গ ম্যাট্রিক্স এবং $|A| = 4$ হলে, $|2A|$ এর মান কত?', 'mcq', '["$8$","$16$","$32$","$64$"]'::jsonb, '$32$', 1.00, '$n$ ক্রমের ম্যাট্রিক্সের জন্য $|kA| = k^n|A|$। এখানে $n = 3$ এবং $k = 2$, তাই $|2A| = 2^3 \times 4 = 8 \times 4 = 32$।'),
    ('$A$ একটি $3 \times 3$ ক্রমের ম্যাট্রিক্স এবং $|A| = -5$ হলে, $|A^{-1}|$ এর মান কত?', 'mcq', '["$5$","$-5$","$-\\frac{1}{5}$","$\\frac{1}{5}$"]'::jsonb, '$-\frac{1}{5}$', 1.00, 'বিপরীত ম্যাট্রিক্সের নির্ণায়ক মূল নির্ণায়কের ব্যস্তানুপাতিক, অর্থাৎ $|A^{-1}| = \frac{1}{|A|} = -\frac{1}{5}$।'),
    ('$A$ একটি $3 \times 3$ ক্রমের অব্যতিক্রমী ম্যাট্রিক্স এবং $|A| = 3$ হলে, $|\text{adj}(A)|$ এর মান কত?', 'mcq', '["$3$","$6$","$9$","$27$"]'::jsonb, '$9$', 1.00, 'সূত্রানুসারে, $|\text{adj}(A)| = |A|^{n-1}$। এখানে $n = 3$, তাই $|\text{adj}(A)| = 3^{3-1} = 3^2 = 9$।'),
    ('$A$ ও $B$ একই ক্রমের দুটি বর্গ ম্যাট্রিক্স এবং $|A| = 2, |B| = 3$ হলে, $|AB|$ এর মান কত?', 'mcq', '["$5$","$6$","$\\frac{2}{3}$","$12$"]'::jsonb, '$6$', 1.00, 'গুণফলের নির্ণায়কের ধর্ম অনুসারে, $|AB| = |A| \times |B| = 2 \times 3 = 6$।'),
    ('ক্রেমারের নিয়মে $a_1x + b_1y = c_1$ এবং $a_2x + b_2y = c_2$ সমীকরণ জোটের ক্ষেত্রে $\Delta_x$ নিচের কোনটি?', 'mcq', '["$\\begin{vmatrix} a_1 \\quad b_1 \\\\ a_2 \\quad b_2 \\end{vmatrix}$","$\\begin{vmatrix} c_1 \\quad b_1 \\\\ c_2 \\quad b_2 \\end{vmatrix}$","$\\begin{vmatrix} a_1 \\quad c_1 \\\\ a_2 \\quad c_2 \\end{vmatrix}$","$\\begin{vmatrix} b_1 \\quad c_1 \\\\ b_2 \\quad c_2 \\end{vmatrix}$"]'::jsonb, '$\begin{vmatrix} c_1 \quad b_1 \\ c_2 \quad b_2 \end{vmatrix}$', 1.00, 'ক্রেমারের নিয়মে $\Delta_x$ নির্ণয়ের সময় মূল নির্ণায়কের $x$ এর সহগগুলোর কলামটি ধ্রুবক পদ ($c_1, c_2$) দ্বারা প্রতিস্থাপিত হয়।'),
    ('$2x + 3y = 7$ এবং $x - y = 1$ সমীকরণ জোটের নির্ণায়ক $\Delta$ এর মান কত?', 'mcq', '["$-5$","$5$","$1$","$-1$"]'::jsonb, '$-5$', 1.00, 'সহগগুলোর নির্ণায়ক $\Delta = \begin{vmatrix} 2 \quad 3 \\ 1 \quad -1 \end{vmatrix} = (2 \times -1) - (3 \times 1) = -2 - 3 = -5$।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: বিপরীত ত্রিকোণমিতিক ফাংশন ও ত্রিকোণমিতিক সমীকরণ - সেট ০১
-- Subject: উচ্চতর গণিত ২য় পত্র | Chapter: অধ্যায় ৭: বিপরীত ত্রিকোণমিতিক ফাংশন ও ত্রিকোণমিতিক সমীকরণ | Questions: 50
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'বিপরীত ত্রিকোণমিতিক ফাংশন ও ত্রিকোণমিতিক সমীকরণ - সেট ০১', 'উচ্চতর গণিত ২য় পত্র', 'অধ্যায় ৭: বিপরীত ত্রিকোণমিতিক ফাংশন ও ত্রিকোণমিতিক সমীকরণ', 50.00,
        'সময়: ৫০ মিনিট | পূর্ণমান: ৫০। পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('$\sin\left(2\cos^{-1}\frac{3}{5}\right)$ এর মান কত?', 'mcq', '["$\\frac{12}{25}$","$\\frac{24}{25}$","$\\frac{7}{25}$","$\\frac{4}{5}$"]'::jsonb, '$\frac{24}{25}$', 1.00, 'ধরি, $\cos^{-1}\frac{3}{5} = \theta \Rightarrow \cos\theta = \frac{3}{5}$ এবং $\sin\theta = \frac{4}{5}$। সুতরাং $\sin 2\theta = 2\sin\theta\cos\theta = 2 \times \frac{4}{5} \times \frac{3}{5} = \frac{24}{25}$।'),
    ('$\tan^{-1}x + 2\cot^{-1}x = \frac{2\pi}{3}$ হলে $x$ এর মান কত?', 'mcq', '["$\\frac{1}{\\sqrt{3}}$","$\\sqrt{3}$","$1$","$-1$"]'::jsonb, '$\sqrt{3}$', 1.00, '$(\tan^{-1}x + \cot^{-1}x) + \cot^{-1}x = \frac{2\pi}{3} \Rightarrow \frac{\pi}{2} + \cot^{-1}x = \frac{2\pi}{3} \Rightarrow \cot^{-1}x = \frac{\pi}{6} \Rightarrow x = \cot\frac{\pi}{6} = \sqrt{3}$।'),
    ('$\sin\theta = -1$ হলে $\theta$ এর সাধারণ মান কোনটি?', 'mcq', '["$(2n+1)\\frac{\\pi}{2}$","$(4n-1)\\frac{\\pi}{2}$","$(4n+1)\\frac{\\pi}{2}$","$2n\\pi - \\frac{\\pi}{2}$"]'::jsonb, '$(4n-1)\frac{\pi}{2}$', 1.00, '$\sin\theta = -1$ হলে আদর্শ সাধারণ সমাধান হলো $\theta = (4n-1)\frac{\pi}{2}$ অথবা $2n\pi - \frac{\pi}{2}$ (এখানে B অপশনটি প্রচলিত বোর্ড স্ট্যান্ডার্ড)।'),
    ('$\sec^2\theta + \tan^2\theta = 3$ হলে $\theta$ এর সাধারণ সমাধান কোনটি?', 'mcq', '["$n\\pi \\pm \\frac{\\pi}{6}$","$n\\pi \\pm \\frac{\\pi}{3}$","$n\\pi \\pm \\frac{\\pi}{4}$","$2n\\pi \\pm \\frac{\\pi}{4}$"]'::jsonb, '$n\pi \pm \frac{\pi}{4}$', 1.00, '$1 + \tan^2\theta + \tan^2\theta = 3 \Rightarrow 2\tan^2\theta = 2 \Rightarrow \tan^2\theta = 1 = \tan^2\left(\frac{\pi}{4}\right) \Rightarrow \theta = n\pi \pm \frac{\pi}{4}$।'),
    ('$\sin^{-1}\left(-\frac{1}{2}\right)$ এর মুখ্যমান কত?', 'mcq', '["$\\frac{\\pi}{6}$","$-\\frac{\\pi}{6}$","$\\frac{5\\pi}{6}$","$-\\frac{\\pi}{3}$"]'::jsonb, '$-\frac{\pi}{6}$', 1.00, 'আমরা জানি, $\sin^{-1}(-x) = -\sin^{-1}x$। সুতরাং $\sin^{-1}\left(-\frac{1}{2}\right) = -\sin^{-1}\left(\frac{1}{2}\right) = -\frac{\pi}{6}$, যা $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$ সীমার অন্তর্ভুক্ত।'),
    ('$f(x) = \cos^{-1}x$ ফাংশনটির ডোমেন কোনটি?', 'mcq', '["$(-1, 1)$","$[-1, 1]$","$[0, \\pi]$","$\\left[-\\frac{\\pi}{2}, \\frac{\\pi}{2}\\right]$"]'::jsonb, '$[-1, 1]$', 1.00, '$\cos\theta$ এর মান সর্বদা $-1$ থেকে $1$ এর মধ্যে সীমাবদ্ধ থাকে, তাই $\cos^{-1}x$ ফাংশনের ডোমেন হলো $[-1, 1]$।'),
    ('$\tan^{-1}x$ ফাংশনটির রেঞ্জ বা মুখ্যমানের সীমা কোনটি?', 'mcq', '["$\\left[-\\frac{\\pi}{2}, \\frac{\\pi}{2}\\right]$","$\\left(-\\frac{\\pi}{2}, \\frac{\\pi}{2}\\right)$","$[0, \\pi]$","$(0, \\pi)$"]'::jsonb, '$\left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$', 1.00, '$\tan\left(\pm\frac{\pi}{2}\right)$ অসংজ্ঞায়িত হওয়ায় $\tan^{-1}x$ এর মুখ্যমানের সীমা বা রেঞ্জ হলো খোলা ব্যবধি $\left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$।'),
    ('$\sin\left(\cos^{-1}\frac{3}{5}\right)$ এর মান কত?', 'mcq', '["$\\frac{3}{4}$","$\\frac{4}{3}$","$\\frac{4}{5}$","$\\frac{3}{5}$"]'::jsonb, '$\frac{4}{5}$', 1.00, 'সমকোণী ত্রিভুজ হতে পাই, ভূমি $= 3$ এবং অতিভুজ $= 5$ হলে লম্ব $= \sqrt{5^2 - 3^2} = 4$। সুতরাং $\sin\left(\sin^{-1}\frac{4}{5}\right) = \frac{4}{5}$।'),
    ('$\tan^{-1}\frac{1}{2} + \tan^{-1}\frac{1}{3}$ এর মান নিচের কোনটি?', 'mcq', '["$\\frac{\\pi}{6}$","$\\frac{\\pi}{4}$","$\\frac{\\pi}{3}$","$\\frac{\\pi}{2}$"]'::jsonb, '$\frac{\pi}{4}$', 1.00, 'সূত্রানুসারে, $\tan^{-1}\frac{\frac{1}{2} + \frac{1}{3}}{1 - \frac{1}{2}\cdot\frac{1}{3}} = \tan^{-1}\frac{\frac{5}{6}}{\frac{5}{6}} = \tan^{-1}(1) = \frac{\pi}{4}$।'),
    ('$\sin\cot^{-1}\tan\cos^{-1}x$ এর মান কত?', 'mcq', '["$x$","$\\sqrt{1-x^2}$","$\\frac{1}{x}$","$1$"]'::jsonb, '$x$', 1.00, '$\sin\cot^{-1}\tan\cos^{-1}x = \sin\cot^{-1}\left(\frac{\sqrt{1-x^2}}{x}\right) = \sin\sin^{-1}(x) = x$।'),
    ('$2\tan^{-1}\frac{1}{3} + \tan^{-1}\frac{1}{7}$ এর মান কত?', 'mcq', '["$\\frac{\\pi}{2}$","$\\frac{\\pi}{3}$","$\\frac{\\pi}{4}$","$\\pi$"]'::jsonb, '$\frac{\pi}{4}$', 1.00, '$2\tan^{-1}\frac{1}{3} = \tan^{-1}\frac{\frac{2}{3}}{1-\frac{1}{9}} = \tan^{-1}\frac{3}{4}$। অতঃপর $\tan^{-1}\frac{3}{4} + \tan^{-1}\frac{1}{7} = \tan^{-1}\frac{\frac{3}{4}+\frac{1}{7}}{1-\frac{3}{28}} = \tan^{-1}(1) = \frac{\pi}{4}$।'),
    ('$\sin^{-1}x + \sin^{-1}y = \frac{\pi}{2}$ হলে $x^2 + y^2$ এর মান কত?', 'mcq', '["$0$","$1$","$2$","$-1$"]'::jsonb, '$1$', 1.00, 'দেওয়া আছে, $\sin^{-1}y = \frac{\pi}{2} - \sin^{-1}x = \cos^{-1}x = \sin^{-1}\sqrt{1-x^2}$। সুতরাং $y = \sqrt{1-x^2} \Rightarrow x^2 + y^2 = 1$।'),
    ('$\cos\tan^{-1}\cot\sin^{-1}x$ এর সমান নিচের কোনটি?', 'mcq', '["$\\sqrt{1-x^2}$","$\\frac{1}{x}$","$x$","$\\sqrt{1+x^2}$"]'::jsonb, '$x$', 1.00, '$\cos\tan^{-1}\cot\sin^{-1}x = \cos\tan^{-1}\left(\frac{\sqrt{1-x^2}}{x}\right) = \cos\cos^{-1}(x) = x$।'),
    ('$\tan\left(\cos^{-1}\frac{4}{5}\right)$ এর মান কত?', 'mcq', '["$\\frac{3}{4}$","$\\frac{4}{3}$","$\\frac{3}{5}$","$\\frac{5}{3}$"]'::jsonb, '$\frac{3}{4}$', 1.00, 'সমকোণী ত্রিভুজে ভূমি $= 4$, অতিভুজ $= 5$ হলে লম্ব $= \sqrt{25-16} = 3$। সুতরাং $\tan\left(\tan^{-1}\frac{3}{4}\right) = \frac{3}{4}$।'),
    ('$\sec^2(\tan^{-1}2) + \csc^2(\cot^{-1}3)$ এর মান কত?', 'mcq', '["$5$","$10$","$13$","$15$"]'::jsonb, '$15$', 1.00, 'প্রদত্ত রাশি $= 1 + \tan^2(\tan^{-1}2) + 1 + \cot^2(\cot^{-1}3) = 1 + 2^2 + 1 + 3^2 = 1 + 4 + 1 + 9 = 15$।'),
    ('$\sin\left(2\sin^{-1}\frac{1}{2}\right)$ এর মান কত?', 'mcq', '["$\\frac{1}{2}$","$\\frac{\\sqrt{3}}{2}$","$1$","$\\frac{1}{\\sqrt{2}}$"]'::jsonb, '$\frac{\sqrt{3}}{2}$', 1.00, '$\sin\left(2 \times \frac{\pi}{6}\right) = \sin\left(\frac{\pi}{3}\right) = \frac{\sqrt{3}}{2}$।'),
    ('$\cos\left(2\tan^{-1}\frac{1}{2}\right)$ এর মান কত?', 'mcq', '["$\\frac{3}{5}$","$\\frac{4}{5}$","$\\frac{1}{2}$","$\\frac{2}{5}$"]'::jsonb, '$\frac{3}{5}$', 1.00, 'আমরা জানি, $2\tan^{-1}x = \cos^{-1}\frac{1-x^2}{1+x^2}$। সুতরাং $\cos\cos^{-1}\left(\frac{1-\frac{1}{4}}{1+\frac{1}{4}}\right) = \frac{\frac{3}{4}}{\frac{5}{4}} = \frac{3}{5}$।'),
    ('$\tan^{-1}1 + \tan^{-1}2 + \tan^{-1}3$ এর মান কত?', 'mcq', '["$0$","$\\frac{\\pi}{2}$","$\\pi$","$2\\pi$"]'::jsonb, '$\pi$', 1.00, '$\tan^{-1}1 = \frac{\pi}{4}$ এবং যেহেতু $2 \times 3 = 6 > 1$, তাই $\tan^{-1}2 + \tan^{-1}3 = \pi + \tan^{-1}\frac{2+3}{1-6} = \pi - \frac{\pi}{4} = \frac{3\pi}{4}$। যোগফল $= \frac{\pi}{4} + \frac{3\pi}{4} = \pi$।'),
    ('$\sin^{-1}\frac{4}{5} + \cos^{-1}\frac{2}{\sqrt{5}}$ এর সমান কোনটি?', 'mcq', '["$\\tan^{-1}\\frac{11}{2}$","$\\tan^{-1}\\frac{2}{11}$","$\\tan^{-1}\\frac{5}{11}$","$\\tan^{-1}11$"]'::jsonb, '$\tan^{-1}\frac{11}{2}$', 1.00, '$\sin^{-1}\frac{4}{5} = \tan^{-1}\frac{4}{3}$ এবং $\cos^{-1}\frac{2}{\sqrt{5}} = \tan^{-1}\frac{1}{2}$। অতঃপর $\tan^{-1}\frac{4}{3} + \tan^{-1}\frac{1}{2} = \tan^{-1}\frac{\frac{4}{3}+\frac{1}{2}}{1-\frac{4}{6}} = \tan^{-1}\frac{11}{2}$।'),
    ('$\cot\left(\sin^{-1}\frac{1}{2}\right)$ এর মান কত?', 'mcq', '["$\\frac{1}{\\sqrt{3}}$","$\\sqrt{3}$","$1$","$\\frac{\\sqrt{3}}{2}$"]'::jsonb, '$\sqrt{3}$', 1.00, '$\sin^{-1}\frac{1}{2} = \frac{\pi}{6}$। সুতরাং $\cot\left(\frac{\pi}{6}\right) = \sqrt{3}$।'),
    ('$\sin\left(\frac{\pi}{2} - \cos^{-1}x\right)$ এর মান নিচের কোনটি?', 'mcq', '["$\\sqrt{1-x^2}$","$x$","$-x$","$\\frac{1}{x}$"]'::jsonb, '$x$', 1.00, 'আমরা জানি, $\sin^{-1}x + \cos^{-1}x = \frac{\pi}{2} \Rightarrow \frac{\pi}{2} - \cos^{-1}x = \sin^{-1}x$। সুতরাং $\sin(\sin^{-1}x) = x$।'),
    ('$\tan\left(\tan^{-1}\frac{1}{3} + \tan^{-1}\frac{1}{2}\right)$ এর মান কত?', 'mcq', '["$\\frac{5}{6}$","$\\frac{\\pi}{4}$","$1$","$\\sqrt{3}$"]'::jsonb, '$1$', 1.00, '$\tan\left(\tan^{-1}\frac{\frac{1}{3}+\frac{1}{2}}{1-\frac{1}{6}}\right) = \tan(\tan^{-1}1) = 1$।'),
    ('$2\tan^{-1}x$ এর সূত্র নিচের কোনটি?', 'mcq', '["$\\sin^{-1}\\frac{2x}{1-x^2}$","$\\sin^{-1}\\frac{2x}{1+x^2}$","$\\cos^{-1}\\frac{1+x^2}{1-x^2}$","$\\tan^{-1}\\frac{2x}{1+x^2}$"]'::jsonb, '$\sin^{-1}\frac{2x}{1+x^2}$', 1.00, 'মৌলিক সূত্রানুসারে, $2\tan^{-1}x = \sin^{-1}\frac{2x}{1+x^2} = \cos^{-1}\frac{1-x^2}{1+x^2} = \tan^{-1}\frac{2x}{1-x^2}$।'),
    ('$3\sin^{-1}x$ এর সমান নিচের কোনটি?', 'mcq', '["$\\sin^{-1}(3x - 4x^3)$","$\\sin^{-1}(4x^3 - 3x)$","$\\sin^{-1}(3x + 4x^3)$","$\\cos^{-1}(3x - 4x^3)$"]'::jsonb, '$\sin^{-1}(3x - 4x^3)$', 1.00, '$\sin 3\theta = 3\sin\theta - 4\sin^3\theta$ সূত্র হতে সরাসরি পাওয়া যায় $3\sin^{-1}x = \sin^{-1}(3x - 4x^3)$।'),
    ('$\cos^{-1}\left(-\frac{1}{\sqrt{2}}\right)$ এর মুখ্যমান কত?', 'mcq', '["$-\\frac{\\pi}{4}$","$\\frac{\\pi}{4}$","$\\frac{3\\pi}{4}$","$\\frac{5\\pi}{4}$"]'::jsonb, '$\frac{3\pi}{4}$', 1.00, 'আমরা জানি, $\cos^{-1}(-x) = \pi - \cos^{-1}x$। সুতরাং $\pi - \cos^{-1}\left(\frac{1}{\sqrt{2}}\right) = \pi - \frac{\pi}{4} = \frac{3\pi}{4}$।'),
    ('$\tan^{-1}(-\sqrt{3})$ এর মুখ্যমান কত?', 'mcq', '["$-\\frac{\\pi}{3}$","$\\frac{2\\pi}{3}$","$-\\frac{\\pi}{6}$","$\\frac{5\\pi}{6}$"]'::jsonb, '$-\frac{\pi}{3}$', 1.00, '$\tan^{-1}(-x) = -\tan^{-1}x$ হওয়ায় $\tan^{-1}(-\sqrt{3}) = -\tan^{-1}(\sqrt{3}) = -\frac{\pi}{3}$।'),
    ('$\sin\left(\tan^{-1}\frac{3}{4}\right)$ এর মান কত?', 'mcq', '["$\\frac{4}{5}$","$\\frac{3}{5}$","$\\frac{5}{3}$","$\\frac{3}{4}$"]'::jsonb, '$\frac{3}{5}$', 1.00, 'লম্ব $= 3$, ভূমি $= 4$ হলে অতিভুজ $= \sqrt{3^2+4^2} = 5$। সুতরাং $\sin\left(\sin^{-1}\frac{3}{5}\right) = \frac{3}{5}$।'),
    ('$\cos^{-1}x - \sin^{-1}x = \frac{\pi}{6}$ হলে $x$ এর মান কত?', 'mcq', '["$\\frac{\\sqrt{3}}{2}$","$\\frac{1}{\\sqrt{2}}$","$\\frac{1}{2}$","$1$"]'::jsonb, '$\frac{1}{2}$', 1.00, 'আমরা জানি, $\cos^{-1}x + \sin^{-1}x = \frac{\pi}{2}$। সমীকরণ দুটি বিয়োগ করলে $2\sin^{-1}x = \frac{\pi}{3} \Rightarrow \sin^{-1}x = \frac{\pi}{6} \Rightarrow x = \sin\frac{\pi}{6} = \frac{1}{2}$।'),
    ('$\sin^{-1}x + \sin^{-1}y = \pi$ হলে $(x, y)$ এর মান কোনটি?', 'mcq', '["$(0, 0)$","$(1, 1)$","$(-1, -1)$","$(1, -1)$"]'::jsonb, '$(1, 1)$', 1.00, '$\sin^{-1}x$ এর সর্বোচ্চ মুখ্যমান $\frac{\pi}{2}$। তাই দুটি ফাংশনের যোগফল $\pi$ হতে হলে প্রত্যেকের মান $\frac{\pi}{2}$ হতে হবে। অর্থাৎ $x = 1, y = 1$।'),
    ('$\cos^{-1}x + \cos^{-1}y + \cos^{-1}z = 3\pi$ হলে $x + y + z$ এর মান কত?', 'mcq', '["$0$","$3$","$-3$","$1$"]'::jsonb, '$-3$', 1.00, '$\cos^{-1}$ ফাংশনের সর্বোচ্চ মান $\pi$। তাই তিনটির যোগফল $3\pi$ হলে প্রত্যেকের মান $\pi$ হবে। অর্থাৎ $x = y = z = \cos\pi = -1$। সুতরাং $x+y+z = -3$।'),
    ('$\sin^{-1}\frac{3}{5} + \sin^{-1}\frac{4}{5}$ এর মান কত?', 'mcq', '["$\\frac{\\pi}{4}$","$\\frac{\\pi}{3}$","$\\frac{\\pi}{2}$","$\\pi$"]'::jsonb, '$\frac{\pi}{2}$', 1.00, '$\sin^{-1}\frac{3}{5} = \cos^{-1}\frac{4}{5}$। সুতরাং $\cos^{-1}\frac{4}{5} + \sin^{-1}\frac{4}{5} = \frac{\pi}{2}$।'),
    ('$\sec^2(\tan^{-1}5) + \csc^2(\cot^{-1}2)$ এর মান কত?', 'mcq', '["$29$","$30$","$31$","$35$"]'::jsonb, '$31$', 1.00, 'প্রদত্ত রাশি $= 1 + \tan^2(\tan^{-1}5) + 1 + \cot^2(\cot^{-1}2) = 1 + 25 + 1 + 4 = 31$।'),
    ('$\sin\cot^{-1}\cos\tan^{-1}x$ এর মান নিচের কোনটি?', 'mcq', '["$\\sqrt{\\frac{1+x^2}{2+x^2}}$","$\\sqrt{\\frac{2+x^2}{1+x^2}}$","$\\sqrt{\\frac{1-x^2}{2-x^2}}$","$\\frac{1}{\\sqrt{1+x^2}}$"]'::jsonb, '$\sqrt{\frac{1+x^2}{2+x^2}}$', 1.00, '$\cos\tan^{-1}x = \frac{1}{\sqrt{1+x^2}}$। অতঃপর $\sin\cot^{-1}\left(\frac{1}{\sqrt{1+x^2}}\right) = \sin\sin^{-1}\left(\frac{\sqrt{1+x^2}}{\sqrt{2+x^2}}\right) = \sqrt{\frac{1+x^2}{2+x^2}}$।'),
    ('$\tan\left(2\tan^{-1}\frac{1}{5}\right)$ এর মান কত?', 'mcq', '["$\\frac{2}{5}$","$\\frac{5}{12}$","$\\frac{12}{5}$","$\\frac{5}{13}$"]'::jsonb, '$\frac{5}{12}$', 1.00, '$\tan\left(\tan^{-1}\frac{2 \cdot \frac{1}{5}}{1 - \frac{1}{25}}\right) = \frac{\frac{2}{5}}{\frac{24}{25}} = \frac{2}{5} \times \frac{25}{24} = \frac{5}{12}$।'),
    ('$\sin\theta = 0$ হলে $\theta$ এর সাধারণ মান কোনটি? (যেখানে $n \in \mathbb{Z}$)', 'mcq', '["$2n\\pi$","$n\\pi$","$(2n+1)\\frac{\\pi}{2}$","$(2n+1)\\pi$"]'::jsonb, '$n\pi$', 1.00, 'ত্রিকোণমিতিক সমীকরণের মৌলিক সূত্রানুসারে, $\sin\theta = 0$ হলে $\theta = n\pi$।'),
    ('$\cos\theta = -1$ হলে $\theta$ এর সাধারণ মান কোনটি?', 'mcq', '["$2n\\pi$","$n\\pi$","$(2n+1)\\pi$","$(2n+1)\\frac{\\pi}{2}$"]'::jsonb, '$(2n+1)\pi$', 1.00, '$\cos\theta = -1 = \cos\pi$ হলে সাধারণ সমাধান $\theta = (2n+1)\pi$।'),
    ('$\tan\theta = \frac{1}{\sqrt{3}}$ হলে $\theta$ এর সাধারণ সমাধান কোনটি?', 'mcq', '["$n\\pi + \\frac{\\pi}{6}$","$n\\pi \\pm \\frac{\\pi}{6}$","$2n\\pi + \\frac{\\pi}{6}$","$n\\pi + \\frac{\\pi}{3}$"]'::jsonb, '$n\pi + \frac{\pi}{6}$', 1.00, '$\tan\theta = \frac{1}{\sqrt{3}} = \tan\frac{\pi}{6}$। যেহেতু $\tan\theta = \tan\alpha$ হলে $\theta = n\pi + \alpha$, তাই $\theta = n\pi + \frac{\pi}{6}$।'),
    ('$\sin\theta = \frac{\sqrt{3}}{2}$ হলে $\theta$ এর সাধারণ মান কোনটি?', 'mcq', '["$n\\pi + (-1)^n\\frac{\\pi}{6}$","$n\\pi + (-1)^n\\frac{\\pi}{3}$","$2n\\pi \\pm \\frac{\\pi}{3}$","$n\\pi + \\frac{\\pi}{3}$"]'::jsonb, '$n\pi + (-1)^n\frac{\pi}{3}$', 1.00, '$\sin\theta = \sin\frac{\pi}{3}$। সূত্রানুসারে $\sin\theta = \sin\alpha$ হলে $\theta = n\pi + (-1)^n\alpha = n\pi + (-1)^n\frac{\pi}{3}$।'),
    ('$\cos\theta = \frac{1}{2}$ সমীকরণের সাধারণ সমাধান কোনটি?', 'mcq', '["$2n\\pi \\pm \\frac{\\pi}{6}$","$n\\pi \\pm \\frac{\\pi}{3}$","$2n\\pi \\pm \\frac{\\pi}{3}$","$2n\\pi + \\frac{\\pi}{3}$"]'::jsonb, '$2n\pi \pm \frac{\pi}{3}$', 1.00, '$\cos\theta = \cos\frac{\pi}{3}$। আমরা জানি, $\cos\theta = \cos\alpha$ হলে $\theta = 2n\pi \pm \alpha = 2n\pi \pm \frac{\pi}{3}$।'),
    ('$2\cos^2\theta + 2\sqrt{2}\sin\theta = 3$ হলে সূক্ষ্মকোণ $\theta$ এর মান কত?', 'mcq', '["$\\frac{\\pi}{6}$","$\\frac{\\pi}{4}$","$\\frac{\\pi}{3}$","$\\frac{\\pi}{2}$"]'::jsonb, '$\frac{\pi}{4}$', 1.00, '$2(1-\sin^2\theta) + 2\sqrt{2}\sin\theta - 3 = 0 \Rightarrow 2\sin^2\theta - 2\sqrt{2}\sin\theta + 1 = 0 \Rightarrow (\sqrt{2}\sin\theta - 1)^2 = 0 \Rightarrow \sin\theta = \frac{1}{\sqrt{2}} \Rightarrow \theta = \frac{\pi}{4}$।'),
    ('$\sin\theta + \cos\theta = \sqrt{2}$ হলে $\theta$ এর সাধারণ মান কোনটি?', 'mcq', '["$2n\\pi + \\frac{\\pi}{4}$","$2n\\pi \\pm \\frac{\\pi}{4}$","$n\\pi + \\frac{\\pi}{4}$","$n\\pi + (-1)^n\\frac{\\pi}{4}$"]'::jsonb, '$2n\pi + \frac{\pi}{4}$', 1.00, 'উভয়পক্ষকে $\sqrt{2}$ দ্বারা ভাগ করে পাই, $\cos\left(\theta - \frac{\pi}{4}\right) = 1 \Rightarrow \theta - \frac{\pi}{4} = 2n\pi \Rightarrow \theta = 2n\pi + \frac{\pi}{4}$।'),
    ('$\tan^2\theta = 3$ হলে $\theta$ এর সাধারণ সমাধান কোনটি?', 'mcq', '["$n\\pi + \\frac{\\pi}{3}$","$2n\\pi \\pm \\frac{\\pi}{3}$","$n\\pi \\pm \\frac{\\pi}{3}$","$n\\pi \\pm \\frac{\\pi}{6}$"]'::jsonb, '$n\pi \pm \frac{\pi}{3}$', 1.00, '$\tan^2\theta = (\sqrt{3})^2 = \tan^2\left(\frac{\pi}{3}\right)$। সূত্রানুসারে $\tan^2\theta = \tan^2\alpha$ হলে $\theta = n\pi \pm \alpha = n\pi \pm \frac{\pi}{3}$।'),
    ('$4\sin^2\theta = 3$ হলে $\theta$ এর সাধারণ মান নিচের কোনটি?', 'mcq', '["$n\\pi \\pm \\frac{\\pi}{6}$","$n\\pi \\pm \\frac{\\pi}{3}$","$2n\\pi \\pm \\frac{\\pi}{3}$","$n\\pi + (-1)^n\\frac{\\pi}{3}$"]'::jsonb, '$n\pi \pm \frac{\pi}{3}$', 1.00, '$\sin^2\theta = \frac{3}{4} = \left(\frac{\sqrt{3}}{2}\right)^2 = \sin^2\left(\frac{\pi}{3}\right)$। আমরা জানি, $\sin^2\theta = \sin^2\alpha$ হলে $\theta = n\pi \pm \alpha = n\pi \pm \frac{\pi}{3}$।'),
    ('$\sin 2\theta = \cos\theta$ হলে সূক্ষ্মকোণ $\theta$ এর মান কত?', 'mcq', '["$\\frac{\\pi}{6}$","$\\frac{\\pi}{4}$","$\\frac{\\pi}{3}$","$\\frac{\\pi}{2}$"]'::jsonb, '$\frac{\pi}{6}$', 1.00, '$2\sin\theta\cos\theta = \cos\theta \Rightarrow \sin\theta = \frac{1}{2}$ (যেহেতু সূক্ষ্মকোণের জন্য $\cos\theta \neq 0$) $\Rightarrow \theta = \frac{\pi}{6}$।'),
    ('$\tan 2\theta \tan\theta = 1$ সমীকরণের সাধারণ সমাধান কোনটি?', 'mcq', '["$(2n+1)\\frac{\\pi}{6}$","$n\\pi \\pm \\frac{\\pi}{6}$","$2n\\pi \\pm \\frac{\\pi}{6}$","$n\\pi + \\frac{\\pi}{6}$"]'::jsonb, '$(2n+1)\frac{\pi}{6}$', 1.00, '$\frac{2\tan^2\theta}{1-\tan^2\theta} = 1 \Rightarrow 3\tan^2\theta = 1 \Rightarrow \tan^2\theta = \frac{1}{3} = \tan^2\frac{\pi}{6} \Rightarrow \theta = n\pi \pm \frac{\pi}{6} = (2n+1)\frac{\pi}{6}$ (অপশন অনুযায়ী)।'),
    ('$\cot\theta - \tan\theta = 2$ সমীকরণের সাধারণ সমাধান কোনটি?', 'mcq', '["$(4n+1)\\frac{\\pi}{4}$","$(4n+1)\\frac{\\pi}{8}$","$n\\pi + \\frac{\\pi}{4}$","$2n\\pi + \\frac{\\pi}{8}$"]'::jsonb, '$(4n+1)\frac{\pi}{8}$', 1.00, '$\frac{1-\tan^2\theta}{\tan\theta} = 2 \Rightarrow \frac{2\tan\theta}{1-\tan^2\theta} = 1 \Rightarrow \tan 2\theta = 1 = \tan\frac{\pi}{4} \Rightarrow 2\theta = n\pi + \frac{\pi}{4} \Rightarrow \theta = (4n+1)\frac{\pi}{8}$।'),
    ('$\sin x \cos x = \frac{1}{4}$ হলে $x$ এর একটি সূক্ষ্মকোণী মান কত?', 'mcq', '["$\\frac{\\pi}{6}$","$\\frac{\\pi}{12}$","$\\frac{\\pi}{8}$","$\\frac{\\pi}{4}$"]'::jsonb, '$\frac{\pi}{12}$', 1.00, '$2\sin x\cos x = \frac{1}{2} \Rightarrow \sin 2x = \frac{1}{2} = \sin\frac{\pi}{6} \Rightarrow 2x = \frac{\pi}{6} \Rightarrow x = \frac{\pi}{12}$।'),
    ('$\cos\theta + \sqrt{3}\sin\theta = 2$ সমীকরণের সাধারণ সমাধান কোনটি?', 'mcq', '["$2n\\pi + \\frac{\\pi}{6}$","$2n\\pi + \\frac{\\pi}{3}$","$2n\\pi - \\frac{\\pi}{3}$","$n\\pi + \\frac{\\pi}{3}$"]'::jsonb, '$2n\pi + \frac{\pi}{3}$', 1.00, 'উভয়পক্ষকে $\sqrt{1^2+(\sqrt{3})^2} = 2$ দ্বারা ভাগ করে পাই, $\frac{1}{2}\cos\theta + \frac{\sqrt{3}}{2}\sin\theta = 1 \Rightarrow \cos\left(\theta - \frac{\pi}{3}\right) = 1 \Rightarrow \theta = 2n\pi + \frac{\pi}{3}$।'),
    ('$\tan^{-1}x + \tan^{-1}y = \tan^{-1}\frac{x+y}{1-xy}$ সূত্রটি সরাসরি প্রযোজ্য হবে যখন—', 'mcq', '["$xy > 1$","$xy < 1$","$xy = 1$","$xy \\ge 1$"]'::jsonb, '$xy < 1$', 1.00, '$x > 0, y > 0$ এবং $xy < 1$ হলেই কেবল $\tan^{-1}x + \tan^{-1}y = \tan^{-1}\frac{x+y}{1-xy}$ সূত্রটি সরাসরি প্রযোজ্য হয়।'),
    ('$f(x) = \sin^{-1}x$ ফাংশনটির রেঞ্জ বা মুখ্যমানের সীমা কোনটি?', 'mcq', '["$(-1, 1)$","$[-1, 1]$","$\\left(-\\frac{\\pi}{2}, \\frac{\\pi}{2}\\right)$","$\\left[-\\frac{\\pi}{2}, \\frac{\\pi}{2}\\right]$"]'::jsonb, '$\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$', 1.00, '$\sin^{-1}x$ ফাংশনের ডোমেন $[-1, 1]$ এবং রেঞ্জ বা মুখ্যমানের সীমা হলো বদ্ধ ব্যবধি $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: ভৌত আলোকবিজ্ঞান: ইয়ং-এর দ্বি-চিড় পরীক্ষা ও ব্যতিচার - সেট ০১
-- Subject: পদার্থবিজ্ঞান ২য় পত্র | Chapter: অধ্যায় ৭: ভৌত আলোকবিজ্ঞান (আলোর ব্যতিচার) | Questions: 30
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'ভৌত আলোকবিজ্ঞান: ইয়ং-এর দ্বি-চিড় পরীক্ষা ও ব্যতিচার - সেট ০১', 'পদার্থবিজ্ঞান ২য় পত্র', 'অধ্যায় ৭: ভৌত আলোকবিজ্ঞান (আলোর ব্যতিচার)', 30.00,
        'সময়: ৩০ মিনিট | পূর্ণমান: ৩০। পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('আলোর ব্যতিচার কে আবিষ্কার করেন?', 'mcq', '["আইজ্যাক নিউটন","টমাস ইয়ং","ক্রিশ্চিয়ান হাইগেনস","ম্যাক্সওয়েল"]'::jsonb, 'টমাস ইয়ং', 1.00, '১৮০১ সালে বিজ্ঞানী টমাস ইয়ং দ্বি-চিড় পরীক্ষার মাধ্যমে সর্বপ্রথম আলোর ব্যতিচার ধর্ম প্রমাণ ও আবিষ্কার করেন।'),
    ('দুটি তরঙ্গের পথ পার্থক্য $\Delta x$ এবং দশা পার্থক্য $\delta$ এর মধ্যে সঠিক সম্পর্ক কোনটি?', 'mcq', '["$\\delta = \\frac{2\\pi}{\\lambda} \\Delta x$","$\\Delta x = \\frac{2\\pi}{\\lambda} \\delta$","$\\delta = \\frac{\\lambda}{2\\pi} \\Delta x$","$\\delta = 2\\pi \\lambda \\Delta x$"]'::jsonb, '$\delta = \frac{2\pi}{\lambda} \Delta x$', 1.00, '$\lambda$ পথ পার্থক্যের জন্য দশা পার্থক্য হয় $2\pi$। সুতরাং $\Delta x$ পথ পার্থক্যের জন্য দশা পার্থক্য $\delta = \frac{2\pi}{\lambda} \Delta x$।'),
    ('গঠনমূলক ব্যতিচারের (উজ্জ্বল ডোরা) জন্য পথ পার্থক্য কত হতে হবে? (যেখানে $n = 0, 1, 2, ...$)', 'mcq', '["$(2n+1)\\frac{\\lambda}{2}$","$2n\\frac{\\lambda}{2}$","$(2n-1)\\frac{\\lambda}{2}$","$(n+\\frac{1}{2})\\lambda$"]'::jsonb, '$2n\frac{\lambda}{2}$', 1.00, 'গঠনমূলক ব্যতিচারের শর্ত হলো পথ পার্থক্য $\frac{\lambda}{2}$ এর জোড় গুণিতক বা $\lambda$ এর পূর্ণ গুণিতক হতে হবে, অর্থাৎ $\Delta x = 2n\frac{\lambda}{2} = n\lambda$।'),
    ('ধ্বংসাত্মক ব্যতিচারের (অন্ধকার ডোরা) জন্য পথ পার্থক্য নিচের কোনটি?', 'mcq', '["$n\\lambda$","$2n\\frac{\\lambda}{2}$","$(2n+1)\\frac{\\lambda}{2}$","$2n\\lambda$"]'::jsonb, '$(2n+1)\frac{\lambda}{2}$', 1.00, 'ধ্বংসাত্মক ব্যতিচারের ক্ষেত্রে দুটি তরঙ্গের পথ পার্থক্য $\frac{\lambda}{2}$ এর বিজোড় গুণিতক হয়, অর্থাৎ $\Delta x = (2n+1)\frac{\lambda}{2}$।'),
    ('ইয়ং-এর দ্বি-চিড় পরীক্ষায় গঠনমূলক ব্যতিচার সৃষ্টির জন্য দশা পার্থক্য কত হতে হয়?', 'mcq', '["$2n\\pi$","$(2n+1)\\pi$","$(2n+1)\\frac{\\pi}{2}$","$n\\frac{\\pi}{2}$"]'::jsonb, '$2n\pi$', 1.00, 'গঠনমূলক ব্যতিচারের ক্ষেত্রে পথ পার্থক্য $\Delta x = n\lambda$ হওয়ায় দশা পার্থক্য $\delta = \frac{2\pi}{\lambda} \cdot n\lambda = 2n\pi$ (অর্থাৎ $\pi$ এর জোড় গুণিতক) হয়।'),
    ('ইয়ং-এর দ্বি-চিড় পরীক্ষায় ধ্বংসাত্মক ব্যতিচারের ক্ষেত্রে দশা পার্থক্য কত?', 'mcq', '["$2n\\pi$","$n\\pi$","$(2n+1)\\pi$","$(2n+1)\\frac{\\pi}{2}$"]'::jsonb, '$(2n+1)\pi$', 1.00, 'ধ্বংসাত্মক ব্যতিচারের ক্ষেত্রে পথ পার্থক্য $\frac{\lambda}{2}$ এর বিজোড় গুণিতক হওয়ায় দশা পার্থক্য $\pi$ এর বিজোড় গুণিতক অর্থাৎ $(2n+1)\pi$ হয়।'),
    ('সুসংগত উৎস (Coherent source)-এর ক্ষেত্রে নিচের কোন শর্তটি সঠিক?', 'mcq', '["তরঙ্গদৈর্ঘ্য ভিন্ন হওয়া","দশা পার্থক্য সর্বদা পরিবর্তনশীল থাকা","একই তরঙ্গদৈর্ঘ্য ও নির্দিষ্ট দশা পার্থক্য বজায় থাকা","বিস্তার সর্বদা অসমান হওয়া"]'::jsonb, 'একই তরঙ্গদৈর্ঘ্য ও নির্দিষ্ট দশা পার্থক্য বজায় থাকা', 1.00, 'দুটি উৎস থেকে নির্গত তরঙ্গের কম্পাঙ্ক বা তরঙ্গদৈর্ঘ্য সমান হলে এবং তাদের মধ্যে সর্বদা একটি নির্দিষ্ট দশা পার্থক্য বজায় থাকলে উৎস দুটিকে সুসংগত উৎস বলে।'),
    ('ইয়ং-এর দ্বি-চিড় পরীক্ষায় পরপর দুটি উজ্জ্বল বা পরপর দুটি অন্ধকার ডোরার মধ্যবর্তী ব্যবধান ($\Delta x$) কোনটি?', 'mcq', '["$\\frac{\\lambda D}{2a}$","$\\frac{\\lambda D}{a}$","$\\frac{\\lambda a}{D}$","$\\frac{2\\lambda D}{a}$"]'::jsonb, '$\frac{\lambda D}{a}$', 1.00, 'চিড় দুটির মধ্যবর্তী দূরত্ব $a$ এবং পর্দার দূরত্ব $D$ হলে পরপর দুটি উজ্জ্বল বা অন্ধকার ডোরার ব্যবধান $\Delta x = \frac{\lambda D}{a}$।'),
    ('ইয়ং-এর দ্বি-চিড় পরীক্ষায় একটি উজ্জ্বল বা একটি অন্ধকার ডোরার প্রস্থ ($x$) এর সূত্র কোনটি?', 'mcq', '["$\\frac{\\lambda D}{a}$","$\\frac{\\lambda D}{2a}$","$\\frac{2\\lambda D}{a}$","$\\frac{aD}{\\lambda}$"]'::jsonb, '$\frac{\lambda D}{2a}$', 1.00, 'পরপর দুটি উজ্জ্বল বা অন্ধকার ডোরার ব্যবধানের অর্ধেকই হলো একটি ডোরার প্রস্থ। সুতরাং ডোরার প্রস্থ $x = \frac{\Delta x}{2} = \frac{\lambda D}{2a}$।'),
    ('দুটি আলোক তরঙ্গের পথ পার্থক্য $\frac{\lambda}{4}$ হলে তাদের দশা পার্থক্য কত হবে?', 'mcq', '["$\\pi$","$\\frac{\\pi}{2}$","$\\frac{\\pi}{4}$","$2\\pi$"]'::jsonb, '$\frac{\pi}{2}$', 1.00, 'দশা পার্থক্য, $\delta = \frac{2\pi}{\lambda} \times \Delta x = \frac{2\pi}{\lambda} \times \frac{\lambda}{4} = \frac{\pi}{2}$।'),
    ('একটি তরঙ্গের দুটি বিন্দুর মধ্যে দশা পার্থক্য $\frac{\pi}{3}$ হলে বিন্দু দুটির পথ পার্থক্য কত?', 'mcq', '["$\\frac{\\lambda}{3}$","$\\frac{\\lambda}{6}$","$\\frac{2\\lambda}{3}$","$\\frac{\\lambda}{2}$"]'::jsonb, '$\frac{\lambda}{6}$', 1.00, 'পথ পার্থক্য, $\Delta x = \frac{\lambda}{2\pi} \times \delta = \frac{\lambda}{2\pi} \times \frac{\pi}{3} = \frac{\lambda}{6}$।'),
    ('ইয়ং-এর দ্বি-চিড় পরীক্ষায় চিড় দুটির মধ্যবর্তী দূরত্ব $0.4\text{ mm}$ এবং চিড় হতে পর্দার দূরত্ব $1\text{ m}$। ব্যবহৃত আলোর তরঙ্গদৈর্ঘ্য $6000$ Å হলে পরপর দুটি উজ্জ্বল ডোরার ব্যবধান কত?', 'mcq', '["$1.5\\text{ mm}$","$0.75\\text{ mm}$","$3.0\\text{ mm}$","$1.2\\text{ mm}$"]'::jsonb, '$1.5\text{ mm}$', 1.00, '$\Delta x = \frac{\lambda D}{a} = \frac{6000 \times 10^{-10} \times 1}{0.4 \times 10^{-3}} = 1.5 \times 10^{-3}\text{ m} = 1.5\text{ mm}$।'),
    ('ইয়ং-এর দ্বি-চিড় পরীক্ষায় চিড় দুটির মধ্যবর্তী দূরত্ব অর্ধেক এবং চিড় থেকে পর্দার দূরত্ব দ্বিগুণ করলে ডোরা ব্যবধান কীরূপ হবে?', 'mcq', '["অর্ধেক হবে","দ্বিগুণ হবে","চারগুণ হবে","অপরিবর্তিত থাকবে"]'::jsonb, 'চারগুণ হবে', 1.00, '$\Delta x = \frac{\lambda D}{a}$। প্রশ্নমতে, $\Delta x^\prime = \frac{\lambda (2D)}{a/2} = 4 \left(\frac{\lambda D}{a}\right) = 4\Delta x$, অর্থাৎ ডোরা ব্যবধান চারগুণ হবে।'),
    ('ইয়ং-এর দ্বি-চিড় পরীক্ষার সম্পূর্ণ ব্যবস্থাটিকে বায়ুর পরিবর্তে পানিতে ডুবালে ডোরার প্রস্থের কী পরিবর্তন হবে?', 'mcq', '["ডোরার প্রস্থ বৃদ্ধি পাবে","ডোরার প্রস্থ হ্রাস পাবে","ডোরার প্রস্থ অপরিবর্তিত থাকবে","ব্যতিচার ঝালর অদৃশ্য হয়ে যাবে"]'::jsonb, 'ডোরার প্রস্থ হ্রাস পাবে', 1.00, 'পানিতে আলোর তরঙ্গদৈর্ঘ্য হ্রাস পায় ($\lambda^\prime = \frac{\lambda}{\mu}$)। যেহেতু ডোরার প্রস্থ $x \propto \lambda$, তাই পানিতে ডুবালে ডোরার প্রস্থ হ্রাস পাবে।'),
    ('বায়ুতে ইয়ং-এর দ্বি-চিড় পরীক্ষায় ডোরা ব্যবধান $2.0\text{ mm}$ পাওয়া গেল। পরীক্ষণটি $\frac{4}{3}$ প্রতিসরাঙ্কের পানিতে সম্পন্ন করলে ডোরা ব্যবধান কত হবে?', 'mcq', '["$2.67\\text{ mm}$","$1.5\\text{ mm}$","$1.0\\text{ mm}$","$0.75\\text{ mm}$"]'::jsonb, '$1.5\text{ mm}$', 1.00, 'মাধ্যমের প্রতিসরাঙ্ক $\mu$ হলে নতুন ডোরা ব্যবধান $\Delta x^\prime = \frac{\Delta x}{\mu} = \frac{2.0}{4/3} = \frac{6}{4} = 1.5\text{ mm}$।'),
    ('ইয়ং-এর দ্বি-চিড় পরীক্ষায় কেন্দ্রীয় ডোরাটি সর্বদা কীরূপ হয়?', 'mcq', '["অন্ধকার","উজ্জ্বল","অর্ধ-উজ্জ্বল","রঙিন"]'::jsonb, 'উজ্জ্বল', 1.00, 'কেন্দ্রীয় বিন্দুতে দুটি চিড় থেকে আগত আলোক তরঙ্গের পথ পার্থক্য ও দশা পার্থক্য শূন্য ($0$) হয়। ফলে সেখানে সর্বদা গঠনমূলক ব্যতিচার ঘটে এবং উজ্জ্বল ডোরা সৃষ্টি হয়।'),
    ('ইয়ং-এর দ্বি-চিড় পরীক্ষায় একবর্ণী আলোর পরিবর্তে সাদা আলো ব্যবহার করলে কেন্দ্রীয় ডোরাটি কীরূপ দেখাবে?', 'mcq', '["কালো","লাল","বেগুনি","সাদা"]'::jsonb, 'সাদা', 1.00, 'সাদা আলোর সকল বর্ণের তরঙ্গের জন্যই কেন্দ্রীয় বিন্দুতে পথ পার্থক্য শূন্য হওয়ায় সব বর্ণের গঠনমূলক ব্যতিচার ঘটে। ফলে কেন্দ্রীয় ডোরাটি সাদা হয় এবং এর উভয় পাশে রঙিন ডোরা দেখা যায়।'),
    ('ব্যতিচার সৃষ্টিকারী দুটি সুসংগত তরঙ্গের বিস্তারের অনুপাত $3 : 1$ হলে, পর্দায় সর্বোচ্চ ও সর্বনিম্ন তীব্রতার অনুপাত কত হবে?', 'mcq', '["$3 : 1$","$9 : 1$","$4 : 1$","$16 : 1$"]'::jsonb, '$4 : 1$', 1.00, '$\frac{I_{\max}}{I_{\min}} = \left(\frac{a_1 + a_2}{a_1 - a_2}\right)^2 = \left(\frac{3 + 1}{3 - 1}\right)^2 = \left(\frac{4}{2}\right)^2 = \frac{4}{1} = 4 : 1$।'),
    ('দুটি তরঙ্গের তীব্রতার অনুপাত $16 : 9$। তরঙ্গ দুটি ব্যতিচার সৃষ্টি করলে সর্বোচ্চ ও সর্বনিম্ন তীব্রতার অনুপাত কত হবে?', 'mcq', '["$7 : 1$","$49 : 1$","$25 : 7$","$4 : 3$"]'::jsonb, '$49 : 1$', 1.00, 'বিস্তারের অনুপাত $\frac{a_1}{a_2} = \sqrt{\frac{I_1}{I_2}} = \sqrt{\frac{16}{9}} = \frac{4}{3}$। সুতরাং $\frac{I_{\max}}{I_{\min}} = \left(\frac{4 + 3}{4 - 3}\right)^2 = \frac{49}{1} = 49 : 1$।'),
    ('সমান তীব্রতা $I_0$ বিশিষ্ট দুটি সুসংগত আলোক তরঙ্গের উপরিপাতনের ফলে সৃষ্ট গঠনমূলক ব্যতিচারে লব্ধি তীব্রতা কত হবে?', 'mcq', '["$I_0$","$2I_0$","$4I_0$","$0$"]'::jsonb, '$4I_0$', 1.00, 'লব্ধি তীব্রতা $I = I_1 + I_2 + 2\sqrt{I_1 I_2}\cos\delta$। গঠনমূলক ব্যতিচারে $\cos\delta = 1$, তাই $I_{\max} = I_0 + I_0 + 2I_0(1) = 4I_0$।'),
    ('আলোর ব্যতিচার নিচের কোন সংরক্ষণশীলতার নীতি মেনে চলে?', 'mcq', '["ভরবেগের সংরক্ষণশীলতা","শক্তির সংরক্ষণশীলতা","চার্জের সংরক্ষণশীলতা","ভরের সংরক্ষণশীলতা"]'::jsonb, 'শক্তির সংরক্ষণশীলতা', 1.00, 'ব্যতিচারে অন্ধকার ডোরা থেকে শক্তি বিলুপ্ত না হয়ে উজ্জ্বল ডোরায় স্থানান্তরিত হয়, ফলে গড় তীব্রতা ধ্রুব থাকে। তাই এটি শক্তির নিত্যতা বা সংরক্ষণশীলতার সূত্র মেনে চলে।'),
    ('ইয়ং-এর দ্বি-চিড় পরীক্ষায় ব্যবহৃত আলোর কম্পাঙ্ক $6 \times 10^{14}\text{ Hz}$। পর্দার দূরত্ব $1.5\text{ m}$ এবং পরপর দুটি ডোরার ব্যবধান $0.75\text{ mm}$ হলে চিড় দুটির মধ্যবর্তী দূরত্ব কত?', 'mcq', '["$0.5\\text{ mm}$","$1.0\\text{ mm}$","$1.5\\text{ mm}$","$2.0\\text{ mm}$"]'::jsonb, '$1.0\text{ mm}$', 1.00, 'তরঙ্গদৈর্ঘ্য $\lambda = \frac{c}{f} = \frac{3 \times 10^8}{6 \times 10^{14}} = 5 \times 10^{-7}\text{ m}$। অতঃপর চিড়ের দূরত্ব $a = \frac{\lambda D}{\Delta x} = \frac{5 \times 10^{-7} \times 1.5}{0.75 \times 10^{-3}} = 10^{-3}\text{ m} = 1.0\text{ mm}$।'),
    ('দ্বি-চিড় পরীক্ষায় চিড় দুটির ব্যবধান $0.2\text{ mm}$ এবং পর্দার দূরত্ব $1\text{ m}$। $5000$ Å তরঙ্গদৈর্ঘ্যের আলো ব্যবহৃত হলে একটি উজ্জ্বল ডোরার প্রস্থ কত?', 'mcq', '["$2.5\\text{ mm}$","$1.25\\text{ mm}$","$0.625\\text{ mm}$","$5.0\\text{ mm}$"]'::jsonb, '$1.25\text{ mm}$', 1.00, 'একটি উজ্জ্বল ডোরার প্রস্থ $x = \frac{\lambda D}{2a} = \frac{5000 \times 10^{-10} \times 1}{2 \times 0.2 \times 10^{-3}} = 1.25 \times 10^{-3}\text{ m} = 1.25\text{ mm}$।'),
    ('ইয়ং-এর দ্বি-চিড় পরীক্ষায় পরপর দুটি উজ্জ্বল ডোরার ব্যবধান $0.5\text{ mm}$ হলে কেন্দ্রীয় উজ্জ্বল ডোরা হতে চতুর্থ উজ্জ্বল ডোরার দূরত্ব কত?', 'mcq', '["$1.0\\text{ mm}$","$1.5\\text{ mm}$","$2.0\\text{ mm}$","$2.5\\text{ mm}$"]'::jsonb, '$2.0\text{ mm}$', 1.00, 'কেন্দ্রীয় উজ্জ্বল ডোরা হতে $n$-তম উজ্জ্বল ডোরার দূরত্ব $x_n = n\Delta x = 4 \times 0.5\text{ mm} = 2.0\text{ mm}$।'),
    ('কেন্দ্রীয় উজ্জ্বল ডোরা এবং প্রথম অন্ধকার ডোরার মধ্যবর্তী দূরত্ব নিচের কোনটির সমান?', 'mcq', '["$\\frac{\\lambda D}{a}$","$\\frac{\\lambda D}{2a}$","$\\frac{2\\lambda D}{a}$","$\\frac{\\lambda D}{4a}$"]'::jsonb, '$\frac{\lambda D}{2a}$', 1.00, 'কেন্দ্রীয় উজ্জ্বল ডোরা হতে প্রথম অন্ধকার ডোরার দূরত্ব একটি ডোরার প্রস্থের সমান, অর্থাৎ $x = \frac{\lambda D}{2a}$।'),
    ('দুটি আলোক তরঙ্গের সমীকরণ যথাক্রমে $y_1 = A\sin(\omega t)$ এবং $y_2 = A\cos(\omega t)$ হলে তরঙ্গ দুটির মধ্যে দশা পার্থক্য কত?', 'mcq', '["$0$","$\\frac{\\pi}{4}$","$\\frac{\\pi}{2}$","$\\pi$"]'::jsonb, '$\frac{\pi}{2}$', 1.00, '$y_2 = A\cos(\omega t) = A\sin\left(\omega t + \frac{\pi}{2}\right)$। সুতরাং $y_1$ ও $y_2$ তরঙ্গ দুটির দশা পার্থক্য $\frac{\pi}{2}$।'),
    ('ইয়ং-এর দ্বি-চিড় পরীক্ষায় পর্দার কোনো বিন্দুতে আগত তরঙ্গ দুটির পথ পার্থক্য $2.5\lambda$ হলে ঐ বিন্দুতে কী গঠিত হবে?', 'mcq', '["২য় উজ্জ্বল ডোরা","২য় অন্ধকার ডোরা","৩য় অন্ধকার ডোরা","৩য় উজ্জ্বল ডোরা"]'::jsonb, '৩য় অন্ধকার ডোরা', 1.00, 'পথ পার্থক্য $\Delta x = 2.5\lambda = 5\left(\frac{\lambda}{2}\right) = (2 \cdot 2 + 1)\frac{\lambda}{2}$, যা $\frac{\lambda}{2}$ এর বিজোড় গুণিতক। এখানে $n = 2$ হওয়ায় পর্দায় $(n+1)$ বা ৩য় অন্ধকার ডোরা গঠিত হবে।'),
    ('ইয়ং-এর দ্বি-চিড় পরীক্ষায় নিচের কোন বর্ণের আলোর জন্য ডোরার প্রস্থ সবচেয়ে বেশি হবে?', 'mcq', '["বেগুনি","নীল","সবুজ","লাল"]'::jsonb, 'লাল', 1.00, 'ডোরার প্রস্থ $x = \frac{\lambda D}{2a} \propto \lambda$। দৃশ্যমান আলোর মধ্যে লাল আলোর তরঙ্গদৈর্ঘ্য ($\lambda$) সবচেয়ে বেশি হওয়ায় লাল আলোর জন্য ডোরার প্রস্থ সর্বাধিক হবে।'),
    ('ইয়ং-এর দ্বি-চিড় পরীক্ষায় দুটি চিড়ের একটিকে অস্বচ্ছ পর্দা দিয়ে ঢেকে দিলে কী ঘটবে?', 'mcq', '["ডোরার প্রস্থ দ্বিগুণ হবে","উজ্জ্বল ডোরাগুলোর তীব্রতা বাড়বে","ব্যতিচার ঝালর অদৃশ্য হয়ে একক চিড়ের অপবর্তন ঘটবে","পর্দা সম্পূর্ণ অন্ধকার হয়ে যাবে"]'::jsonb, 'ব্যতিচার ঝালর অদৃশ্য হয়ে একক চিড়ের অপবর্তন ঘটবে', 1.00, 'ব্যতিচারের জন্য দুটি সুসংগত উৎস আবশ্যক। একটি চিড় ঢেকে দিলে ব্যতিচার ঝালর অদৃশ্য হয়ে যাবে এবং অপর চিড়টির জন্য একক চিড়ের অপবর্তন ঝালর দেখা যাবে।'),
    ('দ্বি-চিড় পরীক্ষায় $5000$ Å তরঙ্গদৈর্ঘ্যের আলো ব্যবহার করলে পর্দার একটি নির্দিষ্ট অংশে $60$ টি ডোরা দেখা যায়। একই অংশে অন্য একটি আলো ব্যবহার করে $40$ টি ডোরা দেখা গেলে দ্বিতীয় আলোর তরঙ্গদৈর্ঘ্য কত?', 'mcq', '["$4000$ Å","$6000$ Å","$7500$ Å","$8000$ Å"]'::jsonb, '$7500$ Å', 1.00, 'পর্দার নির্দিষ্ট অংশে $n_1 \lambda_1 = n_2 \lambda_2 \Rightarrow 60 \times 5000 = 40 \times \lambda_2 \Rightarrow \lambda_2 = \frac{300000}{40} = 7500$ Å।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: ভেক্টর ২(A) - বোর্ড স্ট্যান্ডার্ড সেট ০১
-- Subject: উচ্চতর গণিত ১ম পত্র | Chapter: অধ্যায় ২(A): ভেক্টর | Questions: 30
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'ভেক্টর ২(A) - বোর্ড স্ট্যান্ডার্ড সেট ০১', 'উচ্চতর গণিত ১ম পত্র', 'অধ্যায় ২(A): ভেক্টর', 30.00,
        'সময়: ৩০ মিনিট | পূর্ণমান: ৩০। পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('$\vec{A} = 2\hat{i} - 3\hat{j} + 6\hat{k}$ ভেক্টরটির দিক বরাবর একক ভেক্টর কোনটি?', 'mcq', '["$\\frac{2\\hat{i} - 3\\hat{j} + 6\\hat{k}}{7}$","$\\frac{2\\hat{i} - 3\\hat{j} + 6\\hat{k}}{49}$","$\\frac{2\\hat{i} - 3\\hat{j} + 6\\hat{k}}{\\sqrt{13}}$","$\\frac{2\\hat{i} + 3\\hat{j} - 6\\hat{k}}{7}$"]'::jsonb, '$\frac{2\hat{i} - 3\hat{j} + 6\hat{k}}{7}$', 1.00, '$|\vec{A}| = \sqrt{2^2 + (-3)^2 + 6^2} = \sqrt{4 + 9 + 36} = \sqrt{49} = 7$। সুতরাং একক ভেক্টর $\hat{a} = \frac{\vec{A}}{|\vec{A}|} = \frac{2\hat{i} - 3\hat{j} + 6\hat{k}}{7}$।'),
    ('$\vec{r} = 3\hat{i} - 4\hat{j} + 12\hat{k}$ ভেক্টরটির দিক কোসাইনসমূহ (Direction Cosines) নিচের কোনটি?', 'mcq', '["$\\frac{3}{5}, -\\frac{4}{5}, \\frac{12}{5}$","$\\frac{3}{13}, -\\frac{4}{13}, \\frac{12}{13}$","$3, -4, 12$","$\\frac{3}{169}, -\\frac{4}{169}, \\frac{12}{169}$"]'::jsonb, '$\frac{3}{13}, -\frac{4}{13}, \frac{12}{13}$', 1.00, '$|\vec{r}| = \sqrt{3^2 + (-4)^2 + 12^2} = \sqrt{9 + 16 + 144} = 13$। সুতরাং দিক কোসাইনসমূহ হলো $\frac{x}{|\vec{r}|}, \frac{y}{|\vec{r}|}, \frac{z}{|\vec{r}|}$ বা $\frac{3}{13}, -\frac{4}{13}, \frac{12}{13}$।'),
    ('$P(2, 3, -4)$ এবং $Q(5, -1, 2)$ বিন্দু দুটির সংযোজক ভেক্টর $\vec{PQ}$-এর দিক অনুপাত (Direction Ratios) কোনটি?', 'mcq', '["$(7, 2, -2)$","$(-3, 4, -6)$","$(3, -4, 6)$","$(10, -3, -8)$"]'::jsonb, '$(3, -4, 6)$', 1.00, '$\vec{PQ} = (5-2)\hat{i} + (-1-3)\hat{j} + (2 - (-4))\hat{k} = 3\hat{i} - 4\hat{j} + 6\hat{k}$। সুতরাং দিক অনুপাত হলো $(3, -4, 6)$।'),
    ('কোনো ভেক্টর অক্ষত্রয়ের ধনাত্মক দিকের সাথে যথাক্রমে $\alpha, \beta, \gamma$ কোণ উৎপন্ন করলে $\cos^2\alpha + \cos^2\beta + \cos^2\gamma$ এর মান কত?', 'mcq', '["$0$","$1$","$2$","$3$"]'::jsonb, '$1$', 1.00, 'ভেক্টরের দিক কোসাইনগুলোর বর্গের সমষ্টি সর্বদা $1$ হয়, অর্থাৎ $l^2 + m^2 + n^2 = \cos^2\alpha + \cos^2\beta + \cos^2\gamma = 1$।'),
    ('একটি ভেক্টর $X, Y$ ও $Z$ অক্ষের ধনাত্মক দিকের সাথে যথাক্রমে $\alpha, \beta$ ও $\gamma$ কোণ উৎপন্ন করলে $\sin^2\alpha + \sin^2\beta + \sin^2\gamma$ এর মান কত?', 'mcq', '["$0$","$1$","$2$","$3$"]'::jsonb, '$2$', 1.00, '$\sin^2\alpha + \sin^2\beta + \sin^2\gamma = (1-\cos^2\alpha) + (1-\cos^2\beta) + (1-\cos^2\gamma) = 3 - (\cos^2\alpha + \cos^2\beta + \cos^2\gamma) = 3 - 1 = 2$।'),
    ('$\vec{A} = \hat{i} + \hat{j} + \sqrt{2}\hat{k}$ ভেক্টরটি $Z$-অক্ষের ধনাত্মক দিকের সাথে কত কোণ উৎপন্ন করে?', 'mcq', '["$30^\\circ$","$45^\\circ$","$60^\\circ$","$90^\\circ$"]'::jsonb, '$45^\circ$', 1.00, '$|\vec{A}| = \sqrt{1^2 + 1^2 + (\sqrt{2})^2} = 2$। $Z$-অক্ষের সাথে উৎপন্ন কোণ $\gamma$ হলে, $\cos\gamma = \frac{\sqrt{2}}{2} = \frac{1}{\sqrt{2}} \Rightarrow \gamma = 45^\circ$।'),
    ('কোনো ভেক্টর অক্ষত্রয়ের ধনাত্মক দিকের সাথে সমান কোণ উৎপন্ন করলে উহার দিক কোসাইন নিচের কোনটি?', 'mcq', '["$\\frac{1}{3}, \\frac{1}{3}, \\frac{1}{3}$","$\\frac{1}{\\sqrt{3}}, \\frac{1}{\\sqrt{3}}, \\frac{1}{\\sqrt{3}}$","$1, 1, 1$","$\\frac{1}{\\sqrt{2}}, \\frac{1}{\\sqrt{2}}, \\frac{1}{\\sqrt{2}}$"]'::jsonb, '$\frac{1}{\sqrt{3}}, \frac{1}{\sqrt{3}}, \frac{1}{\sqrt{3}}$', 1.00, 'ধরি, সমান কোণটি $\alpha$। তবে $\cos^2\alpha + \cos^2\alpha + \cos^2\alpha = 1 \Rightarrow 3\cos^2\alpha = 1 \Rightarrow \cos\alpha = \frac{1}{\sqrt{3}}$।'),
    ('মূলবিন্দু $O$ এর সাপেক্ষে $A$ ও $B$ বিন্দুর অবস্থান ভেক্টর যথাক্রমে $\vec{OA} = 2\hat{i} + 3\hat{j} - \hat{k}$ এবং $\vec{OB} = 4\hat{i} - \hat{j} + 2\hat{k}$ হলে $|\vec{AB}|$ এর মান কত?', 'mcq', '["$\\sqrt{21}$","$\\sqrt{29}$","$5$","$\\sqrt{19}$"]'::jsonb, '$\sqrt{29}$', 1.00, '$\vec{AB} = \vec{OB} - \vec{OA} = (4-2)\hat{i} + (-1-3)\hat{j} + (2+1)\hat{k} = 2\hat{i} - 4\hat{j} + 3\hat{k}$। সুতরাং $|\vec{AB}| = \sqrt{2^2 + (-4)^2 + 3^2} = \sqrt{29}$।'),
    ('$A$ ও $B$ বিন্দুর অবস্থান ভেক্টর যথাক্রমে $3\hat{i} - 2\hat{j} + 4\hat{k}$ এবং $\hat{i} + 4\hat{j} - 2\hat{k}$ হলে $AB$ রেখাংশের মধ্যবিন্দুর অবস্থান ভেক্টর কোনটি?', 'mcq', '["$2\\hat{i} + \\hat{j} + \\hat{k}$","$4\\hat{i} + 2\\hat{j} + 2\\hat{k}$","$\\hat{i} - 3\\hat{j} + 3\\hat{k}$","$2\\hat{i} - \\hat{j} + \\hat{k}$"]'::jsonb, '$2\hat{i} + \hat{j} + \hat{k}$', 1.00, 'মধ্যবিন্দুর অবস্থান ভেক্টর $= \frac{\vec{a} + \vec{b}}{2} = \frac{(3+1)\hat{i} + (-2+4)\hat{j} + (4-2)\hat{k}}{2} = 2\hat{i} + \hat{j} + \hat{k}$।'),
    ('$A$ ও $B$ বিন্দুর অবস্থান ভেক্টর যথাক্রমে $\vec{a}$ ও $\vec{b}$। $P$ বিন্দুটি $AB$ রেখাংশকে $2 : 3$ অনুপাতে অন্তর্বিভক্ত করলে $P$ বিন্দুর অবস্থান ভেক্টর কোনটি?', 'mcq', '["$\\frac{2\\vec{a} + 3\\vec{b}}{5}$","$\\frac{3\\vec{a} + 2\\vec{b}}{5}$","$\\frac{3\\vec{a} - 2\\vec{b}}{5}$","$\\frac{2\\vec{b} - 3\\vec{a}}{5}$"]'::jsonb, '$\frac{3\vec{a} + 2\vec{b}}{5}$', 1.00, 'অন্তর্বিভক্তির সূত্রানুসারে, $m_1 : m_2 = 2 : 3$ হলে অবস্থান ভেক্টর $= \frac{m_2\vec{a} + m_1\vec{b}}{m_1 + m_2} = \frac{3\vec{a} + 2\vec{b}}{2 + 3} = \frac{3\vec{a} + 2\vec{b}}{5}$।'),
    ('$A$ ও $B$ বিন্দুর অবস্থান ভেক্টর যথাক্রমে $\vec{a}$ এবং $\vec{b}$। $C$ বিন্দুটি $AB$ রেখাংশকে $3 : 2$ অনুপাতে বহির্বিভক্ত করলে $C$ বিন্দুর অবস্থান ভেক্টর কোনটি?', 'mcq', '["$3\\vec{a} - 2\\vec{b}$","$3\\vec{b} - 2\\vec{a}$","$\\frac{3\\vec{b} - 2\\vec{a}}{5}$","$2\\vec{b} - 3\\vec{a}$"]'::jsonb, '$3\vec{b} - 2\vec{a}$', 1.00, 'বহির্বিভক্তির সূত্রানুসারে, অবস্থান ভেক্টর $= \frac{m_1\vec{b} - m_2\vec{a}}{m_1 - m_2} = \frac{3\vec{b} - 2\vec{a}}{3 - 2} = 3\vec{b} - 2\vec{a}$।'),
    ('$\triangle ABC$-এর শীর্ষবিন্দু $A, B, C$ এর অবস্থান ভেক্টর যথাক্রমে $\vec{a}, \vec{b}, \vec{c}$ হলে ত্রিভুজটির ভরকেন্দ্রের অবস্থান ভেক্টর কোনটি?', 'mcq', '["$\\frac{\\vec{a} + \\vec{b} + \\vec{c}}{2}$","$\\frac{\\vec{a} + \\vec{b} + \\vec{c}}{3}$","$\\vec{a} + \\vec{b} + \\vec{c}$","$\\frac{\\vec{a} + \\vec{b} - \\vec{c}}{3}$"]'::jsonb, '$\frac{\vec{a} + \vec{b} + \vec{c}}{3}$', 1.00, 'ত্রিভুজের শীর্ষত্রয়ের অবস্থান ভেক্টর $\vec{a}, \vec{b}, \vec{c}$ হলে ভরকেন্দ্রের অবস্থান ভেক্টর হয় $\frac{\vec{a} + \vec{b} + \vec{c}}{3}$।'),
    ('$\triangle ABC$-এ ভেক্টর যোগের ত্রিভুজ বিধি অনুসারে $\vec{AB} + \vec{BC} + \vec{CA}$ এর মান কোনটি?', 'mcq', '["$2\\vec{AB}$","$2\\vec{AC}$","$\\vec{0}$","$3\\vec{BC}$"]'::jsonb, '$\vec{0}$', 1.00, 'ভেক্টর যোগের ত্রিভুজ বিধি হতে, $\vec{AB} + \vec{BC} = \vec{AC}$। সুতরাং $\vec{AB} + \vec{BC} + \vec{CA} = \vec{AC} + \vec{CA} = \vec{AC} - \vec{AC} = \vec{0}$।'),
    ('$\triangle ABC$-এর $BC$ বাহুর মধ্যবিন্দু $D$ হলে, $\vec{AB} + \vec{AC}$ সমান নিচের কোনটি?', 'mcq', '["$\\vec{AD}$","$2\\vec{AD}$","$\\frac{1}{2}\\vec{AD}$","$2\\vec{BC}$"]'::jsonb, '$2\vec{AD}$', 1.00, 'ত্রিভুজ বিধি অনুযায়ী $\vec{AB} = \vec{AD} + \vec{DB}$ এবং $\vec{AC} = \vec{AD} + \vec{DC}$। যোগ করে পাই, $\vec{AB} + \vec{AC} = 2\vec{AD}$ (যেহেতু $D$ মধ্যবিন্দু তাই $\vec{DB} + \vec{DC} = \vec{0}$)।'),
    ('$\triangle ABC$-এর ভরকেন্দ্র $G$ হলে, $\vec{GA} + \vec{GB} + \vec{GC}$ এর মান কত?', 'mcq', '["$\\vec{0}$","$3\\vec{GA}$","$\\vec{AB} + \\vec{BC}$","$\\frac{\\vec{a} + \\vec{b} + \\vec{c}}{3}$"]'::jsonb, '$\vec{0}$', 1.00, 'ভরকেন্দ্র $G$ এর অবস্থান ভেক্টর $\vec{g} = \frac{\vec{a}+\vec{b}+\vec{c}}{3} \Rightarrow 3\vec{g} = \vec{a}+\vec{b}+\vec{c}$। সুতরাং $\vec{GA} + \vec{GB} + \vec{GC} = (\vec{a}-\vec{g}) + (\vec{b}-\vec{g}) + (\vec{c}-\vec{g}) = \vec{0}$।'),
    ('$\vec{A} = 2\hat{i} + a\hat{j} - 3\hat{k}$ এবং $\vec{B} = 4\hat{i} - 6\hat{j} - 6\hat{k}$ ভেক্টর দুটি পরস্পর সমান্তরাল হলে $a$ এর মান কত?', 'mcq', '["$3$","$-3$","$2$","$-2$"]'::jsonb, '$-3$', 1.00, 'ভেক্টর দুটি সমান্তরাল হলে সহগগুলোর অনুপাত সমান হয়: $\frac{2}{4} = \frac{a}{-6} = \frac{-3}{-6} \Rightarrow \frac{a}{-6} = \frac{1}{2} \Rightarrow a = -3$।'),
    ('$\vec{A} = 3\hat{i} + 4\hat{j}$ ভেক্টরের সমান্তরাল এবং $10$ একক মানবিশিষ্ট ভেক্টর নিচের কোনটি?', 'mcq', '["$3\\hat{i} + 4\\hat{j}$","$6\\hat{i} + 8\\hat{j}$","$15\\hat{i} + 20\\hat{j}$","$\\frac{3\\hat{i} + 4\\hat{j}}{5}$"]'::jsonb, '$6\hat{i} + 8\hat{j}$', 1.00, 'নির্ণেয় ভেক্টর $= 10 \times \hat{a} = 10 \times \frac{3\hat{i} + 4\hat{j}}{\sqrt{3^2 + 4^2}} = 10 \times \frac{3\hat{i} + 4\hat{j}}{5} = 2(3\hat{i} + 4\hat{j}) = 6\hat{i} + 8\hat{j}$।'),
    ('মূলবিন্দুগামী এবং $\vec{b} = 2\hat{i} - 3\hat{j} + \hat{k}$ ভেক্টরের সমান্তরাল সরলরেখার ভেক্টর সমীকরণ কোনটি?', 'mcq', '["$\\vec{r} = (2\\hat{i} - 3\\hat{j} + \\hat{k}) + t\\hat{i}$","$\\vec{r} = t(2\\hat{i} - 3\\hat{j} + \\hat{k})$","$\\vec{r} \\cdot (2\\hat{i} - 3\\hat{j} + \\hat{k}) = 0$","$\\vec{r} = 2\\hat{i} - 3\\hat{j} + \\hat{k}$"]'::jsonb, '$\vec{r} = t(2\hat{i} - 3\hat{j} + \hat{k})$', 1.00, 'মূলবিন্দুগামী ($\vec{a} = \vec{0}$) এবং $\vec{b}$ ভেক্টরের সমান্তরাল সরলরেখার ভেক্টর সমীকরণ হলো $\vec{r} = \vec{0} + t\vec{b} = t(2\hat{i} - 3\hat{j} + \hat{k})$।'),
    ('$(1, -2, 3)$ বিন্দুগামী এবং $3\hat{i} + 2\hat{j} - 4\hat{k}$ ভেক্টরের সমান্তরাল সরলরেখার ভেক্টর সমীকরণ কোনটি?', 'mcq', '["$\\vec{r} = (3\\hat{i} + 2\\hat{j} - 4\\hat{k}) + t(\\hat{i} - 2\\hat{j} + 3\\hat{k})$","$\\vec{r} = (\\hat{i} - 2\\hat{j} + 3\\hat{k}) + t(3\\hat{i} + 2\\hat{j} - 4\\hat{k})$","$\\vec{r} = t(4\\hat{i} - \\hat{k})$","$\\vec{r} = (\\hat{i} - 2\\hat{j} + 3\\hat{k}) - (3\\hat{i} + 2\\hat{j} - 4\\hat{k})$"]'::jsonb, '$\vec{r} = (\hat{i} - 2\hat{j} + 3\hat{k}) + t(3\hat{i} + 2\hat{j} - 4\hat{k})$', 1.00, '$\vec{a}$ বিন্দুগামী এবং $\vec{b}$ ভেক্টরের সমান্তরাল রেখার সমীকরণ $\vec{r} = \vec{a} + t\vec{b} = (\hat{i} - 2\hat{j} + 3\hat{k}) + t(3\hat{i} + 2\hat{j} - 4\hat{k})$।'),
    ('$\vec{a}$ ও $\vec{b}$ অবস্থান ভেক্টরবিশিষ্ট দুটি নির্দিষ্ট বিন্দুগামী সরলরেখার ভেক্টর সমীকরণ নিচের কোনটি?', 'mcq', '["$\\vec{r} = \\vec{a} + t\\vec{b}$","$\\vec{r} = \\vec{a} + t(\\vec{b} - \\vec{a})$","$\\vec{r} = t(\\vec{a} + \\vec{b})$","$\\vec{r} = \\vec{b} + t(\\vec{a} + \\vec{b})$"]'::jsonb, '$\vec{r} = \vec{a} + t(\vec{b} - \vec{a})$', 1.00, '$\vec{a}$ ও $\vec{b}$ বিন্দুগামী সরলরেখার আদর্শ ভেক্টর সমীকরণ হলো $\vec{r} = (1-t)\vec{a} + t\vec{b} = \vec{a} + t(\vec{b} - \vec{a})$।'),
    ('কার্তেসীয় সমীকরণ $\frac{x-1}{2} = \frac{y+2}{3} = \frac{z-4}{-1}$ দ্বারা প্রকাশিত সরলরেখাটি নিচের কোন ভেক্টরের সমান্তরাল?', 'mcq', '["$\\hat{i} - 2\\hat{j} + 4\\hat{k}$","$2\\hat{i} + 3\\hat{j} - \\hat{k}$","$-2\\hat{i} - 3\\hat{j} - \\hat{k}$","$-\\hat{i} + 2\\hat{j} - 4\\hat{k}$"]'::jsonb, '$2\hat{i} + 3\hat{j} - \hat{k}$', 1.00, '$\frac{x-x_1}{a} = \frac{y-y_1}{b} = \frac{z-z_1}{c}$ সরলরেখাটি $(a\hat{i} + b\hat{j} + c\hat{k})$ ভেক্টরের সমান্তরাল। সুতরাং নির্ণেয় ভেক্টর $2\hat{i} + 3\hat{j} - \hat{k}$।'),
    ('$a\hat{i} + 0.8\hat{j}$ ভেক্টরটি একটি একক ভেক্টর হলে $a$ এর মান কত?', 'mcq', '["$\\pm 0.2$","$\\pm 0.6$","$\\pm 0.36$","$0.4$"]'::jsonb, '$\pm 0.6$', 1.00, 'একক ভেক্টরের মান $1$। সুতরাং $\sqrt{a^2 + (0.8)^2} = 1 \Rightarrow a^2 + 0.64 = 1 \Rightarrow a^2 = 0.36 \Rightarrow a = \pm 0.6$।'),
    ('কোনো সামান্তরিকের সন্নিহিত দুটি বাহু $\vec{a}$ এবং $\vec{b}$ ভেক্টর দ্বারা নির্দেশিত হলে, সামান্তরিকটির কর্ণদ্বয় কোনটি?', 'mcq', '["$\\vec{a} + \\vec{b}$ এবং $\\vec{a} - \\vec{b}$","$2\\vec{a}$ এবং $2\\vec{b}$","$\\frac{\\vec{a}+\\vec{b}}{2}$ এবং $\\frac{\\vec{a}-\\vec{b}}{2}$","$\\vec{a} \\cdot \\vec{b}$ এবং $\\vec{a} \\times \\vec{b}$"]'::jsonb, '$\vec{a} + \vec{b}$ এবং $\vec{a} - \vec{b}$', 1.00, 'সামান্তরিকের সন্নিহিত বাহুদ্বয় $\vec{a}$ ও $\vec{b}$ হলে ভেক্টর যোগ ও বিয়োগের বিধি অনুসারে কর্ণদ্বয় যথাক্রমে $\vec{a} + \vec{b}$ এবং $\vec{a} - \vec{b}$ (বা $\vec{b} - \vec{a}$) হয়।'),
    ('$ABCD$ সামান্তরিকের $\vec{AB} = 2\hat{i} + \hat{j} - \hat{k}$ এবং $\vec{BC} = \hat{i} + 3\hat{j} + 2\hat{k}$ হলে কর্ণ $\vec{AC}$ সমান কোনটি?', 'mcq', '["$\\hat{i} - 2\\hat{j} - 3\\hat{k}$","$3\\hat{i} + 4\\hat{j} + \\hat{k}$","$3\\hat{i} - 4\\hat{j} + \\hat{k}$","$2\\hat{i} + 3\\hat{j} - 2\\hat{k}$"]'::jsonb, '$3\hat{i} + 4\hat{j} + \hat{k}$', 1.00, 'ত্রিভুজ বিধি অনুসারে কর্ণ $\vec{AC} = \vec{AB} + \vec{BC} = (2+1)\hat{i} + (1+3)\hat{j} + (-1+2)\hat{k} = 3\hat{i} + 4\hat{j} + \hat{k}$।'),
    ('তিনটি ভিন্ন বিন্দু $A, B$ এবং $C$ সমরেখ হওয়ার শর্ত নিচের কোনটি? (যেখানে $k$ একটি অশূন্য স্কেলার)', 'mcq', '["$\\vec{AB} = k\\vec{BC}$","$\\vec{AB} + \\vec{BC} = \\vec{0}$","$|\\vec{AB}| = |\\vec{BC}|$","$\\vec{AB} - \\vec{BC} = \\vec{AC}$"]'::jsonb, '$\vec{AB} = k\vec{BC}$', 1.00, '$A, B, C$ বিন্দু তিনটি সমরেখ হবে যদি ও কেবল যদি $\vec{AB}$ এবং $\vec{BC}$ ভেক্টর দুটি সমান্তরাল হয়, অর্থাৎ $\vec{AB} = k\vec{BC}$ হয়।'),
    ('$(x - 2)\hat{i} + 3\hat{j} = 4\hat{i} + (y + 1)\hat{j}$ হলে $(x, y)$ এর মান কত?', 'mcq', '["$(2, 4)$","$(6, 2)$","$(6, 4)$","$(2, 2)$"]'::jsonb, '$(6, 2)$', 1.00, 'দুটি সমান ভেক্টরের অনুরূপ উপাংশগুলো পরস্পর সমান হয়। সুতরাং $x - 2 = 4 \Rightarrow x = 6$ এবং $y + 1 = 3 \Rightarrow y = 2$।'),
    ('$\vec{p} = 2\hat{i} - \hat{j} + 3\hat{k}$ এবং $\vec{q} = \hat{i} + 2\hat{j} - \hat{k}$ হলে $|2\vec{p} + \vec{q}|$ এর মান কত?', 'mcq', '["$5$","$5\\sqrt{2}$","$10$","$\\sqrt{35}$"]'::jsonb, '$5\sqrt{2}$', 1.00, '$2\vec{p} + \vec{q} = (4+1)\hat{i} + (-2+2)\hat{j} + (6-1)\hat{k} = 5\hat{i} + 5\hat{k}$। সুতরাং $|2\vec{p} + \vec{q}| = \sqrt{5^2 + 0^2 + 5^2} = \sqrt{50} = 5\sqrt{2}$।'),
    ('ত্রিমাত্রিক স্থানাঙ্ক ব্যবস্থায় $P$ বিন্দুর অবস্থান ভেক্টর $\vec{r} = 3\hat{i} + 4\hat{j} + 5\hat{k}$ হলে $Z$-অক্ষ হতে $P$ বিন্দুর লম্ব দূরত্ব কত?', 'mcq', '["$5$ একক","$3$ একক","$4$ একক","$\\sqrt{50}$ একক"]'::jsonb, '$5$ একক', 1.00, '$Z$-অক্ষ হতে $(x, y, z)$ বিন্দুর লম্ব দূরত্ব $= \sqrt{x^2 + y^2} = \sqrt{3^2 + 4^2} = \sqrt{9 + 16} = 5$ একক।'),
    ('$ABCD$ সামান্তরিকের $A, B$ ও $C$ শীর্ষ তিনটির অবস্থান ভেক্টর যথাক্রমে $\vec{a}, \vec{b}$ ও $\vec{c}$ হলে চতুর্থ শীর্ষ $D$-এর অবস্থান ভেক্টর কোনটি?', 'mcq', '["$\\vec{a} + \\vec{b} - \\vec{c}$","$\\vec{a} - \\vec{b} + \\vec{c}$","$\\vec{b} + \\vec{c} - \\vec{a}$","$\\vec{a} + \\vec{b} + \\vec{c}$"]'::jsonb, '$\vec{a} - \vec{b} + \vec{c}$', 1.00, 'সামান্তরিকের বিপরীত বাহু সমান ও সমান্তরাল হওয়ায় $\vec{AB} = \vec{DC} \Rightarrow \vec{b} - \vec{a} = \vec{c} - \vec{d} \Rightarrow \vec{d} = \vec{a} - \vec{b} + \vec{c}$।'),
    ('কোনো ত্রিভুজের শীর্ষবিন্দুগুলোর অবস্থান ভেক্টর যথাক্রমে $\hat{i} + 2\hat{j} + 3\hat{k}$, $2\hat{i} + 3\hat{j} + \hat{k}$ এবং $3\hat{i} + \hat{j} + 2\hat{k}$ হলে ত্রিভুজটি কীরূপ?', 'mcq', '["সমকোণী","সমদ্বিবাহু","সমবাহু","বিষমবাহু"]'::jsonb, 'সমবাহু', 1.00, 'এখানে প্রতিটি বাহুর দৈর্ঘ্য $|\vec{AB}| = |\hat{i}+\hat{j}-2\hat{k}| = \sqrt{6}$, $|\vec{BC}| = |\hat{i}-2\hat{j}+\hat{k}| = \sqrt{6}$ এবং $|\vec{CA}| = |-2\hat{i}+\hat{j}+\hat{k}| = \sqrt{6}$ সমান হওয়ায় ত্রিভুজটি সমবাহু।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: ভেক্টর পূর্ণাঙ্গ সেট ০১
-- Subject: পদার্থবিজ্ঞান ১ম পত্র | Chapter: ভেক্টর | Questions: 50
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'ভেক্টর পূর্ণাঙ্গ সেট ০১', 'পদার্থবিজ্ঞান ১ম পত্র', 'ভেক্টর', 50.00,
        'পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('একটি বস্তুর আদি অবস্থান $(2, 3, 4)$ এবং শেষ অবস্থান $(5, 7, 4)$ হলে বস্তুটির সরণ ভেক্টরের মান কত?', 'mcq', '["$3$ একক","$4$ একক","$5$ একক","$7$ একক"]'::jsonb, '$5$ একক', 1.00, 'সরণ $\Delta\vec{r} = (5-2)\hat{i} + (7-3)\hat{j} + (4-4)\hat{k} = 3\hat{i} + 4\hat{j}$। মান $|\Delta\vec{r}| = \sqrt{3^2 + 4^2} = 5$ একক।'),
    ('$XY$ সমতলে অবস্থিত একটি ভেক্টরের $X$-উপাংশের মান $4$ এবং $Y$-উপাংশের মান $3$ হলে ভেক্টরটির মান কত?', 'mcq', '["$1$","$5$","$7$","$12$"]'::jsonb, '$5$', 1.00, 'সমতলে ভেক্টরটির মান $R = \sqrt{R_x^2 + R_y^2} = \sqrt{4^2 + 3^2} = \sqrt{25} = 5$।'),
    ('নিচের কোনটি ভেক্টর রাশি?', 'mcq', '["তড়িৎ প্রবাহ","কাজ","তড়িৎ তীব্রতা","তাপমাত্রা"]'::jsonb, 'তড়িৎ তীব্রতা', 1.00, 'তড়িৎ তীব্রতার মান ও দিক উভয়ই আছে এবং এটি ভেক্টর যোগের সূত্র মেনে চলে, তাই এটি ভেক্টর রাশি। বাকিগুলো স্কেলার রাশি।'),
    ('নিচের কোনটি স্কেলার রাশি?', 'mcq', '["বল","ত্বরণ","তড়িৎ বিভব","সরণ"]'::jsonb, 'তড়িৎ বিভব', 1.00, 'তড়িৎ বিভব নির্ণয়ে কেবল মানের প্রয়োজন হয়, দিকের প্রয়োজন হয় না। তাই এটি স্কেলার রাশি।'),
    ('দুটি সমমানের ভেক্টরের লব্ধি এদের যেকোনো একটির মানের সমান হলে ভেক্টরদ্বয়ের মধ্যবর্তী কোণ কত?', 'mcq', '["$0^\\circ$","$60^\\circ$","$90^\\circ$","$120^\\circ$"]'::jsonb, '$120^\circ$', 1.00, 'শর্টকাট সূত্র: দুটি সমমানের ভেক্টরের ($P=Q$) লব্ধি তাদের একটির সমান ($R=P$) হলে মধ্যবর্তী কোণ $\alpha = 120^\circ$ হয়।'),
    ('একটি ভেক্টরের আদি বিন্দু ও শেষ বিন্দু একই হলে তাকে কী বলে?', 'mcq', '["একক ভেক্টর","নাল ভেক্টর","অবস্থান ভেক্টর","সমান ভেক্টর"]'::jsonb, 'নাল ভেক্টর', 1.00, 'যে ভেক্টরের মান শূন্য এবং আদি বিন্দু ও শেষ বিন্দু একই স্থানে থাকে, তাকে শূন্য বা নাল ভেক্টর বলে।'),
    ('$\vec{A} = 2\hat{i} + 3\hat{j} - 6\hat{k}$ ভেক্টরটির মান কত?', 'mcq', '["$5$","$7$","$11$","$\\sqrt{13}$"]'::jsonb, '$7$', 1.00, 'ভেক্টরটির মান, $|\vec{A}| = \sqrt{2^2 + 3^2 + (-6)^2} = \sqrt{4 + 9 + 36} = \sqrt{49} = 7$ একক।'),
    ('দুটি ভেক্টরের সর্বোচ্চ ও সর্বনিম্ন লব্ধি যথাক্রমে $7\text{ N}$ ও $1\text{ N}$ হলে ভেক্টরদ্বয়ের মান কত?', 'mcq', '["$5\\text{ N}, 2\\text{ N}$","$4\\text{ N}, 3\\text{ N}$","$6\\text{ N}, 1\\text{ N}$","$3.5\\text{ N}, 3.5\\text{ N}$"]'::jsonb, '$4\text{ N}, 3\text{ N}$', 1.00, '$P + Q = 7$ এবং $P - Q = 1$। সমীকরণ দুটি সমাধান করলে পাওয়া যায় $P = 4\text{ N}$ এবং $Q = 3\text{ N}$।'),
    ('$\vec{A} = 3\hat{i} - 4\hat{j}$ ভেক্টরের দিকে একক ভেক্টর কোনটি?', 'mcq', '["$\\frac{3\\hat{i} - 4\\hat{j}}{7}$","$\\frac{3\\hat{i} - 4\\hat{j}}{5}$","$\\frac{3\\hat{i} + 4\\hat{j}}{5}$","$\\frac{3\\hat{i} - 4\\hat{j}}{25}$"]'::jsonb, '$\frac{3\hat{i} - 4\hat{j}}{5}$', 1.00, 'একক ভেক্টর $\hat{a} = \frac{\vec{A}}{|\vec{A}|} = \frac{3\hat{i} - 4\hat{j}}{\sqrt{3^2 + (-4)^2}} = \frac{3\hat{i} - 4\hat{j}}{5}$।'),
    ('দুটি ভেক্টরের মধ্যবর্তী কোণ কত হলে তাদের লব্ধি সর্বোচ্চ হবে?', 'mcq', '["$0^\\circ$","$45^\\circ$","$90^\\circ$","$180^\\circ$"]'::jsonb, '$0^\circ$', 1.00, 'দুটি ভেক্টর একই দিকে বা $0^\circ$ কোণে ক্রিয়া করলে তাদের লব্ধি সর্বোচ্চ হয় ($R_{\max} = P + Q$)।'),
    ('দুটি ভেক্টরের মধ্যবর্তী কোণ কত হলে তাদের লব্ধি সর্বনিম্ন হবে?', 'mcq', '["$0^\\circ$","$90^\\circ$","$120^\\circ$","$180^\\circ$"]'::jsonb, '$180^\circ$', 1.00, 'দুটি ভেক্টর পরস্পর বিপরীত দিকে বা $180^\circ$ কোণে ক্রিয়া করলে লব্ধি সর্বনিম্ন হয় ($R_{\min} = |P - Q|$)।'),
    ('$|\vec{A} + \vec{B}| = |\vec{A} - \vec{B}|$ হলে $\vec{A}$ ও $\vec{B}$ এর মধ্যবর্তী কোণ কত?', 'mcq', '["$0^\\circ$","$45^\\circ$","$90^\\circ$","$180^\\circ$"]'::jsonb, '$90^\circ$', 1.00, 'বর্গ করে পাই, $A^2 + B^2 + 2AB\cos\theta = A^2 + B^2 - 2AB\cos\theta \implies 4AB\cos\theta = 0 \implies \cos\theta = 0 \implies \theta = 90^\circ$।'),
    ('$\vec{A} = 5\hat{i}$ হলে এর বিপ্রতীপ ভেক্টর নিচের কোনটি?', 'mcq', '["$-5\\hat{i}$","$\\frac{1}{5}\\hat{i}$","$5\\hat{j}$","$-\\frac{1}{5}\\hat{i}$"]'::jsonb, '$\frac{1}{5}\hat{i}$', 1.00, 'দুটি সমান্তরাল ভেক্টরের একটির মান অপরটির বিপরীত সংখ্যা হলে তাদের বিপ্রতীপ ভেক্টর বলে। তাই $5\hat{i}$ এর বিপ্রতীপ ভেক্টর $\frac{1}{5}\hat{i}$।'),
    ('তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ এর মান যথাক্রমে $3, 4, 5$ এবং $\vec{A} + \vec{B} = \vec{C}$ হলে $\vec{A}$ ও $\vec{B}$ এর মধ্যবর্তী কোণ কত?', 'mcq', '["$30^\\circ$","$60^\\circ$","$90^\\circ$","$120^\\circ$"]'::jsonb, '$90^\circ$', 1.00, 'যেহেতু $3^2 + 4^2 = 5^2$ বা $A^2 + B^2 = C^2$, তাই পিথাগোরাসের উপপাদ্য অনুসারে $\vec{A}$ ও $\vec{B}$ এর মধ্যবর্তী কোণ $90^\circ$।'),
    ('তিনটি বলের মান $12\text{ N}, 5\text{ N}$ এবং $13\text{ N}$। এদের একটি অপর দুটির লব্ধি হলে ক্ষুদ্রতর বল দুটির মধ্যবর্তী কোণ কত?', 'mcq', '["$0^\\circ$","$45^\\circ$","$60^\\circ$","$90^\\circ$"]'::jsonb, '$90^\circ$', 1.00, 'এখানে $12^2 + 5^2 = 144 + 25 = 169 = 13^2$। সুতরাং ক্ষুদ্রতর বল দুটির ($12\text{ N}$ ও $5\text{ N}$) মধ্যবর্তী কোণ $90^\circ$।'),
    ('লন রোলার ঠেলার চেয়ে টানা সহজ হওয়ার কারণ কী?', 'mcq', '["ঘর্ষণ বল বেড়ে যায়","রোলারের আপাত ওজন কমে যায়","রোলারের আপাত ওজন বেড়ে যায়","অভিকর্ষজ ত্বরণ কমে যায়"]'::jsonb, 'রোলারের আপাত ওজন কমে যায়', 1.00, 'লন রোলার টানার সময় প্রযুক্ত বলের উল্লম্ব উপাংশ ($F\sin\theta$) উপরের দিকে ক্রিয়া করায় রোলারের আপাত ওজন ($W - F\sin\theta$) কমে যায়।'),
    ('লন রোলার ঠেলার সময় অনুভূমিকের সাথে $\theta$ কোণে $F$ বল প্রয়োগ করলে রোলারের আপাত ওজন কত বৃদ্ধি পায়?', 'mcq', '["$F\\cos\\theta$","$F\\sin\\theta$","$F\\tan\\theta$","$mg + F\\sin\\theta$"]'::jsonb, '$F\sin\theta$', 1.00, 'ঠেলার সময় বলের উল্লম্ব উপাংশ $F\sin\theta$ নিচের দিকে ওজনের সাথে যোগ হয়, ফলে আপাত ওজন $F\sin\theta$ পরিমাণ বৃদ্ধি পায়।'),
    ('স্রোতের বেগ $u$ এবং নৌকার বেগ $v$। নৌকাটি স্রোতের অনুকূলে চললে এর লব্ধি বেগ কত হবে?', 'mcq', '["$v - u$","$v + u$","$\\sqrt{v^2 + u^2}$","$\\sqrt{v^2 - u^2}$"]'::jsonb, '$v + u$', 1.00, 'স্রোতের অনুকূলে নৌকা ও স্রোত একই দিকে ($0^\circ$ কোণে) ক্রিয়া করে, তাই লব্ধি বেগ হয় $v + u$।'),
    ('ন্যূনতম সময়ে নদী পার হতে হলে মাঝিকে স্রোতের সাথে কত কোণে নৌকা চালাতে হবে?', 'mcq', '["$0^\\circ$","$45^\\circ$","$90^\\circ$","$120^\\circ$"]'::jsonb, '$90^\circ$', 1.00, 'ন্যূনতম সময়ে নদী পার হওয়ার শর্ত হলো স্রোতের সাথে লম্বভাবে অর্থাৎ $90^\circ$ কোণে নৌকা চালানো ($t_{\min} = \frac{d}{v\sin 90^\circ} = \frac{d}{v}$)।'),
    ('সোজাসুজি বা ন্যূনতম দূরত্বে নদী পার হতে হলে নৌকার বেগ ($v$) ও স্রোতের বেগের ($u$) মধ্যবর্তী কোণ কত হতে হবে?', 'mcq', '["$\\cos^{-1}\\left(-\\frac{u}{v}\\right)$","$\\cos^{-1}\\left(\\frac{u}{v}\\right)$","$\\sin^{-1}\\left(-\\frac{u}{v}\\right)$","$\\tan^{-1}\\left(\\frac{v}{u}\\right)$"]'::jsonb, '$\cos^{-1}\left(-\frac{u}{v}\right)$', 1.00, 'সোজাসুজি নদী পার হতে লব্ধি বেগ স্রোতের সাথে $90^\circ$ কোণ করে। তাই $u + v\cos\alpha = 0 \implies \alpha = \cos^{-1}\left(-\frac{u}{v}\right)$।'),
    ('স্রোতের বেগের দ্বিগুণ বেগে নৌকা চালিয়ে ঠিক বিপরীত বিন্দুতে পৌঁছাতে হলে স্রোতের সাথে কত কোণে নৌকা চালাতে হবে?', 'mcq', '["$60^\\circ$","$90^\\circ$","$120^\\circ$","$150^\\circ$"]'::jsonb, '$120^\circ$', 1.00, 'শর্তমতে, $v = 2u$। সোজাসুজি পার হতে কোণ $\alpha = \cos^{-1}\left(-\frac{u}{v}\right) = \cos^{-1}\left(-\frac{u}{2u}\right) = \cos^{-1}(-0.5) = 120^\circ$।'),
    ('$2\text{ km}$ প্রস্থের একটি নদী পার হতে স্রোত না থাকলে $4\text{ km/h}$ বেগে নৌকা চালিয়ে কত সময় লাগবে?', 'mcq', '["$15\\text{ min}$","$30\\text{ min}$","$45\\text{ min}$","$60\\text{ min}$"]'::jsonb, '$30\text{ min}$', 1.00, 'সময় $t = \frac{d}{v} = \frac{2\text{ km}}{4\text{ km/h}} = 0.5\text{ hour} = 30\text{ min}$।'),
    ('দুটি বলের লব্ধি $40\text{ N}$ যা ক্ষুদ্রতর বল $30\text{ N}$ এর ওপর লম্ব। বৃহত্তম বলটির মান কত?', 'mcq', '["$45\\text{ N}$","$50\\text{ N}$","$60\\text{ N}$","$70\\text{ N}$"]'::jsonb, '$50\text{ N}$', 1.00, 'লব্ধি ক্ষুদ্রতর বলের ওপর লম্ব হলে সমকোণী ত্রিভুজের সূত্রানুসারে বৃহত্তম বল, $Q = \sqrt{R^2 + P^2} = \sqrt{40^2 + 30^2} = 50\text{ N}$।'),
    ('নিচের কোন ভেক্টরের কোনো নির্দিষ্ট দিক নেই?', 'mcq', '["একক ভেক্টর","অবস্থান ভেক্টর","নাল ভেক্টর","বিপ্রতীপ ভেক্টর"]'::jsonb, 'নাল ভেক্টর', 1.00, 'নাল বা শূন্য ভেক্টরের মান শূন্য হওয়ায় এর কোনো নির্দিষ্ট দিক নির্ণয় করা যায় না।'),
    ('প্রসঙ্গ কাঠামোর মূলবিন্দুর সাপেক্ষে কোনো বিন্দুর অবস্থান যে ভেক্টরের সাহায্যে নির্দেশ করা হয় তাকে কী বলে?', 'mcq', '["সরণ ভেক্টর","অবস্থান ভেক্টর","একক ভেক্টর","সমান ভেক্টর"]'::jsonb, 'অবস্থান ভেক্টর', 1.00, 'মূলবিন্দুর সাপেক্ষে কোনো বিন্দুর অবস্থান নির্দেশক ভেক্টরকে অবস্থান ভেক্টর বা ব্যাসার্ধ ভেক্টর ($\vec{r}$) বলে।'),
    ('কোনো অশূন্য ভেক্টরকে তার মান দিয়ে ভাগ করলে কী পাওয়া যায়?', 'mcq', '["নাল ভেক্টর","একক ভেক্টর","অবস্থান ভেক্টর","স্কেলার রাশি"]'::jsonb, 'একক ভেক্টর', 1.00, 'কোনো ভেক্টরকে তার মান দ্বারা ভাগ করলে ওই ভেক্টরের দিকে একটি একক ভেক্টর পাওয়া যায় ($\hat{A} = \frac{\vec{A}}{|\vec{A}|}$)।'),
    ('$\frac{1}{2}\hat{i} + \frac{1}{3}\hat{j} + a\hat{k}$ একটি একক ভেক্টর হলে $a$ এর মান কত?', 'mcq', '["$\\pm\\frac{\\sqrt{23}}{6}$","$\\pm\\frac{\\sqrt{13}}{6}$","$\\pm\\frac{5}{6}$","$\\pm\\frac{1}{6}$"]'::jsonb, '$\pm\frac{\sqrt{23}}{6}$', 1.00, 'একক ভেক্টরের মান $1$। তাই $\left(\frac{1}{2}\right)^2 + \left(\frac{1}{3}\right)^2 + a^2 = 1 \implies a^2 = 1 - \frac{13}{36} = \frac{23}{36} \implies a = \pm\frac{\sqrt{23}}{6}$।'),
    ('দুটি সমমানের বল পরস্পর লম্বভাবে ক্রিয়া করলে তাদের লব্ধি একটি বলের মানের কত গুণ হবে?', 'mcq', '["$2$ গুণ","$\\sqrt{2}$ গুণ","$\\sqrt{3}$ গুণ","$\\frac{1}{\\sqrt{2}}$ গুণ"]'::jsonb, '$\sqrt{2}$ গুণ', 1.00, 'লব্ধি $R = \sqrt{P^2 + P^2 + 2P^2\cos 90^\circ} = \sqrt{2P^2} = \sqrt{2}P$। অর্থাৎ একটি বলের $\sqrt{2}$ গুণ।'),
    ('একটি কণার ওপর একই সময়ে ক্রিয়াশীল দুটি বেগ $10\text{ m/s}$ এবং $20\text{ m/s}$ হলে এদের লব্ধি নিচের কোনটি হতে পারে না?', 'mcq', '["$10\\text{ m/s}$","$15\\text{ m/s}$","$25\\text{ m/s}$","$5\\text{ m/s}$"]'::jsonb, '$5\text{ m/s}$', 1.00, 'লব্ধির সর্বনিম্ন মান $20 - 10 = 10\text{ m/s}$ এবং সর্বোচ্চ মান $20 + 10 = 30\text{ m/s}$। তাই লব্ধি কখনোই $5\text{ m/s}$ হতে পারে না।'),
    ('নিচের কোন তিনটি বল একটি বিন্দুতে ক্রিয়া করে সাম্যাবস্থা সৃষ্টি করতে পারবে না?', 'mcq', '["$3\\text{ N}, 4\\text{ N}, 5\\text{ N}$","$5\\text{ N}, 5\\text{ N}, 5\\text{ N}$","$3\\text{ N}, 5\\text{ N}, 9\\text{ N}$","$4\\text{ N}, 6\\text{ N}, 8\\text{ N}$"]'::jsonb, '$3\text{ N}, 5\text{ N}, 9\text{ N}$', 1.00, 'সাম্যাবস্থার শর্ত হলো যেকোনো দুটি বলের যোগফল তৃতীয়টি অপেক্ষা বৃহত্তর বা সমান হতে হবে। এখানে $3 + 5 = 8 < 9$, তাই এটি সাম্যাবস্থা তৈরি করবে না।'),
    ('কোনো ভেক্টর $R$-কে দুটি লম্ব উপাংশে বিভাজিত করলে এর সাথে $\alpha$ কোণে অবস্থিত উপাংশের মান কত?', 'mcq', '["$R\\sin\\alpha$","$R\\cos\\alpha$","$R\\tan\\alpha$","$R\\cot\\alpha$"]'::jsonb, '$R\cos\alpha$', 1.00, 'ভেক্টর বিভাজনের নিয়ম অনুযায়ী, যার সাথে কোণ ($\alpha$) উৎপন্ন হয় সেদিকের উপাংশ হয় $R\cos\alpha$ এবং লম্ব দিকের উপাংশ হয় $R\sin\alpha$।'),
    ('$50\text{ N}$ মানের একটি বল অনুভূমিকের সাথে $30^\circ$ কোণে ক্রিয়া করলে এর উল্লম্ব উপাংশের মান কত?', 'mcq', '["$25\\text{ N}$","$25\\sqrt{3}\\text{ N}$","$50\\text{ N}$","$100\\text{ N}$"]'::jsonb, '$25\text{ N}$', 1.00, 'উল্লম্ব উপাংশ $F_y = F\sin\theta = 50 \times \sin 30^\circ = 50 \times 0.5 = 25\text{ N}$।'),
    ('বাতাস ছাড়া বৃষ্টি উল্লম্বভাবে $6\text{ m/s}$ বেগে পড়ছে। একজন লোক $8\text{ m/s}$ বেগে হাঁটলে তার সাপেক্ষে বৃষ্টির আপেক্ষিক বেগ কত হবে?', 'mcq', '["$2\\text{ m/s}$","$10\\text{ m/s}$","$14\\text{ m/s}$","$48\\text{ m/s}$"]'::jsonb, '$10\text{ m/s}$', 1.00, 'বৃষ্টির বেগ ও লোকের বেগ পরস্পর লম্ব হওয়ায় আপেক্ষিক বেগ $v_{rm} = \sqrt{v_r^2 + v_m^2} = \sqrt{6^2 + 8^2} = \sqrt{100} = 10\text{ m/s}$।'),
    ('বৃষ্টি উল্লম্বভাবে $v$ বেগে পড়ছে এবং একজন ব্যক্তি সমান বেগে ($v$) অনুভূমিকভাবে দৌড়াচ্ছেন। বৃষ্টি থেকে বাঁচতে তাকে উল্লম্বের সাথে কত কোণে ছাতা ধরতে হবে?', 'mcq', '["$0^\\circ$","$30^\\circ$","$45^\\circ$","$60^\\circ$"]'::jsonb, '$45^\circ$', 1.00, 'ছাতা ধরার কোণ, $\tan\theta = \frac{v_m}{v_r} = \frac{v}{v} = 1 \implies \theta = \tan^{-1}(1) = 45^\circ$।'),
    ('গুণ টানার সময় নৌকাকে সামনের দিকে এগিয়ে নিয়ে যায় প্রযুক্ত বলের কোন উপাংশ?', 'mcq', '["উল্লম্ব উপাংশ ($F\\sin\\theta$)","অনুভূমিক উপাংশ ($F\\cos\\theta$)","লব্ধি বল ($F$)","ওজন ($mg$)"]'::jsonb, 'অনুভূমিক উপাংশ ($F\cos\theta$)', 1.00, 'নৌকার গুণ টানার সময় দড়িতে প্রযুক্ত টান $F$-এর অনুভূমিক উপাংশ $F\cos\theta$ নৌকাকে সামনের দিকে এগিয়ে নিয়ে যায়।'),
    ('আকাশে পাখি উড়ার সময় ভেক্টরের কোন সূত্রটি ব্যবহৃত হয়?', 'mcq', '["ত্রিভুজ সূত্র","বহুভুজ সূত্র","সামান্তরিক সূত্র","উপাংশ সূত্র"]'::jsonb, 'সামান্তরিক সূত্র', 1.00, 'পাখি দুই ডানার সাহায্যে বাতাসে ধাক্কা দেয় এবং প্রতিক্রিয়া বলদ্বয়ের লব্ধি সামান্তরিক সূত্রানুসারে পাখিকে সামনের দিকে এগিয়ে নেয়।'),
    ('দুটি সমমানের ভেক্টরের লব্ধি এদের যেকোনো একটির $\sqrt{3}$ গুণ হলে ভেক্টরদ্বয়ের মধ্যবর্তী কোণ কত?', 'mcq', '["$30^\\circ$","$45^\\circ$","$60^\\circ$","$90^\\circ$"]'::jsonb, '$60^\circ$', 1.00, 'সূত্র: $R = 2P\cos(\frac{\alpha}{2}) \implies \sqrt{3}P = 2P\cos(\frac{\alpha}{2}) \implies \cos(\frac{\alpha}{2}) = \frac{\sqrt{3}}{2} = \cos 30^\circ \implies \alpha = 60^\circ$।'),
    ('দুটি সমমানের ভেক্টরের মধ্যবর্তী কোণ কত হলে তাদের লব্ধি একটি ভেক্টরের মানের $\sqrt{2}$ গুণ হবে?', 'mcq', '["$45^\\circ$","$60^\\circ$","$90^\\circ$","$120^\\circ$"]'::jsonb, '$90^\circ$', 1.00, '$R^2 = P^2 + P^2 + 2P^2\cos\alpha \implies (\sqrt{2}P)^2 = 2P^2(1 + \cos\alpha) \implies \cos\alpha = 0 \implies \alpha = 90^\circ$।'),
    ('$\vec{P} + \vec{Q} = \vec{R}$ এবং $P + Q = R$ হলে $\vec{P}$ ও $\vec{Q}$ এর মধ্যবর্তী কোণ কত?', 'mcq', '["$0^\\circ$","$60^\\circ$","$90^\\circ$","$180^\\circ$"]'::jsonb, '$0^\circ$', 1.00, 'লব্ধির মান ভেক্টরদ্বয়ের মানের যোগফলের সমান ($R = P + Q$) কেবল তখনই হয় যখন তারা একই দিকে অর্থাৎ $0^\circ$ কোণে ক্রিয়া করে।'),
    ('$\vec{A} + \vec{B} = \vec{C}$ এবং $A^2 + B^2 = C^2$ হলে $\vec{A}$ ও $\vec{B}$ ভেক্টর দুটি পরস্পর কেমন?', 'mcq', '["সমান্তরাল","বিপরীতমুখী","লম্ব","একরেখীয়"]'::jsonb, 'লম্ব', 1.00, 'সামান্তরিক সূত্র হতে $C^2 = A^2 + B^2 + 2AB\cos\alpha$। যেহেতু $C^2 = A^2 + B^2$, তাই $\cos\alpha = 0 \implies \alpha = 90^\circ$ অর্থাৎ পরস্পর লম্ব।'),
    ('আয়ত একক ভেক্টরের ক্ষেত্রে নিচের কোন সম্পর্কটি সঠিক?', 'mcq', '["$\\hat{i} + \\hat{j} = 1$","$|\\hat{i} + \\hat{j}| = 2$","$|\\hat{i} + \\hat{j}| = \\sqrt{2}$","$|\\hat{i} - \\hat{j}| = 0$"]'::jsonb, '$|\hat{i} + \hat{j}| = \sqrt{2}$', 1.00, '$\hat{i} + \hat{j}$ ভেক্টরটির মান হলো $|\hat{i} + \hat{j}| = \sqrt{1^2 + 1^2} = \sqrt{2}$।'),
    ('একটি ভেক্টর $\vec{A} = \hat{i} + \hat{j}$ হলে এটি $X$-অক্ষের ধনাত্মক দিকের সাথে কত কোণ উৎপন্ন করে?', 'mcq', '["$0^\\circ$","$30^\\circ$","$45^\\circ$","$60^\\circ$"]'::jsonb, '$45^\circ$', 1.00, '$X$-অক্ষের সাথে কোণ $\theta = \cos^{-1}\left(\frac{A_x}{A}\right) = \cos^{-1}\left(\frac{1}{\sqrt{1^2+1^2}}\right) = \cos^{-1}\left(\frac{1}{\sqrt{2}}\right) = 45^\circ$।'),
    ('$\vec{A} = \hat{i} + \hat{j} + \hat{k}$ ভেক্টরটি $X$-অক্ষের সাথে কত কোণ উৎপন্ন করে?', 'mcq', '["$\\cos^{-1}\\left(\\frac{1}{\\sqrt{3}}\\right)$","$\\cos^{-1}\\left(\\frac{1}{\\sqrt{2}}\\right)$","$\\sin^{-1}\\left(\\frac{1}{\\sqrt{3}}\\right)$","$45^\\circ$"]'::jsonb, '$\cos^{-1}\left(\frac{1}{\sqrt{3}}\right)$', 1.00, 'ভেক্টরটির মান $|\vec{A}| = \sqrt{1^2+1^2+1^2} = \sqrt{3}$। সুতরাং $X$-অক্ষের সাথে কোণ $\theta_x = \cos^{-1}\left(\frac{A_x}{|\vec{A}|}\right) = \cos^{-1}\left(\frac{1}{\sqrt{3}}\right)$।'),
    ('ত্রিমাত্রিক স্থানাঙ্ক ব্যবস্থায় কোনো কণার অবস্থান ভেক্টর $\vec{r} = x\hat{i} + y\hat{j} + z\hat{k}$ হলে $|\vec{r}|$ সমান কত?', 'mcq', '["$x + y + z$","$x^2 + y^2 + z^2$","$\\sqrt{x^2 + y^2 + z^2}$","$\\sqrt{x + y + z}$"]'::jsonb, '$\sqrt{x^2 + y^2 + z^2}$', 1.00, 'ত্রিমাত্রিক উপাংশে বিভাজিত ভেক্টরের পরম মান বা মডুলাস হলো $|\vec{r}| = \sqrt{x^2 + y^2 + z^2}$।'),
    ('ভেক্টরের ধর্ম অনুযায়ী নিচের কোন তথ্যটি সঠিক নয়?', 'mcq', '["একক ভেক্টরের মান একক","নাল ভেক্টরের মান শূন্য","অবস্থান ভেক্টরকে ব্যাসার্ধ ভেক্টরও বলা হয়","দুটি ভেক্টরের যোগফল সর্বদা এদের বিয়োগফল অপেক্ষা বড় হয়"]'::jsonb, 'দুটি ভেক্টরের যোগফল সর্বদা এদের বিয়োগফল অপেক্ষা বড় হয়', 1.00, 'ভেক্টরদ্বয়ের মধ্যবর্তী কোণ স্থূলকোণ ($90^\circ < \theta \le 180^\circ$) হলে তাদের বিয়োগফলের মান যোগফল অপেক্ষা বড় হতে পারে।'),
    ('দুটি ভেক্টর পরস্পর বিপরীত দিকে ক্রিয়া করলে তাদের লব্ধি কীরূপ হবে?', 'mcq', '["সর্বোচ্চ হবে","সর্বনিম্ন হবে","সর্বদা শূন্য হবে","ভেক্টরদ্বয়ের গুণফলের সমান হবে"]'::jsonb, 'সর্বনিম্ন হবে', 1.00, 'দুটি ভেক্টর বিপরীত দিকে ($180^\circ$ কোণে) ক্রিয়া করলে তাদের লব্ধির মান সর্বনিম্ন হয় ($R_{\min} = P \sim Q$)।'),
    ('$10\text{ N}$ ও $6\text{ N}$ মানের দুটি বল যেকোনো কোণে ক্রিয়া করলে তাদের লব্ধি নিচের কোনটি হতে পারে?', 'mcq', '["$2\\text{ N}$","$3\\text{ N}$","$12\\text{ N}$","$18\\text{ N}$"]'::jsonb, '$12\text{ N}$', 1.00, 'লব্ধির পাল্লা হবে $(10 - 6) = 4\text{ N}$ থেকে $(10 + 6) = 16\text{ N}$ এর মধ্যে। সুতরাং $12\text{ N}$ উত্তরটি সঠিক।'),
    ('একটি নদীতে স্রোতের বেগ $3\text{ km/h}$ এবং নৌকার বেগ $4\text{ km/h}$। নৌকাটি স্রোতের সাথে লম্বভাবে যাত্রা করলে লব্ধি বেগ কত হবে?', 'mcq', '["$1\\text{ km/h}$","$5\\text{ km/h}$","$7\\text{ km/h}$","$\\sqrt{7}\\text{ km/h}$"]'::jsonb, '$5\text{ km/h}$', 1.00, 'স্রোতের সাথে লম্বভাবে ($\alpha = 90^\circ$) যাত্রা করলে লব্ধি বেগ $R = \sqrt{u^2 + v^2} = \sqrt{3^2 + 4^2} = 5\text{ km/h}$।'),
    ('স্রোতের বেগ $3\text{ km/h}$ এবং নৌকার বেগ $5\text{ km/h}$ হলে, নৌকাটি সোজাসুজি নদী পার হতে চাইলে লব্ধি বেগ কত হবে?', 'mcq', '["$2\\text{ km/h}$","$4\\text{ km/h}$","$8\\text{ km/h}$","$\\sqrt{34}\\text{ km/h}$"]'::jsonb, '$4\text{ km/h}$', 1.00, 'সোজাসুজি পারাপারের ক্ষেত্রে লব্ধি বেগ $R = \sqrt{v^2 - u^2} = \sqrt{5^2 - 3^2} = \sqrt{25 - 9} = \sqrt{16} = 4\text{ km/h}$।'),
    ('একই ক্রমে ক্রিয়াশীল কোনো ত্রিভুজের তিনটি বাহু দ্বারা তিনটি ভেক্টর নির্দেশ করলে তাদের লব্ধি কত হবে?', 'mcq', '["ত্রিভুজের ক্ষেত্রফলের সমান","ত্রিভুজের পরিসীমার সমান","শূন্য","যেকোনো এক বাহুর দ্বিগুণ"]'::jsonb, 'শূন্য', 1.00, 'ভেক্টর যোগের ত্রিভুজ সূত্রানুসারে, ত্রিভুজের তিনটি বাহু একই ক্রমে তিনটি ভেক্টর নির্দেশ করলে তাদের লব্ধি শূন্য হয় ($\vec{A} + \vec{B} + \vec{C} = 0$)।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: ভেক্টর পূর্ণাঙ্গ সেট ০২
-- Subject: পদার্থবিজ্ঞান ১ম পত্র | Chapter: ভেক্টর | Questions: 50
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'ভেক্টর পূর্ণাঙ্গ সেট ০২', 'পদার্থবিজ্ঞান ১ম পত্র', 'ভেক্টর', 50.00,
        'পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('দুটি ভেক্টরের স্কেলার বা ডট গুণফল কী রাশি?', 'mcq', '["ভেক্টর রাশি","স্কেলার রাশি","টেনসর রাশি","একক ভেক্টর"]'::jsonb, 'স্কেলার রাশি', 1.00, 'দুটি ভেক্টরের ডট গুণফলে কেবল মান পাওয়া যায়, কোনো দিক থাকে না। তাই এটি একটি স্কেলার রাশি ($\vec{A}\cdot\vec{B} = AB\cos\theta$)।'),
    ('দুটি অশূন্য ভেক্টরের ডট গুণফল শূন্য ($\vec{A} \cdot \vec{B} = 0$) হলে ভেক্টরদ্বয়ের মধ্যবর্তী কোণ কত?', 'mcq', '["$0^\\circ$","$45^\\circ$","$90^\\circ$","$180^\\circ$"]'::jsonb, '$90^\circ$', 1.00, '$\vec{A} \cdot \vec{B} = AB\cos\theta = 0 \implies \cos\theta = 0 \implies \theta = 90^\circ$। অর্থাৎ ভেক্টর দুটি পরস্পর লম্ব।'),
    ('$\hat{i} \cdot (\hat{j} \times \hat{k})$ এর মান নিচের কোনটি?', 'mcq', '["$0$","$1$","$-1$","$\\hat{i}$"]'::jsonb, '$1$', 1.00, 'যেহেতু $\hat{j} \times \hat{k} = \hat{i}$, তাই $\hat{i} \cdot (\hat{j} \times \hat{k}) = \hat{i} \cdot \hat{i} = 1$।'),
    ('$\hat{i} \times (\hat{i} \times \hat{j})$ এর মান কত?', 'mcq', '["$\\hat{i}$","$\\hat{j}$","$-\\hat{j}$","$\\hat{k}$"]'::jsonb, '$-\hat{j}$', 1.00, 'এখানে $\hat{i} \times \hat{j} = \hat{k}$ এবং অতঃপর $\hat{i} \times \hat{k} = -\hat{j}$।'),
    ('দুটি ভেক্টরের ক্রস গুণফলের মান ও ডট গুণফলের মান সমান হলে তাদের মধ্যবর্তী কোণ কত?', 'mcq', '["$30^\\circ$","$45^\\circ$","$60^\\circ$","$90^\\circ$"]'::jsonb, '$45^\circ$', 1.00, '$|\vec{A} \times \vec{B}| = \vec{A} \cdot \vec{B} \implies AB\sin\theta = AB\cos\theta \implies \tan\theta = 1 \implies \theta = 45^\circ$।'),
    ('$|\vec{A} \times \vec{B}| = \sqrt{3}(\vec{A} \cdot \vec{B})$ হলে $\vec{A}$ ও $\vec{B}$ এর মধ্যবর্তী কোণ কত?', 'mcq', '["$30^\\circ$","$45^\\circ$","$60^\\circ$","$120^\\circ$"]'::jsonb, '$60^\circ$', 1.00, '$AB\sin\theta = \sqrt{3}AB\cos\theta \implies \tan\theta = \sqrt{3} \implies \theta = 60^\circ$।'),
    ('$\vec{A} = 2\hat{i} + 3\hat{j} - 5\hat{k}$ এবং $\vec{B} = m\hat{i} + 2\hat{j} + 10\hat{k}$ ভেক্টর দুটি পরস্পর লম্ব হলে $m$ এর মান কত?', 'mcq', '["$10$","$15$","$22$","$25$"]'::jsonb, '$22$', 1.00, 'লম্ব হওয়ার শর্ত $\vec{A} \cdot \vec{B} = 0 \implies 2m + (3 \times 2) + (-5 \times 10) = 0 \implies 2m + 6 - 50 = 0 \implies 2m = 44 \implies m = 22$।'),
    ('$\vec{A} = 2\hat{i} - 3\hat{j} + \hat{k}$ এবং $\vec{B} = -4\hat{i} + 6\hat{j} - m\hat{k}$ ভেক্টর দুটি পরস্পর সমান্তরাল হলে $m$ এর মান কত?', 'mcq', '["$1$","$2$","$-2$","$4$"]'::jsonb, '$2$', 1.00, 'সমান্তরাল হওয়ার শর্ত: সহগগুলোর অনুপাত সমান। অর্থাৎ $\frac{2}{-4} = \frac{-3}{6} = \frac{1}{-m} \implies -\frac{1}{2} = -\frac{1}{m} \implies m = 2$।'),
    ('দুটি সমান্তরাল ভেক্টরের ভেক্টর বা ক্রস গুণফলের মান কত?', 'mcq', '["$1$","সর্বোচ্চ","$0$","$-1$"]'::jsonb, '$0$', 1.00, 'সমান্তরাল ভেক্টরের মধ্যবর্তী কোণ $\theta = 0^\circ$ বা $180^\circ$। তাই $|\vec{A} \times \vec{B}| = AB\sin 0^\circ = 0$।'),
    ('$\vec{A}$ ভেক্টরের ওপর $\vec{B}$ ভেক্টরের লম্ব অভিক্ষেপ নিচের কোনটি?', 'mcq', '["$\\frac{\\vec{A} \\cdot \\vec{B}}{A}$","$\\frac{\\vec{A} \\cdot \\vec{B}}{B}$","$\\frac{\\vec{A} \\times \\vec{B}}{A}$","$A\\cos\\theta$"]'::jsonb, '$\frac{\vec{A} \cdot \vec{B}}{A}$', 1.00, 'যার ওপর অভিক্ষেপ নির্ণয় করতে হয়, ডট গুণফলকে তার মান দিয়ে ভাগ করতে হয়। তাই $\vec{A}$ এর ওপর $\vec{B}$ এর অভিক্ষেপ $B\cos\theta = \frac{\vec{A} \cdot \vec{B}}{A}$।'),
    ('$\vec{A} = 2\hat{i} + \hat{j} + \hat{k}$ এর ওপর $\vec{B} = \hat{i} - \hat{j} + 2\hat{k}$ এর লম্ব অভিক্ষেপ কত?', 'mcq', '["$\\frac{3}{\\sqrt{6}}$","$\\frac{1}{\\sqrt{6}}$","$\\sqrt{6}$","$\\frac{3}{2}$"]'::jsonb, '$\frac{3}{\sqrt{6}}$', 1.00, 'অভিক্ষেপ $= \frac{\vec{A}\cdot\vec{B}}{|\vec{A}|} = \frac{(2)(1) + (1)(-1) + (1)(2)}{\sqrt{2^2 + 1^2 + 1^2}} = \frac{2 - 1 + 2}{\sqrt{6}} = \frac{3}{\sqrt{6}}$।'),
    ('কোনো কণার ওপর প্রযুক্ত বল $\vec{F} = (2\hat{i} + 3\hat{j} + \hat{k})\text{ N}$ এবং সরণ $\vec{r} = (\hat{i} + 2\hat{j} + 2\hat{k})\text{ m}$ হলে কৃতকাজ কত?', 'mcq', '["$6\\text{ J}$","$8\\text{ J}$","$10\\text{ J}$","$12\\text{ J}$"]'::jsonb, '$10\text{ J}$', 1.00, 'কৃতকাজ $W = \vec{F} \cdot \vec{r} = (2 \times 1) + (3 \times 2) + (1 \times 2) = 2 + 6 + 2 = 10\text{ J}$।'),
    ('নিচের কোনটি ভেক্টর বা ক্রস গুণফলের উদাহরণ?', 'mcq', '["কাজ ($W = \\vec{F} \\cdot \\vec{s}$)","ক্ষমতা ($P = \\vec{F} \\cdot \\vec{v}$)","টর্ক ($\\vec{\\tau} = \\vec{r} \\times \\vec{F}$)","তড়িৎ ফ্লাক্স ($\\phi = \\vec{E} \\cdot \\vec{A}$)"]'::jsonb, 'টর্ক ($\vec{\tau} = \vec{r} \times \vec{F}$)', 1.00, 'ব্যাসার্ধ ভেক্টর $\vec{r}$ এবং প্রযুক্ত বল $\vec{F}$ এর ক্রস গুণফল দ্বারা টর্ক ($\vec{\tau} = \vec{r} \times \vec{F}$) নির্ণয় করা হয়।'),
    ('রৈখিক বেগ $\vec{v}$, কৌণিক বেগ $\vec{\omega}$ এবং অবস্থান ভেক্টর $\vec{r}$ এর মধ্যে সঠিক সম্পর্ক কোনটি?', 'mcq', '["$\\vec{v} = \\vec{r} \\times \\vec{\\omega}$","$\\vec{v} = \\vec{\\omega} \\times \\vec{r}$","$\\vec{\\omega} = \\vec{v} \\times \\vec{r}$","$\\vec{v} = \\vec{\\omega} \\cdot \\vec{r}$"]'::jsonb, '$\vec{v} = \vec{\omega} \times \vec{r}$', 1.00, 'ঘূর্ণন গতির ক্ষেত্রে রৈখিক বেগ ভেক্টর হলো কৌণিক বেগ ও ব্যাসার্ধ ভেক্টরের ক্রস গুণফলের সমান, অর্থাৎ $\vec{v} = \vec{\omega} \times \vec{r}$।'),
    ('একটি সামান্তরিকের দুটি সন্নিহিত বাহু $\vec{A}$ এবং $\vec{B}$ দ্বারা নির্দেশিত হলে সামান্তরিকটির ক্ষেত্রফল কত হবে?', 'mcq', '["$\\vec{A} \\cdot \\vec{B}$","$|\\vec{A} \\times \\vec{B}|$","$\\frac{1}{2}|\\vec{A} \\times \\vec{B}|$","$\\frac{1}{2}(\\vec{A} \\cdot \\vec{B})$"]'::jsonb, '$|\vec{A} \times \vec{B}|$', 1.00, 'দুটি ভেক্টর সামান্তরিকের দুটি সন্নিহিত বাহু নির্দেশ করলে তাদের ক্রস গুণফলের মান $|\vec{A} \times \vec{B}|$ সামান্তরিকের ক্ষেত্রফল নির্দেশ করে।'),
    ('একটি সামান্তরিকের দুটি কর্ণ $\vec{A}$ এবং $\vec{B}$ ভেক্টর দ্বারা নির্দেশিত হলে এর ক্ষেত্রফল কত?', 'mcq', '["$|\\vec{A} \\times \\vec{B}|$","$\\frac{1}{2}|\\vec{A} \\times \\vec{B}|$","$2|\\vec{A} \\times \\vec{B}|$","$\\vec{A} \\cdot \\vec{B}$"]'::jsonb, '$\frac{1}{2}|\vec{A} \times \vec{B}|$', 1.00, 'ভেক্টর দুটি সামান্তরিকের কর্ণ নির্দেশ করলে ক্ষেত্রফল হয় ক্রস গুণফলের মানের অর্ধেক, অর্থাৎ $\frac{1}{2}|\vec{A} \times \vec{B}|$।'),
    ('$\vec{A} = 3\hat{i} + 4\hat{j}$ এবং $\vec{B} = 2\hat{i} - \hat{j}$ ভেক্টর দুটি কোনো ত্রিভুজের দুটি সন্নিহিত বাহু নির্দেশ করলে ত্রিভুজটির ক্ষেত্রফল কত?', 'mcq', '["$5.5$ বর্গ একক","$11$ বর্গ একক","$5$ বর্গ একক","$22$ বর্গ একক"]'::jsonb, '$5.5$ বর্গ একক', 1.00, 'এখানে $\vec{A} \times \vec{B} = (3\hat{i} + 4\hat{j}) \times (2\hat{i} - \hat{j}) = -3\hat{k} - 8\hat{k} = -11\hat{k}$। ত্রিভুজের ক্ষেত্রফল $= \frac{1}{2}|\vec{A} \times \vec{B}| = \frac{11}{2} = 5.5$ বর্গ একক।'),
    ('ভেক্টর বা ক্রস গুণন নিচের কোন সূত্রটি মেনে চলে না?', 'mcq', '["বণ্টন সূত্র","বিনিময় সূত্র","ডানহাতি স্ক্রু নিয়ম","সংযোজন সূত্র"]'::jsonb, 'বিনিময় সূত্র', 1.00, 'ভেক্টর গুণন বিনিময় সূত্র মেনে চলে না, কারণ $\vec{A} \times \vec{B} \ne \vec{B} \times \vec{A}$ (বরং $\vec{A} \times \vec{B} = -\vec{B} \times \vec{A}$)।'),
    ('$\vec{A} \times \vec{B}$ ভেক্টরটি $\vec{A} + \vec{B}$ ভেক্টরের সাথে কত কোণ তৈরি করে?', 'mcq', '["$0^\\circ$","$45^\\circ$","$90^\\circ$","$180^\\circ$"]'::jsonb, '$90^\circ$', 1.00, '$\vec{A} \times \vec{B}$ ভেক্টরটি $\vec{A}$ ও $\vec{B}$ যে সমতলে অবস্থিত তার ওপর লম্ব। আর $\vec{A} + \vec{B}$ একই সমতলে থাকে, তাই এদের মধ্যবর্তী কোণ $90^\circ$।'),
    ('তিনটি ভেক্টর $\vec{A}, \vec{B}$ ও $\vec{C}$ সমতলীয় হওয়ার শর্ত নিচের কোনটি?', 'mcq', '["$\\vec{A} \\times (\\vec{B} \\times \\vec{C}) = 0$","$\\vec{A} \\cdot (\\vec{B} \\times \\vec{C}) = 0$","$\\vec{A} \\cdot (\\vec{B} \\cdot \\vec{C}) = 0$","$\\vec{A} + \\vec{B} + \\vec{C} = 0$"]'::jsonb, '$\vec{A} \cdot (\vec{B} \times \vec{C}) = 0$', 1.00, 'তিনটি ভেক্টর একই সমতলে থাকলে তাদের দ্বারা গঠিত ঘনবস্তুর আয়তন বা বক্স গুণফল শূন্য হয়, অর্থাৎ $\vec{A} \cdot (\vec{B} \times \vec{C}) = 0$।'),
    ('একটি সামান্তরিক ঘনবস্তুর তিনটি সন্নিহিত ধার $\vec{A} = 2\hat{i}, \vec{B} = 3\hat{j}$ এবং $\vec{C} = 4\hat{k}$ হলে ঘনবস্তুটির আয়তন কত?', 'mcq', '["$9$ ঘন একক","$12$ ঘন একক","$24$ ঘন একক","$29$ ঘন একক"]'::jsonb, '$24$ ঘন একক', 1.00, 'আয়তন $V = |\vec{A} \cdot (\vec{B} \times \vec{C})| = |2\hat{i} \cdot (3\hat{j} \times 4\hat{k})| = |2\hat{i} \cdot 12\hat{i}| = 24$ ঘন একক।'),
    ('ভেক্টর ডিফারেন্সিয়াল অপারেটর নাবলা ($\vec{\nabla}$) কে উদ্ভাবন করেন?', 'mcq', '["আইজ্যাক নিউটন","স্যার ডব্লিউ আর হ্যামিলটন","গিবস","ম্যাক্সওয়েল"]'::jsonb, 'স্যার ডব্লিউ আর হ্যামিলটন', 1.00, 'বিজ্ঞানী স্যার ডব্লিউ আর হ্যামিলটন সর্বপ্রথম ভেক্টর ব্যবকলনীয় অপারেটর $\vec{\nabla}$ (নাবলা বা ডেল) উদ্ভাবন করেন।'),
    ('একটি স্কেলার ক্ষেত্রের গ্র্যাডিয়েন্ট ($\vec{\nabla}\phi$) কী ধরনের রাশি?', 'mcq', '["স্কেলার রাশি","ভেক্টর রাশি","অপারেটর","মাত্রাহীন রাশি"]'::jsonb, 'ভেক্টর রাশি', 1.00, 'স্কেলার ফাংশনের গ্র্যাডিয়েন্ট নির্ণয় করলে একটি ভেক্টর ক্ষেত্র পাওয়া যায় যা স্কেলার রাশির সর্বোচ্চ বৃদ্ধির হার ও দিক নির্দেশ করে।'),
    ('একটি ভেক্টর ক্ষেত্রের ডাইভারজেন্স ($\vec{\nabla} \cdot \vec{V}$) কী ধরনের রাশি?', 'mcq', '["ভেক্টর রাশি","স্কেলার রাশি","নাল ভেক্টর","একক ভেক্টর"]'::jsonb, 'স্কেলার রাশি', 1.00, 'ডাইভারজেন্স হলো ডেল অপারেটর ও ভেক্টর ক্ষেত্রের ডট গুণফল, তাই এর ফলাফল একটি স্কেলার রাশি।'),
    ('একটি ভেক্টর ক্ষেত্রের কার্ল ($\vec{\nabla} \times \vec{V}$) কী ধরনের রাশি?', 'mcq', '["স্কেলার রাশি","ভেক্টর রাশি","ধ্রুব সংখ্যা","মাত্রাহীন রাশি"]'::jsonb, 'ভেক্টর রাশি', 1.00, 'কার্ল হলো ডেল অপারেটর ও ভেক্টর ক্ষেত্রের ক্রস গুণফল, তাই এর ফলাফল সর্বদা একটি ভেক্টর রাশি হয়।'),
    ('কোনো ভেক্টর ক্ষেত্র $\vec{V}$ সলিনয়ডাল (চৌম্বক ক্ষেত্রসদৃশ) হওয়ার শর্ত কোনটি?', 'mcq', '["$\\vec{\\nabla} \\times \\vec{V} = 0$","$\\vec{\\nabla} \\cdot \\vec{V} = 0$","$\\vec{\\nabla}\\vec{V} = 0$","$\\vec{V} \\cdot \\vec{V} = 0$"]'::jsonb, '$\vec{\nabla} \cdot \vec{V} = 0$', 1.00, 'কোনো ভেক্টর ক্ষেত্রের ডাইভারজেন্স শূন্য হলে ($\vec{\nabla} \cdot \vec{V} = 0$) ওই ক্ষেত্রকে সলিনয়ডাল ভেক্টর ক্ষেত্র বলে।'),
    ('কোনো ভেক্টর ক্ষেত্র $\vec{V}$ অঘূর্ণনশীল বা সংরক্ষণশীল হওয়ার শর্ত কোনটি?', 'mcq', '["$\\vec{\\nabla} \\cdot \\vec{V} = 0$","$\\vec{\\nabla} \\times \\vec{V} = 0$","$\\vec{\\nabla}^2\\vec{V} = 0$","$\\vec{\\nabla} \\cdot \\vec{V} = 1$"]'::jsonb, '$\vec{\nabla} \times \vec{V} = 0$', 1.00, 'কোনো ভেক্টর ক্ষেত্রের কার্ল শূন্য হলে ($\vec{\nabla} \times \vec{V} = 0$) ওই ক্ষেত্রকে অঘূর্ণনশীল বা সংরক্ষণশীল ভেক্টর ক্ষেত্র বলে।'),
    ('অবস্থান ভেক্টর $\vec{r} = x\hat{i} + y\hat{j} + z\hat{k}$ হলে এর ডাইভারজেন্স ($\vec{\nabla} \cdot \vec{r}$) এর মান কত?', 'mcq', '["$0$","$1$","$3$","$x + y + z$"]'::jsonb, '$3$', 1.00, '$\vec{\nabla} \cdot \vec{r} = \frac{\partial}{\partial x}(x) + \frac{\partial}{\partial y}(y) + \frac{\partial}{\partial z}(z) = 1 + 1 + 1 = 3$।'),
    ('অবস্থান ভেক্টর $\vec{r} = x\hat{i} + y\hat{j} + z\hat{k}$ হলে এর কার্ল ($\vec{\nabla} \times \vec{r}$) এর মান কত?', 'mcq', '["$0$","$1$","$3$","$\\hat{i} + \\hat{j} + \\hat{k}$"]'::jsonb, '$0$', 1.00, 'অবস্থান ভেক্টর একটি অঘূর্ণনশীল ভেক্টর ক্ষেত্র, তাই এর কার্ল সর্বদা শূন্য বা নাল ভেক্টর ($\vec{\nabla} \times \vec{r} = 0$) হয়।'),
    ('স্কেলার ফাংশন $\phi = 2x^2y$ হলে $(1, -1, 2)$ বিন্দুতে $\vec{\nabla}\phi$ এর মান কত?', 'mcq', '["$4\\hat{i} + 2\\hat{j}$","$-4\\hat{i} + 2\\hat{j}$","$-4\\hat{i} - 2\\hat{j}$","$2\\hat{i} - 4\\hat{j}$"]'::jsonb, '$-4\hat{i} + 2\hat{j}$', 1.00, '$\vec{\nabla}\phi = \frac{\partial}{\partial x}(2x^2y)\hat{i} + \frac{\partial}{\partial y}(2x^2y)\hat{j} = 4xy\hat{i} + 2x^2\hat{j}$। $(1, -1, 2)$ বিন্দুতে মান $= 4(1)(-1)\hat{i} + 2(1)^2\hat{j} = -4\hat{i} + 2\hat{j}$।'),
    ('ভেক্টর ক্যালকুলাসের ক্ষেত্রে নিচের কোন অপারেশনটি অর্থহীন?', 'mcq', '["$\\vec{\\nabla} \\cdot (\\vec{\\nabla}\\phi)$","$\\vec{\\nabla} \\times (\\vec{\\nabla}\\phi)$","$\\vec{\\nabla} \\cdot (\\vec{\\nabla} \\times \\vec{A})$","$\\vec{\\nabla} \\cdot (\\vec{\\nabla} \\cdot \\vec{A})$"]'::jsonb, '$\vec{\nabla} \cdot (\vec{\nabla} \cdot \vec{A})$', 1.00, '$\vec{\nabla} \cdot \vec{A}$ একটি স্কেলার রাশি। আর স্কেলার রাশির সাথে ডেল অপারেটরের পুনরায় ডট গুণন (ডাইভারজেন্স) সম্ভব নয়, তাই এটি অর্থহীন।'),
    ('কোনো ভেক্টর ক্ষেত্রের কার্লের ডাইভারজেন্স অর্থাৎ $\vec{\nabla} \cdot (\vec{\nabla} \times \vec{V})$ এর মান কত?', 'mcq', '["$1$","$-1$","$0$","$\\vec{V}$"]'::jsonb, '$0$', 1.00, 'ভেক্টর ক্যালকুলাসের অভেদ অনুযায়ী যেকোনো ভেক্টর ক্ষেত্রের কার্লের ডাইভারজেন্স সর্বদা শূন্য হয়, অর্থাৎ $\vec{\nabla} \cdot (\vec{\nabla} \times \vec{V}) = 0$।'),
    ('কোনো স্কেলার ক্ষেত্রের গ্র্যাডিয়েন্টের কার্ল অর্থাৎ $\vec{\nabla} \times (\vec{\nabla}\phi)$ এর মান কত?', 'mcq', '["$0$","$1$","$\\phi$","$\\nabla^2\\phi$"]'::jsonb, '$0$', 1.00, 'স্কেলার ফাংশনের গ্র্যাডিয়েন্ট সর্বদা অঘূর্ণনশীল হয়, তাই এর কার্লের মান শূন্য হয় ($\vec{\nabla} \times (\vec{\nabla}\phi) = 0$)।'),
    ('একটি গতিশীল কণার অবস্থান ভেক্টর $\vec{r} = (3t\hat{i} + 2t^2\hat{j} + 5\hat{k})\text{ m}$ হলে কণাটির ত্বরণ কত?', 'mcq', '["$3\\hat{i}\\text{ m/s}^2$","$4\\hat{j}\\text{ m/s}^2$","$(3\\hat{i} + 4\\hat{j})\\text{ m/s}^2$","$2\\hat{j}\\text{ m/s}^2$"]'::jsonb, '$4\hat{j}\text{ m/s}^2$', 1.00, 'বেগ $\vec{v} = \frac{d\vec{r}}{dt} = 3\hat{i} + 4t\hat{j}$ এবং ত্বরণ $\vec{a} = \frac{d\vec{v}}{dt} = 4\hat{j}\text{ m/s}^2$।'),
    ('প্রবাহী পদার্থের আয়তনের পরিবর্তন বা ঘনত্বের পরিবর্তন পরিমাপ করা হয় নিচের কোনটির সাহায্যে?', 'mcq', '["গ্র্যাডিয়েন্ট","ডাইভারজেন্স","কার্ল","ক্রস গুণন"]'::jsonb, 'ডাইভারজেন্স', 1.00, 'ডাইভারজেন্সের মাধ্যমে কোনো প্রবাহীর একক সময়ে আয়তন প্রসারণ বা সংকোচনের হার (ফ্লাক্স) পরিমাপ করা হয়।'),
    ('কোনো ভেক্টর ক্ষেত্রের ডাইভারজেন্স ঋণাত্মক হলে তা ভৌতভাবে কী নির্দেশ করে?', 'mcq', '["আয়তন প্রসারণ ঘটে ও ঘনত্ব কমে","আয়তন সংকোচন ঘটে ও ঘনত্ব বাড়ে","প্রবাহীটি সলিনয়ডাল","প্রবাহীটি ঘূর্ণনশীল"]'::jsonb, 'আয়তন সংকোচন ঘটে ও ঘনত্ব বাড়ে', 1.00, 'ডাইভারজেন্স ঋণাত্মক হলে ওই বিন্দুতে ফ্লাক্স প্রবেশ করে (Sink), ফলে প্রবাহীর আয়তন সংকোচন ঘটে এবং ঘনত্ব বৃদ্ধি পায়।'),
    ('কোনো ঘূর্ণনশীল কণার বেগ ভেক্টরের কার্লের মান এর কৌণিক বেগের মানের কত গুণ?', 'mcq', '["সমান","অর্ধেক","দ্বিগুণ","চারগুণ"]'::jsonb, 'দ্বিগুণ', 1.00, 'রৈখিক বেগ $\vec{v}$ এবং কৌণিক বেগ $\vec{\omega}$ হলে $\vec{\nabla} \times \vec{v} = 2\vec{\omega}$। অর্থাৎ কার্লের মান কৌণিক বেগের দ্বিগুণ।'),
    ('$\vec{V} = 3x\hat{i} + 2y\hat{j} - az\hat{k}$ ভেক্টর ক্ষেত্রটি সলিনয়ডাল হলে $a$ এর মান কত?', 'mcq', '["$1$","$3$","$5$","$-5$"]'::jsonb, '$5$', 1.00, 'সলিনয়ডাল হওয়ার শর্ত $\vec{\nabla} \cdot \vec{V} = 0 \implies \frac{\partial}{\partial x}(3x) + \frac{\partial}{\partial y}(2y) - \frac{\partial}{\partial z}(az) = 0 \implies 3 + 2 - a = 0 \implies a = 5$।'),
    ('$(\hat{j} \times \hat{i}) \times \hat{k}$ এর মান নিচের কোনটি?', 'mcq', '["$\\hat{i}$","$\\hat{j}$","$-\\hat{k}$","$0$"]'::jsonb, '$0$', 1.00, 'যেহেতু $\hat{j} \times \hat{i} = -\hat{k}$, এবং একই একক ভেক্টরের ক্রস গুণফল শূন্য, তাই $(-\hat{k}) \times \hat{k} = 0$।'),
    ('আয়ত একক ভেক্টরগুলোর ক্ষেত্রে $\hat{i} \cdot \hat{i} + \hat{j} \cdot \hat{j} + \hat{k} \cdot \hat{k}$ এর মান কত?', 'mcq', '["$0$","$1$","$3$","$\\sqrt{3}$"]'::jsonb, '$3$', 1.00, 'যেহেতু $\hat{i}\cdot\hat{i} = 1$, $\hat{j}\cdot\hat{j} = 1$ এবং $\hat{k}\cdot\hat{k} = 1$, তাই এদের যোগফল $1 + 1 + 1 = 3$।'),
    ('একই একক ভেক্টরের ক্রস গুণফল অর্থাৎ $\hat{i} \times \hat{i}$ এর মান কত?', 'mcq', '["$1$","$-1$","$0$","$\\hat{k}$"]'::jsonb, '$0$', 1.00, 'একই ভেক্টরের মধ্যবর্তী কোণ $0^\circ$ হওয়ায় $\hat{i} \times \hat{i} = (1)(1)\sin 0^\circ \hat{n} = 0$ (নাল ভেক্টর)।'),
    ('$\vec{A} = \hat{i} + \hat{j}$ এবং $\vec{B} = \hat{j} + \hat{k}$ ভেক্টরদ্বয়ের মধ্যবর্তী কোণ কত?', 'mcq', '["$30^\\circ$","$45^\\circ$","$60^\\circ$","$90^\\circ$"]'::jsonb, '$60^\circ$', 1.00, '$\cos\theta = \frac{\vec{A}\cdot\vec{B}}{AB} = \frac{(1)(0) + (1)(1) + (0)(1)}{\sqrt{2} \times \sqrt{2}} = \frac{1}{2} \implies \theta = \cos^{-1}\left(\frac{1}{2}\right) = 60^\circ$।'),
    ('অবস্থান ভেক্টর $\vec{r} = 2\hat{i} + 3\hat{j}$ এবং প্রযুক্ত বল $\vec{F} = 4\hat{i} + 5\hat{j}$ হলে টর্ক $\vec{\tau}$ সমান কত?', 'mcq', '["$2\\hat{k}$","$-2\\hat{k}$","$22\\hat{k}$","$-22\\hat{k}$"]'::jsonb, '$-2\hat{k}$', 1.00, 'টর্ক $\vec{\tau} = \vec{r} \times \vec{F} = (2\hat{i} + 3\hat{j}) \times (4\hat{i} + 5\hat{j}) = 10\hat{k} - 12\hat{k} = -2\hat{k}$।'),
    ('$\vec{A}$ এবং $\vec{B}$ উভয় ভেক্টরের ওপর লম্ব দিকে একক ভেক্টর নির্ণয়ের সূত্র কোনটি?', 'mcq', '["$\\frac{\\vec{A} \\cdot \\vec{B}}{AB}$","$\\pm \\frac{\\vec{A} \\times \\vec{B}}{|\\vec{A} \\times \\vec{B}|}$","$\\frac{\\vec{A} + \\vec{B}}{|\\vec{A} + \\vec{B}|}$","$\\frac{\\vec{A} \\times \\vec{B}}{\\vec{A} \\cdot \\vec{B}}$"]'::jsonb, '$\pm \frac{\vec{A} \times \vec{B}}{|\vec{A} \times \vec{B}|}$', 1.00, 'দুটি ভেক্টরের ক্রস গুণফল ($\vec{A} \times \vec{B}$) ওই তলের ওপর লম্ব হয়। একে এর মান দ্বারা ভাগ করলে লম্ব দিকে একক ভেক্টর $\hat{\eta} = \pm \frac{\vec{A} \times \vec{B}}{|\vec{A} \times \vec{B}|}$ পাওয়া যায়।'),
    ('$(\vec{A} + \vec{B}) \times (\vec{A} - \vec{B})$ এর সরলীকৃত মান নিচের কোনটি?', 'mcq', '["$0$","$A^2 - B^2$","$2(\\vec{A} \\times \\vec{B})$","$2(\\vec{B} \\times \\vec{A})$"]'::jsonb, '$2(\vec{B} \times \vec{A})$', 1.00, '$(\vec{A} + \vec{B}) \times (\vec{A} - \vec{B}) = \vec{A}\times\vec{A} - \vec{A}\times\vec{B} + \vec{B}\times\vec{A} - \vec{B}\times\vec{B} = 0 + \vec{B}\times\vec{A} + \vec{B}\times\vec{A} - 0 = 2(\vec{B} \times \vec{A})$।'),
    ('$\vec{A} = 2\hat{i} + 3\hat{j}$ ভেক্টরটি $Z$-অক্ষের সাথে কত কোণ তৈরি করে?', 'mcq', '["$0^\\circ$","$45^\\circ$","$60^\\circ$","$90^\\circ$"]'::jsonb, '$90^\circ$', 1.00, 'ভেক্টরটিতে $\hat{k}$ উপাংশ নেই, অর্থাৎ এটি সম্পূর্ণরূপে $XY$ সমতলে অবস্থিত। আর $Z$-অক্ষ $XY$ সমতলের ওপর লম্ব হওয়ায় উৎপন্ন কোণ $90^\circ$।'),
    ('একটি কণার অবস্থান ভেক্টর $\vec{r} = (3t\hat{i} + 2t^2\hat{j})\text{ m}$ হলে $t = 1\text{ s}$ সময়ে কণাটির বেগ কত হবে?', 'mcq', '["$(3\\hat{i} + 2\\hat{j})\\text{ m/s}$","$(3\\hat{i} + 4\\hat{j})\\text{ m/s}$","$5\\text{ m/s}$","$4\\hat{j}\\text{ m/s}$"]'::jsonb, '$(3\hat{i} + 4\hat{j})\text{ m/s}$', 1.00, 'বেগ $\vec{v} = \frac{d\vec{r}}{dt} = \frac{d}{dt}(3t\hat{i} + 2t^2\hat{j}) = 3\hat{i} + 4t\hat{j}$। সুতরাং $t = 1\text{ s}$ সময়ে বেগ $\vec{v} = (3\hat{i} + 4\hat{j})\text{ m/s}$।'),
    ('ত্রিমাত্রিক কার্তেসীয় স্থানাঙ্ক ব্যবস্থায় ভেক্টর ব্যবকলনীয় অপারেটর $\vec{\nabla}$ সমান কোনটি?', 'mcq', '["$\\frac{\\partial}{\\partial x} + \\frac{\\partial}{\\partial y} + \\frac{\\partial}{\\partial z}$","$\\hat{i}\\frac{\\partial}{\\partial x} + \\hat{j}\\frac{\\partial}{\\partial y} + \\hat{k}\\frac{\\partial}{\\partial z}$","$\\hat{i}\\frac{\\partial^2}{\\partial x^2} + \\hat{j}\\frac{\\partial^2}{\\partial y^2} + \\hat{k}\\frac{\\partial^2}{\\partial z^2}$","$x\\hat{i} + y\\hat{j} + z\\hat{k}$"]'::jsonb, '$\hat{i}\frac{\partial}{\partial x} + \hat{j}\frac{\partial}{\partial y} + \hat{k}\frac{\partial}{\partial z}$', 1.00, 'ত্রিমাত্রিক স্থানাঙ্ক ব্যবস্থায় নাবলা অপারেটর হলো $\vec{\nabla} = \hat{i}\frac{\partial}{\partial x} + \hat{j}\frac{\partial}{\partial y} + \hat{k}\frac{\partial}{\partial z}$।'),
    ('নিচের কোন ভেক্টরটি $\vec{A} = 4\hat{i} + 3\hat{j}$ ভেক্টরের ওপর লম্ব?', 'mcq', '["$4\\hat{i} - 3\\hat{j}$","$3\\hat{i} + 4\\hat{j}$","$3\\hat{i} - 4\\hat{j}$","$-4\\hat{i} - 3\\hat{j}$"]'::jsonb, '$3\hat{i} - 4\hat{j}$', 1.00, 'দুটি ভেক্টর লম্ব হলে তাদের ডট গুণফল শূন্য হয়। এখানে $(4\hat{i} + 3\hat{j}) \cdot (3\hat{i} - 4\hat{j}) = 12 - 12 = 0$, তাই $3\hat{i} - 4\hat{j}$ সঠিক।'),
    ('দুটি একক ভেক্টরের যোগফল একটি একক ভেক্টর হলে তাদের বিয়োগফলের মান কত?', 'mcq', '["$1$","$\\sqrt{2}$","$\\sqrt{3}$","$2$"]'::jsonb, '$\sqrt{3}$', 1.00, 'যোগফল একক ভেক্টর হলে মধ্যবর্তী কোণ $\alpha = 120^\circ$। সুতরাং বিয়োগফলের মান $= \sqrt{1^2 + 1^2 - 2(1)(1)\cos 120^\circ} = \sqrt{2 - 2(-0.5)} = \sqrt{3}$।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: গতিবিদ্যা সেট ০১ - টপিকভিত্তিক (১ম অংশ)
-- Subject: পদার্থবিজ্ঞান ১ম পত্র | Chapter: গতিবিদ্যা | Questions: 50
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'গতিবিদ্যা সেট ০১ - টপিকভিত্তিক (১ম অংশ)', 'পদার্থবিজ্ঞান ১ম পত্র', 'গতিবিদ্যা', 50.00,
        'পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('কোনো কণার অবস্থান ভেক্টর $\vec{r} = 3t^2\hat{i} + 4t\hat{j}$ হলে $t = 2\text{ s}$ সময়ে বেগের মান কত?', 'mcq', '["$12\\text{ m/s}$","$4\\text{ m/s}$","$12.65\\text{ m/s}$","$16\\text{ m/s}$"]'::jsonb, '$12.65\text{ m/s}$', 1.00, '$\vec{v} = \frac{d\vec{r}}{dt} = 6t\hat{i} + 4\hat{j}$; $t=2$ এ $\vec{v} = 12\hat{i}+4\hat{j}$, মান $\sqrt{144+16} = \sqrt{160} \approx 12.65\text{ m/s}$।'),
    ('প্রসঙ্গ কাঠামো কী?', 'mcq', '["একটি জড় বস্তু","দৃঢ় কোঅর্ডিনেট ব্যবস্থা যার সাপেক্ষে গতি পরিমাপ করা হয়","কেবল সময়ের পরিমাপক","বস্তুর ভরের একক"]'::jsonb, 'দৃঢ় কোঅর্ডিনেট ব্যবস্থা যার সাপেক্ষে গতি পরিমাপ করা হয়', 1.00, 'যে দৃঢ় বস্তু বা স্থানাঙ্ক ব্যবস্থার সাপেক্ষে কোনো বস্তুর অবস্থান ও গতি নির্ণয় করা হয় তাকে প্রসঙ্গ কাঠামো বলে।'),
    ('মহাবিশ্বে কোনো বস্তুই পরম স্থিতিশীল নয়—এ উক্তিটির কারণ কী?', 'mcq', '["সব বস্তুই চুম্বকীয়","সকল স্থিতি ও গতিই আপেক্ষিক","পৃথিবী স্থির","সময় শূন্য"]'::jsonb, 'সকল স্থিতি ও গতিই আপেক্ষিক', 1.00, 'মহাবিশ্বে কোনো পরম স্থির প্রসঙ্গ কাঠামো নেই, তাই সকল স্থিতি ও গতিই আপেক্ষিক।'),
    ('কোনো বস্তু $r$ ব্যাসার্ধের বৃত্তাকার পথে একবার পূর্ণ ঘূর্ণন সম্পন্ন করলে এর সরণ কত হবে?', 'mcq', '["$2\\pi r$","$\\pi r$","$0$","$2r$"]'::jsonb, '$0$', 1.00, 'আদি ও শেষ অবস্থান একই বিন্দুতে হওয়ায় সরণ শূন্য হবে।'),
    ('একজন ব্যক্তি উত্তর দিকে $4\text{ km}$ এবং পূর্ব দিকে $3\text{ km}$ গেলে তার সরণের মান কত?', 'mcq', '["$7\\text{ km}$","$5\\text{ km}$","$1\\text{ km}$","$12\\text{ km}$"]'::jsonb, '$5\text{ km}$', 1.00, 'সরণ $s = \sqrt{4^2 + 3^2} = \sqrt{25} = 5\text{ km}$।'),
    ('দূরত্ব ও সরণের মধ্যে কোন সম্পর্কটি সর্বদা সত্য?', 'mcq', '["দূরত্ব $<$ সরণ","দূরত্ব $\\ge$ সরণের মান","দূরত্ব $=$ সরণ সর্বদা","সরণ $>$ দূরত্ব"]'::jsonb, 'দূরত্ব $\ge$ সরণের মান', 1.00, 'দুটি বিন্দুর মধ্যে সরলরৈখিক দূরত্বই সরণ, তাই অতিক্রান্ত দূরত্ব সর্বদা সরণের সমান বা বড় হয়।'),
    ('কোনো বস্তু সরলরেখায় একই দিকে চললে দূরত্ব ও সরণের মানের অনুপাত কত?', 'mcq', '["$0$","$1$","$2$","অসীম"]'::jsonb, '$1$', 1.00, 'একই দিকে সরলরৈখিক গতিতে দূরত্ব ও সরণের মান সমান হয়, তাই অনুপাত $1$।'),
    ('বেগের মাত্রা সমীকরণ কোনটি?', 'mcq', '["$[LT^{-1}]$","$[LT^{-2}]$","$[MLT^{-1}]$","$[L^2T^{-1}]$"]'::jsonb, '$[LT^{-1}]$', 1.00, 'বেগ $=$ সরণ $/$ সময়, সুতরাং মাত্রা $[L]/[T] = [LT^{-1}]$।'),
    ('ত্বরণের এসআই (SI) একক কোনটি?', 'mcq', '["$\\text{m s}^{-1}$","$\\text{m s}^{-2}$","$\\text{m}^2\\text{ s}^{-1}$","$\\text{N kg}$"]'::jsonb, '$\text{m s}^{-2}$', 1.00, 'ত্বরণ হলো সময়ের সাথে বেগ পরিবর্তনের হার, যার SI একক $\text{m s}^{-2}$।'),
    ('একটি গাড়ি প্রথম অর্ধেক দূরত্ব $40\text{ km/h}$ বেগে এবং বাকি অর্ধেক দূরত্ব $60\text{ km/h}$ বেগে অতিক্রম করলে গড় দ্রুতি কত?', 'mcq', '["$50\\text{ km/h}$","$48\\text{ km/h}$","$45\\text{ km/h}$","$52\\text{ km/h}$"]'::jsonb, '$48\text{ km/h}$', 1.00, 'সমান দূরত্বের ক্ষেত্রে গড় দ্রুতি $v_{avg} = \frac{2v_1v_2}{v_1+v_2} = \frac{2\times 40\times 60}{100} = 48\text{ km/h}$।'),
    ('একটি গাড়ি সময়ের প্রথম অর্ধেক $v_1$ বেগে এবং দ্বিতীয় অর্ধেক $v_2$ বেগে চললে গড় বেগ কত?', 'mcq', '["$\\frac{2v_1v_2}{v_1+v_2}$","$\\frac{v_1+v_2}{2}$","$\\sqrt{v_1v_2}$","$v_1 - v_2$"]'::jsonb, '$\frac{v_1+v_2}{2}$', 1.00, 'সমান সময় ব্যবধানে একই দিকে চললে গড় বেগ $= \frac{v_1+v_2}{2}$।'),
    ('কোনো বস্তুর তাৎক্ষণিক বেগ বলতে কী বোঝায়?', 'mcq', '["$\\frac{\\Delta s}{\\Delta t}$","$\\lim_{\\Delta t \\to 0} \\frac{\\Delta s}{\\Delta t}$","$\\frac{u+v}{2}$","$\\Delta v \\cdot \\Delta t$"]'::jsonb, '$\lim_{\Delta t \to 0} \frac{\Delta s}{\Delta t}$', 1.00, 'সময় ব্যবধান শূন্যের কাছাকাছি হলে সরণের হারকে তাৎক্ষণিক বেগ বলে: $v = \frac{ds}{dt}$।'),
    ('সরণ-সময় ($s-t$) লেখচিত্রের যেকোনো বিন্দুতে অঙ্কিত স্পর্শকের ঢাল কী নির্দেশ করে?', 'mcq', '["ত্বরণ","তাৎক্ষণিক বেগ","অতিক্রান্ত দূরত্ব","বল"]'::jsonb, 'তাৎক্ষণিক বেগ', 1.00, '$s-t$ লেখচিত্রের ঢাল $\frac{ds}{dt}$, যা বস্তুর তাৎক্ষণিক বেগ নির্দেশ করে।'),
    ('বেগ-সময় ($v-t$) লেখচিত্রের ঢাল কী নির্দেশ করে?', 'mcq', '["সরণ","দূরত্ব","ত্বরণ","কাজ"]'::jsonb, 'ত্বরণ', 1.00, '$v-t$ লেখচিত্রের ঢাল $\frac{dv}{dt}$, যা ত্বরণ নির্দেশ করে।'),
    ('বেগ-সময় ($v-t$) লেখচিত্র এবং সময় অক্ষের মধ্যবর্তী ক্ষেত্রফল কী নির্দেশ করে?', 'mcq', '["ত্বরণ","মন্দন","সরণ","ভরবেগ"]'::jsonb, 'সরণ', 1.00, '$s = \int v\,dt$, তাই $v-t$ গ্রাফের নিচের ক্ষেত্রফল সরণ নির্দেশ করে।'),
    ('ত্বরণ-সময় ($a-t$) লেখচিত্রের নিচের ক্ষেত্রফল কী নির্দেশ করে?', 'mcq', '["সরণ","বেগের পরিবর্তন","তাৎক্ষণিক বেগ","মন্দন"]'::jsonb, 'বেগের পরিবর্তন', 1.00, '$\Delta v = \int a\,dt$, তাই $a-t$ গ্রাফের ক্ষেত্রফল বেগের পরিবর্তন নির্দেশ করে।'),
    ('একটি বস্তু সমবেগে গতিশীল থাকলে এর $s-t$ লেখচিত্রটি কেমন হবে?', 'mcq', '["সময় অক্ষের সমান্তরাল সরলরেখা","মূলবিন্দুগামী সরলরেখা বা আনত সরলরেখা","প্যারাবোলা","বৃত্ত"]'::jsonb, 'মূলবিন্দুগামী সরলরেখা বা আনত সরলরেখা', 1.00, 'সমবেগে $s = vt$ (বা $s_0+vt$), যা একটি আনত সরলরেখার সমীকরণ।'),
    ('সমবেগে গতিশীল বস্তুর $v-t$ লেখচিত্র কেমন হয়?', 'mcq', '["সময় অক্ষের সমান্তরাল সরলরেখা","মূলবিন্দুগামী আনত সরলরেখা","অধিবৃত্ত","লম্ব সরলরেখা"]'::jsonb, 'সময় অক্ষের সমান্তরাল সরলরেখা', 1.00, 'সমবেগে বেগ ধ্রুব থাকে, তাই $v-t$ গ্রাফ সময় অক্ষের সমান্তরাল সরলরেখা হয়।'),
    ('সমত্বরণে গতিশীল বস্তুর $s-t$ লেখচিত্র (আদি বেগ শূন্য) কেমন হবে?', 'mcq', '["সরলরেখা","পরাবৃত্ত (Parabola)","বৃত্ত","সময় অক্ষের সমান্তরাল"]'::jsonb, 'পরাবৃত্ত (Parabola)', 1.00, '$s = \frac{1}{2}at^2$ হওয়ায় $s \propto t^2$, যা একটি পরাবৃত্ত (Parabola) নির্দেশ করে।'),
    ('মন্দন কাকে বলে?', 'mcq', '["বেগ বৃদ্ধির হার","সময়ের সাথে বেগ হ্রাসের হার বা ঋণাত্মক ত্বরণ","সমবেগ","সরণের হার"]'::jsonb, 'সময়ের সাথে বেগ হ্রাসের হার বা ঋণাত্মক ত্বরণ', 1.00, 'সময়ের সাথে বস্তুর বেগ কমতে থাকলে ঋণাত্মক ত্বরণ সৃষ্টি হয়, একে মন্দন বলে।'),
    ('কোনো বস্তুর অবস্থান $x = 2t^3 - 6t^2 + 5$ হলে কখন এর ত্বরণ শূন্য হবে?', 'mcq', '["$t = 0\\text{ s}$","$t = 1\\text{ s}$","$t = 2\\text{ s}$","$t = 3\\text{ s}$"]'::jsonb, '$t = 1\text{ s}$', 1.00, '$v = 6t^2 - 12t$, $a = \frac{dv}{dt} = 12t - 12 = 0 \implies t = 1\text{ s}$।'),
    ('একটি কণার বেগ $v = 4t + 5$ হলে এর ত্বরণ কত?', 'mcq', '["$5\\text{ m s}^{-2}$","$4\\text{ m s}^{-2}$","$9\\text{ m s}^{-2}$","$2\\text{ m s}^{-2}$"]'::jsonb, '$4\text{ m s}^{-2}$', 1.00, '$a = \frac{dv}{dt} = \frac{d}{dt}(4t+5) = 4\text{ m s}^{-2}$।'),
    ('কোনো গাড়ির বেগ $10\text{ s}$-এ $20\text{ m/s}$ থেকে কমে $5\text{ m/s}$ হলে মন্দন কত?', 'mcq', '["$1.5\\text{ m s}^{-2}$","$2.5\\text{ m s}^{-2}$","$15\\text{ m s}^{-2}$","$0.5\\text{ m s}^{-2}$"]'::jsonb, '$1.5\text{ m s}^{-2}$', 1.00, 'ত্বরণ $a = \frac{5-20}{10} = -1.5\text{ m s}^{-2}$, অর্থাৎ মন্দন $1.5\text{ m s}^{-2}$।'),
    ('গতিশীল বস্তুর তাৎক্ষণিক বেগ ও তাৎক্ষণিক দ্রুতির মধ্যে সম্পর্ক কী?', 'mcq', '["তাৎক্ষণিক দ্রুতি $=$ তাৎক্ষণিক বেগের মান","তাৎক্ষণিক দ্রুতি $>$ তাৎক্ষণিক বেগ","তাৎক্ষণিক দ্রুতি $<$ তাৎক্ষণিক বেগ","কোনো সম্পর্ক নেই"]'::jsonb, 'তাৎক্ষণিক দ্রুতি $=$ তাৎক্ষণিক বেগের মান', 1.00, 'অতি ক্ষুদ্র সময় ব্যবধানে সরণ ও দূরত্ব সমান হয় বলে তাৎক্ষণিক দ্রুতি তাৎক্ষণিক বেগের মানের সমান।'),
    ('যদি কোনো বস্তুর বেগ শূন্য হয়, তবে কি তার ত্বরণ থাকতে পারে?', 'mcq', '["না, কখনোই না","হ্যাঁ, যেমন খাড়া উপরের দিকে নিক্ষিপ্ত বস্তুর সর্বোচ্চ বিন্দুতে","কেবল বৃত্তাকার পথে","কেবল সমবেগে"]'::jsonb, 'হ্যাঁ, যেমন খাড়া উপরের দিকে নিক্ষিপ্ত বস্তুর সর্বোচ্চ বিন্দুতে', 1.00, 'সর্বোচ্চ উচ্চতায় বেগ $v=0$ হলেও অভিকর্ষজ ত্বরণ $g$ নিচের দিকে ক্রিয়াশীল থাকে।'),
    ('কোনো বস্তু সমদ্রুতিতে বৃত্তাকার পথে ঘুরলে এর ত্বরণ কেমন হবে?', 'mcq', '["শূন্য","অশূন্য (কেন্দ্রমুখী ত্বরণ থাকে)","অসীম","বেগের দিকে"]'::jsonb, 'অশূন্য (কেন্দ্রমুখী ত্বরণ থাকে)', 1.00, 'দ্রুতি সমান হলেও প্রতি মুহূর্তে বেগের দিক পরিবর্তিত হয় বলে কেন্দ্রমুখী ত্বরণ থাকে।'),
    ('বেগের পরিবর্তন না হলে ত্বরণ কত হবে?', 'mcq', '["ধ্রুবক","শূন্য","অসীম","ঋণাত্মক"]'::jsonb, 'শূন্য', 1.00, 'বেগের পরিবর্তন $\Delta v = 0$ হলে ত্বরণ $a = \frac{\Delta v}{\Delta t} = 0$।'),
    ('একটি বস্তু $t$ সময়ে $s = 5t + 3t^2$ দূরত্ব অতিক্রম করে। বস্তুটির আদি বেগ কত?', 'mcq', '["$3\\text{ m/s}$","$5\\text{ m/s}$","$6\\text{ m/s}$","$8\\text{ m/s}$"]'::jsonb, '$5\text{ m/s}$', 1.00, '$v = \frac{ds}{dt} = 5 + 6t$; $t=0$ বসালে আদি বেগ $u = 5\text{ m/s}$।'),
    ('পূর্ববর্তী প্রশ্নে ($s = 5t + 3t^2$) বস্তুটির ত্বরণ কত?', 'mcq', '["$3\\text{ m s}^{-2}$","$6\\text{ m s}^{-2}$","$5\\text{ m s}^{-2}$","$1.5\\text{ m s}^{-2}$"]'::jsonb, '$6\text{ m s}^{-2}$', 1.00, '$a = \frac{d^2s}{dt^2} = \frac{d}{dt}(5+6t) = 6\text{ m s}^{-2}$।'),
    ('একটি ট্রেন $72\text{ km/h}$ বেগে চলছে। $\text{m/s}$ এককে এর বেগ কত?', 'mcq', '["$10\\text{ m/s}$","$20\\text{ m/s}$","$25\\text{ m/s}$","$36\\text{ m/s}$"]'::jsonb, '$20\text{ m/s}$', 1.00, '$72\text{ km/h} = 72 \times \frac{5}{18} = 20\text{ m/s}$।'),
    ('কোনো কণার $s-t$ লেখচিত্রের দুটি রেখার নতি যথাক্রমে $30^\circ$ ও $60^\circ$ হলে তাদের বেগের অনুপাত কত?', 'mcq', '["$1 : 2$","$1 : 3$","$1 : \\sqrt{3}$","$\\sqrt{3} : 1$"]'::jsonb, '$1 : 3$', 1.00, '$v_1 : v_2 = \tan 30^\circ : \tan 60^\circ = \frac{1}{\sqrt{3}} : \sqrt{3} = 1 : 3$।'),
    ('সরণ একটি কেমন রাশি?', 'mcq', '["স্কেলার রাশি","ভেক্টর রাশি","টেনসর রাশি","মাত্রাহীন রাশি"]'::jsonb, 'ভেক্টর রাশি', 1.00, 'সরণের মান ও নির্দিষ্ট দিক উভয়ই আছে, তাই এটি ভেক্টর রাশি।'),
    ('দূরত্ব-সময় লেখচিত্রে সময় অক্ষের সাথে সমান্তরাল রেখা কী নির্দেশ করে?', 'mcq', '["সমবেগ","সমত্বরণ","বস্তু স্থির","অসমবেগ"]'::jsonb, 'বস্তু স্থির', 1.00, 'সময় বাড়লেও দূরত্ব পরিবর্তিত হচ্ছে না, অর্থাৎ বস্তুটি স্থির অবস্থায় আছে।'),
    ('একটি গাড়ি $2\text{ m s}^{-2}$ সমত্বরণে স্থিরাবস্থা থেকে যাত্রা শুরু করলে $5\text{ s}$ পর বেগ কত হবে?', 'mcq', '["$5\\text{ m/s}$","$10\\text{ m/s}$","$25\\text{ m/s}$","$2.5\\text{ m/s}$"]'::jsonb, '$10\text{ m/s}$', 1.00, '$v = u + at = 0 + 2 \times 5 = 10\text{ m/s}$।'),
    ('ত্বরণের মাত্রা কোনটি?', 'mcq', '["$[LT^{-1}]$","$[LT^{-2}]$","$[L^2T^{-2}]$","$[MT^{-2}]$"]'::jsonb, '$[LT^{-2}]$', 1.00, 'ত্বরণ $=$ বেগ $/$ সময়, মাত্রা $[LT^{-1}]/[T] = [LT^{-2}]$।'),
    ('যদি কোনো বস্তুর সরণ $s \propto t^3$ হয়, তবে ত্বরণ $a$ সময়ের সাথে কীভাবে পরিবর্তিত হয়?', 'mcq', '["ধ্রুব থাকে","$a \\propto t$","$a \\propto t^2$","$a \\propto \\frac{1}{t}$"]'::jsonb, '$a \propto t$', 1.00, '$s = kt^3 \implies v = 3kt^2 \implies a = 6kt$, অর্থাৎ $a \propto t$।'),
    ('একটি কণার বেগ $v = \sqrt{16 + 4x}$ হলে এর ত্বরণ কত?', 'mcq', '["$2\\text{ m s}^{-2}$","$4\\text{ m s}^{-2}$","$8\\text{ m s}^{-2}$","$16\\text{ m s}^{-2}$"]'::jsonb, '$2\text{ m s}^{-2}$', 1.00, '$v^2 = 16 + 4x$-কে $v^2 = u^2 + 2ax$ এর সাথে তুলনা করে $2a = 4 \implies a = 2\text{ m s}^{-2}$।'),
    ('কোনো বস্তু $4\text{ m}$ ব্যাসার্ধের বৃত্তের অর্ধেক পরিধি অতিক্রম করলে এর সরণ ও দূরত্বের অনুপাত কত?', 'mcq', '["$2 : \\pi$","$\\pi : 2$","$1 : \\pi$","$4 : \\pi$"]'::jsonb, '$2 : \pi$', 1.00, 'সরণ $= 2r$, দূরত্ব $= \pi r$; অনুপাত $2r : \pi r = 2 : \pi$।'),
    ('নিচের কোনটি একমাত্রিক গতির উদাহরণ?', 'mcq', '["প্রাসের গতি","সোজা রেললাইনে ট্রেনের গতি","পৃথিবীর ঘূর্ণন","পাখির উড্ডয়ন"]'::jsonb, 'সোজা রেললাইনে ট্রেনের গতি', 1.00, 'একটি সরলরেখা বরাবর গতিকে একমাত্রিক গতি বলে।'),
    ('ত্রিমাত্রিক গতির উদাহরণ কোনটি?', 'mcq', '["সরল দোলকের গতি","মুক্ত আকাশে পাখির উড্ডয়ন","মেঝেতে পিঁপড়ার চলাচল","সোজা রাস্তায় গাড়ির গতি"]'::jsonb, 'মুক্ত আকাশে পাখির উড্ডয়ন', 1.00, 'তিনটি স্থানাঙ্ক অক্ষ বরাবর অবস্থান পরিবর্তিত হলে তাকে ত্রিমাত্রিক গতি বলে।'),
    ('গড় বেগের মান কখন গড় দ্রুতির সমান হয়?', 'mcq', '["বৃত্তাকার পথে ঘুরলে","বস্তু সরলরেখায় একই দিকে চললে","বস্তু ফিরে আসলে","কখনোই না"]'::jsonb, 'বস্তু সরলরেখায় একই দিকে চললে', 1.00, 'সরলরেখায় একই দিকে চললে সরণ ও দূরত্ব সমান হয় বলে গড় বেগ ও গড় দ্রুতি সমান হয়।'),
    ('একটি বস্তুর $v-t$ গ্রাফ মূলবিন্দুগামী সরলরেখা হলে কী বোঝা যায়?', 'mcq', '["আদিবেগ শূন্য এবং ত্বরণ ধ্রুব","বস্তু স্থির","বস্তু সমবেগে চলছে","ত্বরণ ক্রমশ বাড়ছে"]'::jsonb, 'আদিবেগ শূন্য এবং ত্বরণ ধ্রুব', 1.00, '$v = at$ সমীকরণটি মূলবিন্দুগামী সরলরেখা, যেখানে $u=0$ এবং $a$ ধ্রুবক।'),
    ('সময়-বেগ লেখচিত্র ঋণাত্মক ঢালবিশিষ্ট সরলরেখা হলে বস্তুটি কী ধরনের গতিতে চলছে?', 'mcq', '["সমত্বরণ","সমমন্দন","সমবেগ","স্থির অবস্থা"]'::jsonb, 'সমমন্দন', 1.00, 'ঋণাত্মক ঢাল নির্দেশ করে যে বেগ সমহারে কমছে, অর্থাৎ বস্তুটি সমমন্দনে চলছে।'),
    ('কোনো বস্তুর তাৎক্ষণিক ত্বরণ $a$ কী?', 'mcq', '["$\\frac{\\Delta v}{\\Delta t}$","$\\frac{dv}{dt}$","$\\frac{ds}{dt}$","$v \\cdot t$"]'::jsonb, '$\frac{dv}{dt}$', 1.00, 'সময়ের সাপেক্ষে বেগের প্রথম অন্তরজ $\frac{dv}{dt}$ হলো তাৎক্ষণিক ত্বরণ।'),
    ('কোনো কণা $t=0$ থেকে $t=4\text{ s}$ পর্যন্ত $v = 3t^2\text{ m/s}$ বেগে চললে অতিক্রান্ত সরণ কত?', 'mcq', '["$16\\text{ m}$","$64\\text{ m}$","$48\\text{ m}$","$32\\text{ m}$"]'::jsonb, '$64\text{ m}$', 1.00, '$s = \int_0^4 3t^2\,dt = [t^3]_0^4 = 64\text{ m}$।'),
    ('সরলরেখায় গতিশীল কোনো বস্তুর ত্বরণ $a = 2t$ এবং $t=0$ তে $u=0$ হলে $t=3\text{ s}$ সময়ে বেগ কত?', 'mcq', '["$6\\text{ m/s}$","$9\\text{ m/s}$","$18\\text{ m/s}$","$3\\text{ m/s}$"]'::jsonb, '$9\text{ m/s}$', 1.00, '$v = \int_0^3 2t\,dt = [t^2]_0^3 = 9\text{ m/s}$।'),
    ('কোনো বস্তু $A$ থেকে $B$ বিন্দুতে $10\text{ m/s}$ বেগে গিয়ে $20\text{ m/s}$ বেগে $A$ বিন্দুতে ফিরে এলে গড় বেগ কত?', 'mcq', '["$15\\text{ m/s}$","$13.33\\text{ m/s}$","$0\\text{ m/s}$","$10\\text{ m/s}$"]'::jsonb, '$0\text{ m/s}$', 1.00, 'আদি ও শেষ বিন্দু একই হওয়ায় মোট সরণ $0$, তাই গড় বেগ $0\text{ m/s}$।'),
    ('একই প্রশ্নে ($10\text{ m/s}$ বেগে গিয়ে $20\text{ m/s}$ বেগে ফিরে এলে) গড় দ্রুতি কত?', 'mcq', '["$0\\text{ m/s}$","$15\\text{ m/s}$","$13.33\\text{ m/s}$","$12\\text{ m/s}$"]'::jsonb, '$13.33\text{ m/s}$', 1.00, 'গড় দ্রুতি $= \frac{2 \times 10 \times 20}{10+20} = \frac{400}{30} \approx 13.33\text{ m/s}$।'),
    ('জার্ক (Jerk) কী?', 'mcq', '["বেগের পরিবর্তনের হার","ত্বরণের পরিবর্তনের হার","সরণের পরিবর্তনের হার","বলের পরিবর্তনের হার"]'::jsonb, 'ত্বরণের পরিবর্তনের হার', 1.00, 'সময়ের সাপেক্ষে ত্বরণের পরিবর্তনের হার $\frac{da}{dt}$-কে জার্ক বলে।'),
    ('যদি কোনো কণার অবস্থান $x = a \sin(\omega t)$ হয়, তবে $t=0$ সময়ে এর বেগ কত?', 'mcq', '["$0$","$a\\omega$","$-a\\omega$","$a\\omega^2$"]'::jsonb, '$a\omega$', 1.00, '$v = \frac{dx}{dt} = a\omega \cos(\omega t)$; $t=0$ বসালে $v = a\omega \cos 0 = a\omega$।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: গতিবিদ্যা সেট ০২ - টপিকভিত্তিক (২য় অংশ)
-- Subject: পদার্থবিজ্ঞান ১ম পত্র | Chapter: গতিবিদ্যা | Questions: 50
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'গতিবিদ্যা সেট ০২ - টপিকভিত্তিক (২য় অংশ)', 'পদার্থবিজ্ঞান ১ম পত্র', 'গতিবিদ্যা', 50.00,
        'পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('স্থিরাবস্থা থেকে সমত্বরণে চলমান বস্তুর ১ সেকেন্ড, ২ সেকেন্ড ও ৩ সেকেন্ডে মোট অতিক্রান্ত দূরত্বের অনুপাত কত?', 'mcq', '["$1 : 3 : 5$","$1 : 4 : 9$","$1 : 2 : 3$","$1 : 2 : 4$"]'::jsonb, '$1 : 4 : 9$', 1.00, '$s = \frac{1}{2}at^2 \implies s \propto t^2$, তাই অনুপাত $1^2 : 2^2 : 3^2 = 1 : 4 : 9$।'),
    ('একটি গাড়ি $20\text{ m/s}$ বেগে চলছিল। ব্রেক চেপে $5\text{ s}$-এ থামানো হলে অতিক্রান্ত দূরত্ব কত?', 'mcq', '["$100\\text{ m}$","$50\\text{ m}$","$25\\text{ m}$","$40\\text{ m}$"]'::jsonb, '$50\text{ m}$', 1.00, '$s = \frac{u+v}{2}t = \frac{20+0}{2}\times 5 = 50\text{ m}$।'),
    ('স্থিরাবস্থা থেকে সমত্বরণে চলমান কোনো বস্তুর $t$ তম সেকেন্ডে অতিক্রান্ত দূরত্বের সূত্র কোনটি?', 'mcq', '["$s_t = \\frac{1}{2}at^2$","$s_t = \\frac{1}{2}a(2t-1)$","$s_t = a(2t-1)$","$s_t = \\frac{1}{2}a(t-1)^2$"]'::jsonb, '$s_t = \frac{1}{2}a(2t-1)$', 1.00, '$s_t = u + \frac{1}{2}a(2t-1)$; স্থিরাবস্থায় $u=0$ হলে $s_t = \frac{1}{2}a(2t-1)$।'),
    ('একটি বস্তু স্থিরাবস্থা থেকে $4\text{ m s}^{-2}$ সমত্বরণে চললে $5$-তম সেকেন্ডে কত দূরত্ব অতিক্রম করবে?', 'mcq', '["$18\\text{ m}$","$50\\text{ m}$","$20\\text{ m}$","$36\\text{ m}$"]'::jsonb, '$18\text{ m}$', 1.00, '$s_5 = 0 + \frac{1}{2} \times 4 \times (2\times 5 - 1) = 2 \times 9 = 18\text{ m}$।'),
    ('স্থিরাবস্থা থেকে সমত্বরণে চলমান বস্তুর ১ম, ২য় ও ৩য় সেকেন্ডে অতিক্রান্ত দূরত্বের অনুপাত কত?', 'mcq', '["$1 : 2 : 3$","$1 : 4 : 9$","$1 : 3 : 5$","$1 : 8 : 27$"]'::jsonb, '$1 : 3 : 5$', 1.00, '$s_n \propto (2n-1)$, তাই অনুপাত $(2\cdot 1-1):(2\cdot 2-1):(2\cdot 3-1) = 1:3:5$।'),
    ('একটি বুলেট একটি তক্তা ভেদ করতে বেগের অর্ধেক হারায়। বুলেটটি আরও কতটি একই পুরুত্বের তক্তা ভেদ করতে পারবে?', 'mcq', '["$1$ টি","$\\frac{1}{3}$ টি","$2$ টি","$3$ টি"]'::jsonb, '$\frac{1}{3}$ টি', 1.00, '$v^2 = u^2 - 2ax$; বেগ অর্ধেক হলে $\frac{3}{4}u^2$ শক্তি ব্যয় হয়, বাকি $\frac{1}{4}u^2$ দিয়ে আরও $\frac{1}{3}$ টি তক্তা ভেদ করবে।'),
    ('একটি গাড়ি $u$ বেগে চলার সময় ব্রেক কষলে $s$ দূরত্ব গিয়ে থামে। বেগ দ্বিগুণ ($2u$) করলে একই মন্দনে কত দূরত্ব গিয়ে থামবে?', 'mcq', '["$2s$","$4s$","$8s$","$\\frac{s}{2}$"]'::jsonb, '$4s$', 1.00, '$s = \frac{u^2}{2a} \implies s \propto u^2$, তাই বেগ দ্বিগুণ করলে থামার দূরত্ব $4$ গুণ ($4s$) হবে।'),
    ('একটি বস্তু $u$ আদিবেগে ও $a$ সমত্বরণে চললে $t$ সময়ে শেষ বেগ $v$ হলে কোন সমীকরণটি সঠিক?', 'mcq', '["$v^2 = u^2 + at$","$v = u + 2as$","$v^2 = u^2 + 2as$","$s = vt + \\frac{1}{2}at^2$"]'::jsonb, '$v^2 = u^2 + 2as$', 1.00, 'সমত্বরণে গতির তৃতীয় সমীকরণ হলো $v^2 = u^2 + 2as$।'),
    ('বিনা বাধায় পড়ন্ত বস্তুর ক্ষেত্রে গ্যালিলিওর প্রথম সূত্র কোনটি?', 'mcq', '["$v \\propto t$","$h \\propto t^2$","সমান সময়ে সব বস্তু সমান পথ অতিক্রম করে","$v \\propto \\sqrt{h}$"]'::jsonb, 'সমান সময়ে সব বস্তু সমান পথ অতিক্রম করে', 1.00, 'গ্যালিলিওর ১ম সূত্র: স্থির অবস্থান থেকে বিনা বাধায় পড়ন্ত সকল বস্তু সমান সময়ে সমান দূরত্ব অতিক্রম করে।'),
    ('বিনা বাধায় পড়ন্ত বস্তুর বেগ সময়ের সাথে কীভাবে পরিবর্তিত হয়?', 'mcq', '["$v \\propto t^2$","$v \\propto t$","$v \\propto \\sqrt{t}$","$v \\propto \\frac{1}{t}$"]'::jsonb, '$v \propto t$', 1.00, 'গ্যালিলিওর ২য় সূত্র: $v = gt$, অর্থাৎ $v \propto t$।'),
    ('বিনা বাধায় পড়ন্ত বস্তুর অতিক্রান্ত দূরত্ব সময়ের সাথে কীভাবে সম্পর্কিত?', 'mcq', '["$h \\propto t$","$h \\propto t^2$","$h \\propto \\frac{1}{t^2}$","$h \\propto \\sqrt{t}$"]'::jsonb, '$h \propto t^2$', 1.00, 'গ্যালিলিওর ৩য় সূত্র: $h = \frac{1}{2}gt^2$, অর্থাৎ $h \propto t^2$।'),
    ('$49\text{ m}$ উচ্চতা থেকে একটি পাথর মুক্তভাবে ছেড়ে দিলে ভূমিতে পৌঁছাতে কত সময় লাগবে? ($g = 9.8\text{ m s}^{-2}$)', 'mcq', '["$2.5\\text{ s}$","$3.16\\text{ s}$","$5\\text{ s}$","$10\\text{ s}$"]'::jsonb, '$3.16\text{ s}$', 1.00, '$t = \sqrt{\frac{2h}{g}} = \sqrt{\frac{98}{9.8}} = \sqrt{10} \approx 3.16\text{ s}$।'),
    ('$19.6\text{ m}$ উচ্চতা থেকে একটি বস্তু ছেড়ে দিলে ভূমিতে আঘাত করার পূর্ব মুহূর্তে বেগ কত হবে?', 'mcq', '["$9.8\\text{ m/s}$","$19.6\\text{ m/s}$","$39.2\\text{ m/s}$","$4.9\\text{ m/s}$"]'::jsonb, '$19.6\text{ m/s}$', 1.00, '$v = \sqrt{2gh} = \sqrt{2 \times 9.8 \times 19.6} = 19.6\text{ m/s}$।'),
    ('একটি বস্তুকে খাড়া উপরের দিকে $19.6\text{ m/s}$ বেগে নিক্ষেপ করলে সর্বোচ্চ কত উচ্চতায় উঠবে?', 'mcq', '["$9.8\\text{ m}$","$19.6\\text{ m}$","$39.2\\text{ m}$","$4.9\\text{ m}$"]'::jsonb, '$19.6\text{ m}$', 1.00, '$H = \frac{u^2}{2g} = \frac{19.6^2}{2 \times 9.8} = 19.6\text{ m}$।'),
    ('একটি বস্তুকে $29.4\text{ m/s}$ বেগে খাড়া উপরের দিকে নিক্ষেপ করলে কতক্ষণ পর এটি হাতে ফিরে আসবে?', 'mcq', '["$3\\text{ s}$","$6\\text{ s}$","$9\\text{ s}$","$1.5\\text{ s}$"]'::jsonb, '$6\text{ s}$', 1.00, 'বিচরণকাল $T = \frac{2u}{g} = \frac{2 \times 29.4}{9.8} = 6\text{ s}$।'),
    ('খাড়া উপরের দিকে নিক্ষিপ্ত বস্তুর সর্বোচ্চ উচ্চতায় বেগ ও ত্বরণ কত?', 'mcq', '["বেগ শূন্য, ত্বরণ শূন্য","বেগ শূন্য, ত্বরণ $g$ নিচের দিকে","বেগ $g$, ত্বরণ শূন্য","উভয়ই অসীম"]'::jsonb, 'বেগ শূন্য, ত্বরণ $g$ নিচের দিকে', 1.00, 'সর্বোচ্চ বিন্দুতে তাৎক্ষণিক বেগ $0$, কিন্তু অভিকর্ষজ ত্বরণ $g$ সর্বদা নিচের দিকে ক্রিয়া করে।'),
    ('একটি বস্তুকে $u$ বেগে খাড়া উপরে নিক্ষেপ করলে অর্ধেক সর্বোচ্চ উচ্চতায় এর বেগ কত হবে?', 'mcq', '["$\\frac{u}{2}$","$\\frac{u}{\\sqrt{2}}$","$\\frac{u}{4}$","$\\frac{\\sqrt{3}u}{2}$"]'::jsonb, '$\frac{u}{\sqrt{2}}$', 1.00, '$v^2 = u^2 - 2g\left(\frac{H}{2}\right) = u^2 - g\frac{u^2}{2g} = \frac{u^2}{2} \implies v = \frac{u}{\sqrt{2}}$।'),
    ('একটি পাথরকে মুক্তভাবে ছেড়ে দিলে পতনের শেষ সেকেন্ডে এটি মোট উচ্চতার $\frac{9}{25}$ অংশ অতিক্রম করে। মোট উচ্চতা কত? ($g=9.8\text{ m s}^{-2}$)', 'mcq', '["$122.5\\text{ m}$","$100\\text{ m}$","$78.4\\text{ m}$","$196\\text{ m}$"]'::jsonb, '$122.5\text{ m}$', 1.00, 'ধরি মোট সময় $n$; $\frac{2n-1}{n^2} = \frac{9}{25} \implies n=5\text{ s}$; $H = \frac{1}{2}\times 9.8 \times 25 = 122.5\text{ m}$।'),
    ('কোনো টাওয়ারের শীর্ষ থেকে একটি পাথর ছেড়ে দেওয়ার $2\text{ s}$ পর দ্বিতীয় একটি পাথর ছেড়ে দেওয়া হলো। ২য় পাথর ছাড়ার $3\text{ s}$ পর তাদের মধ্যবর্তী দূরত্ব কত? ($g = 10\text{ m s}^{-2}$)', 'mcq', '["$80\\text{ m}$","$45\\text{ m}$","$125\\text{ m}$","$35\\text{ m}$"]'::jsonb, '$80\text{ m}$', 1.00, '১ম পাথর চলে $5\text{ s}$: $h_1 = 5\times 25 = 125\text{ m}$; ২য় পাথর চলে $3\text{ s}$: $h_2 = 5\times 9 = 45\text{ m}$; ব্যবধান $80\text{ m}$।'),
    ('একটি বেলুন $5\text{ m/s}$ সমবেগে উপরে উঠছে। $100\text{ m}$ উচ্চতায় থাকা অবস্থায় তা থেকে একটি পাথর ছেড়ে দেওয়া হলো। পাথরটির আদি বেগ কত?', 'mcq', '["$0\\text{ m/s}$","$5\\text{ m/s}$ উপরের দিকে","$5\\text{ m/s}$ নিচের দিকে","$10\\text{ m/s}$ উপরের দিকে"]'::jsonb, '$5\text{ m/s}$ উপরের দিকে', 1.00, 'গতি জড়তার কারণে পাথরটি ছাড়ার মুহূর্তে বেলুনের বেগ অর্থাৎ $5\text{ m/s}$ উপরের দিকে প্রাপ্ত হয়।'),
    ('একটি বস্তুকে খাড়া উপরের দিকে নিক্ষেপ করলে এর বেগ-সময় ($v-t$) লেখচিত্র কেমন হবে?', 'mcq', '["মূলবিন্দুগামী সরলরেখা","ঋণাত্মক ঢালবিশিষ্ট সরলরেখা","ধনাত্মক ঢালবিশিষ্ট পরাবৃত্ত","সময় অক্ষের সমান্তরাল"]'::jsonb, 'ঋণাত্মক ঢালবিশিষ্ট সরলরেখা', 1.00, '$v = u - gt$, যার ঢাল $-g$ (ঋণাত্মক), তাই এটি ঋণাত্মক ঢালবিশিষ্ট সরলরেখা।'),
    ('ভূপৃষ্ঠ থেকে $u$ বেগে খাড়া উপরে নিক্ষিপ্ত বস্তুর সর্বোচ্চ উচ্চতা $H$ এবং বিচরণকাল $T$ হলে এদের সম্পর্ক কী?', 'mcq', '["$H = \\frac{1}{8}gT^2$","$H = \\frac{1}{2}gT^2$","$H = \\frac{1}{4}gT^2$","$H = gT^2$"]'::jsonb, '$H = \frac{1}{8}gT^2$', 1.00, '$T = \frac{2u}{g} \implies u = \frac{gT}{2}$; সুতরাং $H = \frac{u^2}{2g} = \frac{gT^2}{8}$।'),
    ('দুটি বস্তু $A$ ও $B$ একই সরলরেখায় যথাক্রমে $10\text{ m/s}$ ও $4\text{ m/s}$ বেগে একই দিকে চলছে। $B$-এর সাপেক্ষে $A$-এর আপেক্ষিক বেগ কত?', 'mcq', '["$14\\text{ m/s}$","$6\\text{ m/s}$","$-6\\text{ m/s}$","$40\\text{ m/s}$"]'::jsonb, '$6\text{ m/s}$', 1.00, '$v_{AB} = v_A - v_B = 10 - 4 = 6\text{ m/s}$।'),
    ('দুটি ট্রেন $60\text{ km/h}$ এবং $40\text{ km/h}$ বেগে বিপরীত দিক থেকে পরস্পরের দিকে আসছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত?', 'mcq', '["$20\\text{ km/h}$","$100\\text{ km/h}$","$50\\text{ km/h}$","$120\\text{ km/h}$"]'::jsonb, '$100\text{ km/h}$', 1.00, 'বিপরীত দিকে চললে আপেক্ষিক বেগ যোগ হয়: $v_{rel} = 60 + 40 = 100\text{ km/h}$।'),
    ('নদীর স্রোতের বেগ $u$ এবং নৌকার বেগ $v$ ($v > u$)। সর্বনিম্ন সময়ে নদী পার হতে নৌকাকে স্রোতের সাথে কত কোণে চালাতে হবে?', 'mcq', '["$0^\\circ$","$45^\\circ$","$90^\\circ$","$120^\\circ$"]'::jsonb, '$90^\circ$', 1.00, 'সর্বনিম্ন সময়ে নদী পার হতে স্রোতের সাথে লম্বভাবে অর্থাৎ $90^\circ$ কোণে নৌকা চালাতে হয়।'),
    ('$d$ প্রস্থের একটি নদী সর্বনিম্ন সময়ে পার হতে কত সময় লাগবে যদি স্রোতের বেগ $u$ ও নৌকার বেগ $v$ হয়?', 'mcq', '["$\\frac{d}{\\sqrt{v^2-u^2}}$","$\\frac{d}{v}$","$\\frac{d}{v+u}$","$\\frac{d}{v-u}$"]'::jsonb, '$\frac{d}{v}$', 1.00, 'স্রোতের সাথে $90^\circ$ কোণে চালালে লম্ব উপাংশ $v \sin 90^\circ = v$, তাই ন্যূনতম সময় $t_{min} = \frac{d}{v}$।'),
    ('স্রোতের বেগ $3\text{ km/h}$ এবং নৌকার বেগ $5\text{ km/h}$। ঠিক অপর পাড়ে (সর্বনিম্ন পথে) পৌঁছাতে নৌকাকে স্রোতের সাথে কত কোণে চালাতে হবে?', 'mcq', '["$90^\\circ$","$\\cos^{-1}\\left(-\\frac{3}{5}\\right)$","$\\sin^{-1}\\left(\\frac{3}{5}\\right)$","$120^\\circ$"]'::jsonb, '$\cos^{-1}\left(-\frac{3}{5}\right)$', 1.00, 'ন্যূনতম পথে পৌঁছাতে $u + v \cos\alpha = 0 \implies \cos\alpha = -\frac{u}{v} = -\frac{3}{5}$।'),
    ('স্রোতের বেগ $4\text{ m/s}$ এবং সাঁতারুর বেগ $8\text{ m/s}$। ঠিক অপর পাড়ে পৌঁছাতে স্রোতের সাথে কত কোণে সাঁতার কাটতে হবে?', 'mcq', '["$90^\\circ$","$120^\\circ$","$135^\\circ$","$150^\\circ$"]'::jsonb, '$120^\circ$', 1.00, '$\cos\alpha = -\frac{4}{8} = -\frac{1}{2} \implies \alpha = 120^\circ$।'),
    ('$100\text{ m}$ চওড়া নদীতে স্রোতের বেগ $3\text{ m/s}$ এবং নৌকার বেগ $5\text{ m/s}$। ন্যূনতম পথে নদী পার হতে কত সময় লাগবে?', 'mcq', '["$20\\text{ s}$","$25\\text{ s}$","$33.3\\text{ s}$","$12.5\\text{ s}$"]'::jsonb, '$25\text{ s}$', 1.00, 'লব্ধি বেগ $w = \sqrt{5^2-3^2} = 4\text{ m/s}$; সময় $t = \frac{100}{4} = 25\text{ s}$।'),
    ('নদীতে স্রোতের বেগ $u$ এবং নৌকার বেগ $v$ হলে কোন শর্তে নৌকা ঠিক বিপরীত বিন্দুতে পৌঁছাতে পারবে?', 'mcq', '["$u > v$","$v > u$","$u = v$","$v = \\frac{u}{2}$"]'::jsonb, '$v > u$', 1.00, 'স্রোতের বিপরীত উপাংশ স্রোতকে প্রশমিত করতে অবশ্যই নৌকার বেগ স্রোতের বেগের চেয়ে বেশি ($v > u$) হতে হবে।'),
    ('বৃষ্টির ফোঁটা $10\text{ m/s}$ বেগে খাড়া নিচে পড়ছে। বাতাস না থাকলে একজন লোক $10\text{ m/s}$ বেগে পূর্ব দিকে হাঁটলে ছাতা কোন দিকে ধরতে হবে?', 'mcq', '["খাড়া উপরের দিকে","উল্লম্বের সাথে $45^\\circ$ কোণে পূর্ব দিকে","উল্লম্বের সাথে $45^\\circ$ কোণে পশ্চিম দিকে","অনুভূমিক বরাবর"]'::jsonb, 'উল্লম্বের সাথে $45^\circ$ কোণে পূর্ব দিকে', 1.00, '$\tan\theta = \frac{v_m}{v_r} = \frac{10}{10} = 1 \implies \theta = 45^\circ$ গতিশীল দিক অর্থাৎ পূর্ব দিকে হেলিয়ে ধরতে হবে।'),
    ('বৃষ্টি খাড়া নিচে পড়ছে। এক ব্যক্তি সাইকেলে চলার সময় দেখল বৃষ্টি উল্লম্বের সাথে $30^\circ$ কোণে পড়ছে। ব্যক্তির বেগ $v_m$ ও বৃষ্টির বেগ $v_r$ এর অনুপাত কত?', 'mcq', '["$1 : \\sqrt{3}$","$\\sqrt{3} : 1$","$1 : 2$","$2 : 1$"]'::jsonb, '$1 : \sqrt{3}$', 1.00, '$\tan 30^\circ = \frac{v_m}{v_r} = \frac{1}{\sqrt{3}}$।'),
    ('দুটি গাড়ি একই বিন্দু থেকে $90^\circ$ কোণে যথাক্রমে $30\text{ km/h}$ ও $40\text{ km/h}$ বেগে যাত্রা শুরু করলে তাদের আপেক্ষিক বেগের মান কত?', 'mcq', '["$70\\text{ km/h}$","$10\\text{ km/h}$","$50\\text{ km/h}$","$25\\text{ km/h}$"]'::jsonb, '$50\text{ km/h}$', 1.00, '$\vec{v}_{rel} = \vec{v}_1 - \vec{v}_2$, যেহেতু কোণ $90^\circ$, মান $= \sqrt{30^2+40^2} = 50\text{ km/h}$।'),
    ('একটি বস্তু $10\text{ m/s}$ বেগে পূর্ব দিকে চলছে। একই সময় অন্য একটি বস্তু $10\text{ m/s}$ বেগে উত্তর দিকে চলছে। এদের আপেক্ষিক বেগ কত?', 'mcq', '["$0$","$20\\text{ m/s}$","$10\\sqrt{2}\\text{ m/s}$","$10\\text{ m/s}$"]'::jsonb, '$10\sqrt{2}\text{ m/s}$', 1.00, 'বেগ দুটি পরস্পর লম্ব হওয়ায় আপেক্ষিক বেগ $= \sqrt{10^2+10^2} = 10\sqrt{2}\text{ m/s}$।'),
    ('একটি গাড়ি স্থিরাবস্থা থেকে যাত্রা শুরু করে প্রথম $10\text{ s}$-এ $100\text{ m}$ যায়। পরবর্তী $10\text{ s}$-এ গাড়িটি কত দূরত্ব যাবে?', 'mcq', '["$100\\text{ m}$","$200\\text{ m}$","$300\\text{ m}$","$400\\text{ m}$"]'::jsonb, '$300\text{ m}$', 1.00, 'প্রথম $10\text{ s}$ ও দ্বিতীয় $10\text{ s}$-এর দূরত্বের অনুপাত $1:3$, তাই পরবর্তী $10\text{ s}$-এ $3 \times 100 = 300\text{ m}$ যাবে।'),
    ('সমত্বরণে চলমান কোনো বস্তুর $t$ তম সেকেন্ডে ও $(t+1)$ তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত?', 'mcq', '["$a$","$\\frac{a}{2}$","$2a$","$at$"]'::jsonb, '$a$', 1.00, '$s_{t+1} - s_t = [u + \frac{1}{2}a(2t+1)] - [u + \frac{1}{2}a(2t-1)] = a$।'),
    ('কোনো বস্তুকে খাড়া উপরে নিক্ষেপ করা হলে এবং ওপর থেকে আরেকটি বস্তু একই সাথে ছেড়ে দিলে কখন তারা মিলিত হবে যদি দূরত্ব $h$ ও নিক্ষেপ বেগ $u$ হয়?', 'mcq', '["$t = \\frac{h}{u}$","$t = \\frac{2h}{u}$","$t = \\frac{u}{h}$","$t = \\sqrt{\\frac{2h}{g}}$"]'::jsonb, '$t = \frac{h}{u}$', 1.00, 'আপেক্ষিক ত্বরণ $a_{rel} = g - g = 0$, আপেক্ষিক বেগ $u$, তাই মিলিত হওয়ার সময় $t = \frac{h}{u}$।'),
    ('একটি লিফট $a$ ত্বরণে উপরে উঠছে। লিফটের ভেতর থেকে একটি বল ছেড়ে দিলে বলটির আপেক্ষিক ত্বরণ কত হবে?', 'mcq', '["$g$","$g - a$","$g + a$","$a$"]'::jsonb, '$g + a$', 1.00, 'লিফটের সাপেক্ষে বলের নিম্নমুখী কার্যকর ত্বরণ $g_{eff} = g + a$।'),
    ('একটি লিফট $g$ ত্বরণে নিচে নামতে থাকলে (দড়ি ছিঁড়ে গেলে) ভেতরের কোনো বস্তুর ওজন কত হবে?', 'mcq', '["দ্বিগুণ","অর্ধেক","শূন্য","অপরিবর্তিত"]'::jsonb, 'শূন্য', 1.00, 'কার্যকর ত্বরণ $g - g = 0$, তাই বস্তু ওজনহীনতা অনুভব করবে।'),
    ('একটি ট্রেন স্থিরাবস্থা থেকে $2\text{ m s}^{-2}$ ত্বরণে চলতে শুরু করার মুহূর্তে তার থেকে $9\text{ m}$ পেছনে থাকা একজন যাত্রী $6\text{ m/s}$ সমবেগে দৌড়ে ট্রেনটি ধরতে চাইল। কত সময় পর সে ট্রেনটি ধরতে পারবে?', 'mcq', '["$2\\text{ s}$","$3\\text{ s}$","$4\\text{ s}$","$5\\text{ s}$"]'::jsonb, '$3\text{ s}$', 1.00, '$6t = 9 + \frac{1}{2}(2)t^2 \implies t^2 - 6t + 9 = 0 \implies (t-3)^2 = 0 \implies t = 3\text{ s}$।'),
    ('একটি বস্তু প্রথম $2\text{ s}$-এ $200\text{ cm}$ এবং পরবর্তী $4\text{ s}$-এ $220\text{ cm}$ দূরত্ব অতিক্রম করে। $7\text{ s}$ শেষে বেগ কত?', 'mcq', '["$10\\text{ cm/s}$","$15\\text{ cm/s}$","$20\\text{ cm/s}$","$5\\text{ cm/s}$"]'::jsonb, '$10\text{ cm/s}$', 1.00, '$2u + 2a = 200$ ও $6u + 18a = 420$ সমাধান করে $u=115, a=-15$; $v = 115 - 15\times 7 = 10\text{ cm/s}$।'),
    ('কোনো বস্তুর আদিবেগ $u$ এবং শেষবেগ $v$ হলে সমত্বরণে চলার ক্ষেত্রে গড় বেগ কত?', 'mcq', '["$\\sqrt{uv}$","$\\frac{u+v}{2}$","$\\frac{2uv}{u+v}$","$v - u$"]'::jsonb, '$\frac{u+v}{2}$', 1.00, 'সমত্বরণে গতির ক্ষেত্রে গড় বেগ আদি ও শেষ বেগের গাণিতিক গড় $\frac{u+v}{2}$।'),
    ('নদী পারাপারে স্রোতের বেগ $u$ ও নৌকার বেগ $v$ হলে, যদি নৌকা স্রোতের সাথে $\alpha$ কোণে চলে, তবে নদীর প্রস্থ $d$ পার হতে কত সময় লাগবে?', 'mcq', '["$\\frac{d}{v\\cos\\alpha}$","$\\frac{d}{v\\sin\\alpha}$","$\\frac{d}{u+v\\cos\\alpha}$","$\\frac{d}{v}$"]'::jsonb, '$\frac{d}{v\sin\alpha}$', 1.00, 'নদীর আড়াআড়ি বেগের উপাংশ $v\sin\alpha$, তাই সময় $t = \frac{d}{v\sin\alpha}$।'),
    ('সর্বনিম্ন সময়ে নদী পার হওয়ার সময় নৌকাটির অনুভূমিক সরণ (Drift) কত হয়?', 'mcq', '["$0$","$u \\times \\frac{d}{v}$","$v \\times \\frac{d}{u}$","$d$"]'::jsonb, '$u \times \frac{d}{v}$', 1.00, 'সময় $t = \frac{d}{v}$, এই সময়ে স্রোতের দিকে সরণ $= u \cdot t = \frac{ud}{v}$।'),
    ('বৃষ্টির ফোঁটার বেগ $6\text{ m/s}$ খাড়া নিচে এবং বাতাস বইছে $8\text{ m/s}$ বেগে পূর্ব থেকে পশ্চিমে। স্থির দর্শকের কাছে বৃষ্টির লব্ধি বেগ কত?', 'mcq', '["$14\\text{ m/s}$","$2\\text{ m/s}$","$10\\text{ m/s}$","$48\\text{ m/s}$"]'::jsonb, '$10\text{ m/s}$', 1.00, 'বৃষ্টি ও বাতাস পরস্পর লম্ব হওয়ায় লব্ধি বেগ $= \sqrt{6^2 + 8^2} = 10\text{ m/s}$।'),
    ('একটি পাথরকে $14.7\text{ m/s}$ বেগে খাড়া উপরের দিকে ছুড়ে দিলে $2\text{ s}$ পর এর বেগ কত হবে? ($g = 9.8\text{ m s}^{-2}$)', 'mcq', '["$4.9\\text{ m/s}$ উপরের দিকে","$4.9\\text{ m/s}$ নিচের দিকে","$19.6\\text{ m/s}$ নিচের দিকে","$0\\text{ m/s}$"]'::jsonb, '$4.9\text{ m/s}$ নিচের দিকে', 1.00, '$v = 14.7 - 9.8 \times 2 = -4.9\text{ m/s}$, অর্থাৎ $4.9\text{ m/s}$ নিচের দিকে।'),
    ('পড়ন্ত বস্তুর ক্ষেত্রে $t$ সময়ে অতিক্রান্ত দূরত্ব $h$ এবং বেগ $v$ এর মধ্যে সঠিক সম্পর্ক কোনটি?', 'mcq', '["$v = \\sqrt{gh}$","$v = \\sqrt{2gh}$","$v = 2gh$","$v = \\frac{gh}{2}$"]'::jsonb, '$v = \sqrt{2gh}$', 1.00, '$v^2 = u^2 + 2gh$; $u=0$ হলে $v = \sqrt{2gh}$।'),
    ('একটি গাড়ি $10\text{ m/s}$ বেগে চলছে। $2\text{ m s}^{-2}$ ত্বরণে $11\text{ m}$ যাওয়ার পর বেগ কত হবে?', 'mcq', '["$12\\text{ m/s}$","$14\\text{ m/s}$","$16\\text{ m/s}$","$18\\text{ m/s}$"]'::jsonb, '$12\text{ m/s}$', 1.00, '$v^2 = 10^2 + 2 \times 2 \times 11 = 100 + 44 = 144 \implies v = 12\text{ m/s}$।'),
    ('কোনো গ্রহে অভিকর্ষজ ত্বরণ পৃথিবীর দ্বিগুণ হলে, একই বেগে খাড়া উপরের দিকে নিক্ষিপ্ত বস্তু পৃথিবীর তুলনায় কত গুণ উচ্চতায় উঠবে?', 'mcq', '["দ্বিগুণ","অর্ধেক","চারগুণ","সমান"]'::jsonb, 'অর্ধেক', 1.00, '$H = \frac{u^2}{2g} \implies H \propto \frac{1}{g}$, তাই $g$ দ্বিগুণ হলে উচ্চতা অর্ধেক হবে।'),
    ('দুটো বস্তু ভিন্ন উচ্চতা $h_1$ ও $h_2$ থেকে একই সাথে ছেড়ে দিলে ভূমিতে পৌঁছাতে সময়ের অনুপাত কত হবে?', 'mcq', '["$h_1 : h_2$","$h_1^2 : h_2^2$","$\\sqrt{h_1} : \\sqrt{h_2}$","$h_2 : h_1$"]'::jsonb, '$\sqrt{h_1} : \sqrt{h_2}$', 1.00, '$t = \sqrt{\frac{2h}{g}} \implies t \propto \sqrt{h}$, তাই অনুপাত $\sqrt{h_1} : \sqrt{h_2}$।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: গতিবিদ্যা সেট ০৩ - টপিকভিত্তিক (৩য় অংশ)
-- Subject: পদার্থবিজ্ঞান ১ম পত্র | Chapter: গতিবিদ্যা | Questions: 50
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'গতিবিদ্যা সেট ০৩ - টপিকভিত্তিক (৩য় অংশ)', 'পদার্থবিজ্ঞান ১ম পত্র', 'গতিবিদ্যা', 50.00,
        'পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('পূর্ববর্তী প্রশ্নে বোমাটি নিক্ষেপের বিন্দু থেকে অনুভূমিকভাবে কত দূরে গিয়ে পড়বে?', 'mcq', '["$500\\text{ m}$","$1000\\text{ m}$","$490\\text{ m}$","$100\\text{ m}$"]'::jsonb, '$1000\text{ m}$', 1.00, 'অনুভূমিক দূরত্ব $x = u \cdot t = 100 \times 10 = 1000\text{ m}$।'),
    ('প্রাসের গতিপথ (Trajectory) কেমন হয়?', 'mcq', '["বৃত্তাকার","পরাবৃত্তাকার (Parabolic)","উপবৃত্তাকার","সরলরৈখিক"]'::jsonb, 'পরাবৃত্তাকার (Parabolic)', 1.00, 'প্রাসের গতিপথের সমীকরণ $y = x\tan\theta_0 - \frac{gx^2}{2v_0^2\cos^2\theta_0}$, যা একটি পরাবৃত্ত (Parabola)।'),
    ('প্রাসের সর্বাধিক উচ্চতায় বেগের মান কত যদি আদি বেগ $v_0$ এবং নিক্ষেপণ কোণ $\theta_0$ হয়?', 'mcq', '["$0$","$v_0 \\sin\\theta_0$","$v_0 \\cos\\theta_0$","$v_0$"]'::jsonb, '$v_0 \cos\theta_0$', 1.00, 'সর্বাধিক উচ্চতায় উল্লম্ব উপাংশ শূন্য হয়, কেবল অনুভূমিক বেগ $v_0 \cos\theta_0$ থাকে।'),
    ('প্রাসের সর্বাধিক উচ্চতায় বেগ ও ত্বরণের মধ্যবর্তী কোণ কত?', 'mcq', '["$0^\\circ$","$45^\\circ$","$90^\\circ$","$180^\\circ$"]'::jsonb, '$90^\circ$', 1.00, 'সর্বাধিক উচ্চতায় বেগ অনুভূমিক এবং অভিকর্ষজ ত্বরণ $g$ খাড়া নিচের দিকে, তাই কোণ $90^\circ$।'),
    ('অনুভূমিকের সাথে $\theta_0$ কোণে $v_0$ বেগে নিক্ষিপ্ত প্রাসের বিচরণকালের (Time of flight) সূত্র কোনটি?', 'mcq', '["$\\frac{v_0\\sin\\theta_0}{g}$","$\\frac{2v_0\\sin\\theta_0}{g}$","$\\frac{v_0^2\\sin 2\\theta_0}{g}$","$\\frac{v_0^2\\sin^2\\theta_0}{2g}$"]'::jsonb, '$\frac{2v_0\sin\theta_0}{g}$', 1.00, 'প্রাসের বিচরণকাল $T = \frac{2v_0\sin\theta_0}{g}$।'),
    ('প্রাসের সর্বোচ্চ উচ্চতার (Maximum height) সমীকরণ কোনটি?', 'mcq', '["$H = \\frac{v_0^2\\sin^2\\theta_0}{g}$","$H = \\frac{v_0^2\\sin^2\\theta_0}{2g}$","$H = \\frac{v_0^2\\sin 2\\theta_0}{g}$","$H = \\frac{2v_0\\sin\\theta_0}{g}$"]'::jsonb, '$H = \frac{v_0^2\sin^2\theta_0}{2g}$', 1.00, 'সর্বোচ্চ উচ্চতায় উল্লম্ব বেগ শূন্য, তাই $H = \frac{v_0^2\sin^2\theta_0}{2g}$।'),
    ('প্রাসের অনুভূমিক পাল্লা (Horizontal Range) $R$-এর সমীকরণ কোনটি?', 'mcq', '["$R = \\frac{v_0^2\\sin 2\\theta_0}{g}$","$R = \\frac{v_0^2\\sin^2\\theta_0}{2g}$","$R = \\frac{2v_0^2\\sin\\theta_0}{g}$","$R = \\frac{v_0^2\\cos 2\\theta_0}{g}$"]'::jsonb, '$R = \frac{v_0^2\sin 2\theta_0}{g}$', 1.00, 'অনুভূমিক পাল্লা $R = v_0\cos\theta_0 \cdot T = \frac{v_0^2\sin 2\theta_0}{g}$।'),
    ('কোন নিক্ষেপণ কোণে প্রাসের অনুভূমিক পাল্লা সর্বাধিক হয়?', 'mcq', '["$30^\\circ$","$45^\\circ$","$60^\\circ$","$90^\\circ$"]'::jsonb, '$45^\circ$', 1.00, '$\sin 2\theta_0 = 1 \implies 2\theta_0 = 90^\circ \implies \theta_0 = 45^\circ$ কোণে পাল্লা সর্বাধিক হয়।'),
    ('একটি প্রাসকে $v_0$ বেগে নিক্ষেপ করলে সর্বাধিক অনুভূমিক পাল্লা $R_{max}$ কত?', 'mcq', '["$\\frac{v_0^2}{2g}$","$\\frac{v_0^2}{g}$","$\\frac{2v_0^2}{g}$","$\\frac{v_0^2}{4g}$"]'::jsonb, '$\frac{v_0^2}{g}$', 1.00, '$\theta_0 = 45^\circ$ হলে $\sin 90^\circ = 1$, তাই $R_{max} = \frac{v_0^2}{g}$।'),
    ('একই আদিবেগে দুটি প্রাসকে যথাক্রমে $30^\circ$ ও $60^\circ$ কোণে নিক্ষেপ করলে তাদের অনুভূমিক পাল্লার অনুপাত কত হবে?', 'mcq', '["$1 : 2$","$1 : 3$","$1 : 1$","$\\sqrt{3} : 1$"]'::jsonb, '$1 : 1$', 1.00, 'পূরক কোণ ($\theta$ ও $90^\circ-\theta$) এর জন্য অনুভূমিক পাল্লা সমান হয়, তাই অনুপাত $1:1$।'),
    ('সর্বাধিক পাল্লার ক্ষেত্রে ($45^\circ$ কোণে) অনুভূমিক পাল্লা $R$ এবং সর্বোচ্চ উচ্চতা $H$-এর মধ্যে সম্পর্ক কী?', 'mcq', '["$R = H$","$R = 2H$","$R = 4H$","$H = 4R$"]'::jsonb, '$R = 4H$', 1.00, '$R_{max} = \frac{v_0^2}{g}$ এবং $H = \frac{v_0^2\sin^2 45^\circ}{2g} = \frac{v_0^2}{4g}$, তাই $R = 4H$।'),
    ('কোন নিক্ষেপণ কোণের জন্য প্রাসের অনুভূমিক পাল্লা ও সর্বাধিক উচ্চতা সমান হয় ($R = H$)?', 'mcq', '["$\\tan^{-1}(2)$","$\\tan^{-1}(4)$","$45^\\circ$","$60^\\circ$"]'::jsonb, '$\tan^{-1}(4)$', 1.00, '$\frac{v_0^2\sin 2\theta}{g} = \frac{v_0^2\sin^2\theta}{2g} \implies 4\cos\theta = \sin\theta \implies \tan\theta = 4$।'),
    ('একটি ফুটবলকে ভূমি থেকে $20\text{ m/s}$ বেগে $30^\circ$ কোণে কিক করা হলো। বলটির বিচরণকাল কত? ($g = 10\text{ m s}^{-2}$)', 'mcq', '["$1\\text{ s}$","$2\\text{ s}$","$3\\text{ s}$","$4\\text{ s}$"]'::jsonb, '$2\text{ s}$', 1.00, '$T = \frac{2\times 20 \times \sin 30^\circ}{10} = \frac{40 \times 0.5}{10} = 2\text{ s}$।'),
    ('একটি বস্তুকে $40\text{ m/s}$ বেগে $45^\circ$ কোণে নিক্ষেপ করলে সর্বাধিক পাল্লা কত? ($g = 10\text{ m s}^{-2}$)', 'mcq', '["$80\\text{ m}$","$160\\text{ m}$","$320\\text{ m}$","$40\\text{ m}$"]'::jsonb, '$160\text{ m}$', 1.00, '$R_{max} = \frac{40^2}{10} = \frac{1600}{10} = 160\text{ m}$।'),
    ('একজন অ্যাথলেট সর্বোচ্চ $100\text{ m}$ দূরে বল ছুড়তে পারেন। তিনি একই বেগে বলটিকে খাড়া উপরে ছুড়লে সর্বোচ্চ কত উচ্চতায় উঠবে?', 'mcq', '["$100\\text{ m}$","$50\\text{ m}$","$200\\text{ m}$","$25\\text{ m}$"]'::jsonb, '$50\text{ m}$', 1.00, '$R_{max} = \frac{v_0^2}{g} = 100\text{ m}$; খাড়া উপরের উচ্চতা $H = \frac{v_0^2}{2g} = \frac{100}{2} = 50\text{ m}$।'),
    ('প্রাসের অনুভূমিক বেগের উপাংশ সময়ের সাথে কীভাবে পরিবর্তিত হয়?', 'mcq', '["বাড়ে","কমে","ধ্রুব থাকে","শূন্য হয়"]'::jsonb, 'ধ্রুব থাকে', 1.00, 'অনুভূমিক দিকে কোনো ত্বরণ নেই ($a_x = 0$), তাই অনুভূমিক বেগ $v_0\cos\theta_0$ সর্বদা ধ্রুব থাকে।'),
    ('$h$ উচ্চতা থেকে একটি বস্তুকে $u$ বেগে অনুভূমিকভাবে নিক্ষেপ করলে ভূমিতে পৌঁছাতে কত সময় লাগবে?', 'mcq', '["$\\sqrt{\\frac{h}{g}}$","$\\sqrt{\\frac{2h}{g}}$","$\\frac{u}{g}$","$\\frac{2u}{g}$"]'::jsonb, '$\sqrt{\frac{2h}{g}}$', 1.00, 'অনুভূমিকভাবে নিক্ষেপের ক্ষেত্রে আদি উল্লম্ব বেগ $u_y = 0$, তাই $t = \sqrt{\frac{2h}{g}}$।'),
    ('একটি বিমান $490\text{ m}$ উচ্চতায় $100\text{ m/s}$ বেগে অনুভূমিকভাবে উড়ার সময় একটি বোমা ফেললে তা ভূমিতে পৌঁছাতে কত সময় নেবে? ($g=9.8\text{ m s}^{-2}$)', 'mcq', '["$5\\text{ s}$","$10\\text{ s}$","$15\\text{ s}$","$20\\text{ s}$"]'::jsonb, '$10\text{ s}$', 1.00, '$t = \sqrt{\frac{2\times 490}{9.8}} = \sqrt{100} = 10\text{ s}$।'),
    ('প্রাসের গতিতে $t$ সময়ে উল্লম্ব সরণ $y$-এর সমীকরণ কোনটি?', 'mcq', '["$y = v_0\\cos\\theta_0 t - \\frac{1}{2}gt^2$","$y = v_0\\sin\\theta_0 t - \\frac{1}{2}gt^2$","$y = v_0\\sin\\theta_0 t + \\frac{1}{2}gt^2$","$y = \\frac{1}{2}gt^2$"]'::jsonb, '$y = v_0\sin\theta_0 t - \frac{1}{2}gt^2$', 1.00, 'উল্লম্ব দিকে আদি বেগ $v_0\sin\theta_0$ এবং ত্বরণ $-g$, তাই $y = v_0\sin\theta_0 t - \frac{1}{2}gt^2$।'),
    ('প্রাসের সর্বাধিক উচ্চতায় গতিশক্তি যদি $E$ হয় এবং নিক্ষেপণ কোণ $45^\circ$ হয়, তবে নিক্ষেপের মুহূর্তে গতিশক্তি কত ছিল?', 'mcq', '["$E$","$2E$","$4E$","$\\frac{E}{2}$"]'::jsonb, '$2E$', 1.00, 'সর্বাধিক উচ্চতায় গতিশক্তি $K = E_0 \cos^2 45^\circ = \frac{E_0}{2} \implies E_0 = 2E$।'),
    ('কোনো প্রাসকে $30^\circ$ কোণে নিক্ষেপ করলে এর সর্বোচ্চ উচ্চতায় বেগ আদিবেগের কত গুণ হবে?', 'mcq', '["$\\frac{1}{2}$","$\\frac{\\sqrt{3}}{2}$","$\\frac{1}{\\sqrt{2}}$","$1$"]'::jsonb, '$\frac{\sqrt{3}}{2}$', 1.00, 'সর্বোচ্চ উচ্চতায় বেগ $v = v_0\cos 30^\circ = \frac{\sqrt{3}}{2}v_0$।'),
    ('প্রাসের বিচরণকাল $T$ এবং সর্বাধিক উচ্চতা $H$ এর মধ্যে সম্পর্ক কোনটি?', 'mcq', '["$H = \\frac{gT^2}{8}$","$H = \\frac{gT^2}{2}$","$H = \\frac{gT^2}{4}$","$H = gT^2$"]'::jsonb, '$H = \frac{gT^2}{8}$', 1.00, '$T = \frac{2v_0\sin\theta_0}{g} \implies v_0\sin\theta_0 = \frac{gT}{2}$, তাই $H = \frac{(gT/2)^2}{2g} = \frac{gT^2}{8}$।'),
    ('কৌণিক সরণের এসআই (SI) একক কী?', 'mcq', '["ডিগ্রি","রেডিয়ান ($\\text{rad}$)","মিটার","হর্সপাওয়ার"]'::jsonb, 'রেডিয়ান ($\text{rad}$)', 1.00, 'কৌণিক সরণের SI একক রেডিয়ান ($\text{rad}$), যা একটি মাত্রাহীন একক।'),
    ('কৌণিক বেগ $\omega$-এর মাত্রা সমীকরণ কোনটি?', 'mcq', '["$[T^{-1}]$","$[LT^{-1}]$","$[T^{-2}]$","$[MLT^{-1}]$"]'::jsonb, '$[T^{-1}]$', 1.00, '$\omega = \frac{\theta}{t}$; যেহেতু $\theta$ মাত্রাহীন, তাই $\omega$-এর মাত্রা $[T^{-1}]$।'),
    ('ঘড়ির সেকেন্ডের কাঁটার কৌণিক বেগ কত?', 'mcq', '["$\\frac{\\pi}{60}\\text{ rad/s}$","$\\frac{\\pi}{30}\\text{ rad/s}$","$\\frac{\\pi}{1800}\\text{ rad/s}$","$2\\pi\\text{ rad/s}$"]'::jsonb, '$\frac{\pi}{30}\text{ rad/s}$', 1.00, 'সেকেন্ডের কাঁটা $60\text{ s}$-এ $2\pi$ রেডিয়ান ঘোরে, তাই $\omega = \frac{2\pi}{60} = \frac{\pi}{30}\text{ rad/s}$।'),
    ('ঘড়ির মিনিটের কাঁটার কৌণিক বেগ কত?', 'mcq', '["$\\frac{\\pi}{30}\\text{ rad/s}$","$\\frac{\\pi}{1800}\\text{ rad/s}$","$\\frac{\\pi}{3600}\\text{ rad/s}$","$\\frac{\\pi}{60}\\text{ rad/s}$"]'::jsonb, '$\frac{\pi}{1800}\text{ rad/s}$', 1.00, 'মিনিটের কাঁটা $3600\text{ s}$-এ $2\pi$ ঘোরে, তাই $\omega = \frac{2\pi}{3600} = \frac{\pi}{1800}\text{ rad/s}$।'),
    ('ঘড়ির ঘণ্টার কাঁটার কৌণিক বেগ কত?', 'mcq', '["$\\frac{\\pi}{1800}\\text{ rad/s}$","$\\frac{\\pi}{21600}\\text{ rad/s}$","$\\frac{\\pi}{43200}\\text{ rad/s}$","$\\frac{\\pi}{6}\\text{ rad/s}$"]'::jsonb, '$\frac{\pi}{21600}\text{ rad/s}$', 1.00, 'ঘণ্টার কাঁটা $12\text{ h} = 43200\text{ s}$-এ $2\pi$ ঘোরে, তাই $\omega = \frac{2\pi}{43200} = \frac{\pi}{21600}\text{ rad/s}$।'),
    ('রৈখিক বেগ $v$, কৌণিক বেগ $\omega$ এবং ব্যাসার্ধ $r$-এর মধ্যে ভেক্টর সম্পর্ক কোনটি?', 'mcq', '["$\\vec{v} = \\vec{r} \\times \\vec{\\omega}$","$\\vec{v} = \\vec{\\omega} \\times \\vec{r}$","$\\vec{\\omega} = \\vec{v} \\times \\vec{r}$","$\\vec{v} = \\vec{\\omega} \\cdot \\vec{r}$"]'::jsonb, '$\vec{v} = \vec{\omega} \times \vec{r}$', 1.00, 'রৈখিক ও কৌণিক বেগের সঠিক ভেক্টর সম্পর্ক হলো $\vec{v} = \vec{\omega} \times \vec{r}$।'),
    ('একটি চাকা মিনিটে $120$ বার ঘুরলে এর কৌণিক বেগ কত?', 'mcq', '["$2\\pi\\text{ rad/s}$","$4\\pi\\text{ rad/s}$","$\\pi\\text{ rad/s}$","$6\\pi\\text{ rad/s}$"]'::jsonb, '$4\pi\text{ rad/s}$', 1.00, 'কম্পাঙ্ক $f = \frac{120}{60} = 2\text{ Hz}$; সুতরাং $\omega = 2\pi f = 4\pi\text{ rad/s}$।'),
    ('কেন্দ্রমুখী ত্বরণ $a_c$-এর সঠিক সূত্র কোনটি?', 'mcq', '["$a_c = \\frac{v}{r}$","$a_c = \\frac{v^2}{r}$","$a_c = \\omega r$","$a_c = \\omega^2 r^2$"]'::jsonb, '$a_c = \frac{v^2}{r}$', 1.00, 'বৃত্তাকার পথে কেন্দ্রমুখী ত্বরণ $a_c = \frac{v^2}{r} = \omega^2 r$।'),
    ('একটি বস্তু $2\text{ m}$ ব্যাসার্ধের বৃত্তাকার পথে $4\text{ m/s}$ সমদ্রুতিতে ঘুরছে। এর কেন্দ্রমুখী ত্বরণ কত?', 'mcq', '["$2\\text{ m s}^{-2}$","$4\\text{ m s}^{-2}$","$8\\text{ m s}^{-2}$","$16\\text{ m s}^{-2}$"]'::jsonb, '$8\text{ m s}^{-2}$', 1.00, '$a_c = \frac{v^2}{r} = \frac{4^2}{2} = \frac{16}{2} = 8\text{ m s}^{-2}$।'),
    ('কৌণিক ত্বরণের একক কোনটি?', 'mcq', '["$\\text{rad s}^{-1}$","$\\text{rad s}^{-2}$","$\\text{m s}^{-2}$","$\\text{s}^{-1}$"]'::jsonb, '$\text{rad s}^{-2}$', 1.00, 'কৌণিক ত্বরণ $\alpha = \frac{d\omega}{dt}$, এর SI একক $\text{rad s}^{-2}$।'),
    ('রৈখিক ত্বরণ $a_t$ (স্পর্শকীয়) এবং কৌণিক ত্বরণ $\alpha$-এর মধ্যে সম্পর্ক কী?', 'mcq', '["$a_t = \\frac{\\alpha}{r}$","$a_t = \\alpha r$","$a_t = \\alpha^2 r$","$a_t = \\frac{r}{\\alpha}$"]'::jsonb, '$a_t = \alpha r$', 1.00, '$v = \omega r$-কে সময়ের সাপেক্ষে অন্তরীকরণ করে পাওয়া যায় $a_t = \alpha r$।'),
    ('একটি পাখা প্রতি মিনিটে $600$ বার ঘুরে। সুইচ বন্ধ করার $10\text{ s}$ পর পাখাটি থেমে গেলে এর কৌণিক মন্দন কত?', 'mcq', '["$\\pi\\text{ rad s}^{-2}$","$2\\pi\\text{ rad s}^{-2}$","$4\\pi\\text{ rad s}^{-2}$","$0.5\\pi\\text{ rad s}^{-2}$"]'::jsonb, '$2\pi\text{ rad s}^{-2}$', 1.00, '$\omega_0 = \frac{2\pi \times 600}{60} = 20\pi\text{ rad/s}$; $\alpha = \frac{20\pi}{10} = 2\pi\text{ rad s}^{-2}$।'),
    ('সুষম বৃত্তাকার গতিতে কোন রাশিটি ধ্রুব থাকে?', 'mcq', '["বেগ","দ্রুতি","কেন্দ্রমুখী ত্বরণ ভেক্টর","সরণ"]'::jsonb, 'দ্রুতি', 1.00, 'সুষম বৃত্তাকার গতিতে বেগের দিক বদলালেও মান অর্থাৎ দ্রুতি ধ্রুব থাকে।'),
    ('কৌণিক বেগের দিক কোন দিকে হয়?', 'mcq', '["বৃত্তের স্পর্শক বরাবর","ব্যাসার্ধ বরাবর কেন্দ্রের দিকে","ঘূর্ণন তলের লম্ব বরাবর অক্ষ অভিমুখে","কেন্দ্রের বাইরের দিকে"]'::jsonb, 'ঘূর্ণন তলের লম্ব বরাবর অক্ষ অভিমুখে', 1.00, 'ডান-হাতি স্ক্রু নিয়ম অনুযায়ী কৌণিক বেগের দিক ঘূর্ণন অক্ষ বরাবর হয়।'),
    ('একটি বস্তু $r$ ব্যাসার্ধের বৃত্তে $T$ পর্যায়কালে ঘুরলে কেন্দ্রমুখী ত্বরণ কত?', 'mcq', '["$\\frac{4\\pi^2 r}{T^2}$","$\\frac{2\\pi r}{T}$","$\\frac{4\\pi r^2}{T^2}$","$\\frac{\\pi^2 r}{T}$"]'::jsonb, '$\frac{4\pi^2 r}{T^2}$', 1.00, '$a_c = \omega^2 r = \left(\frac{2\pi}{T}\right)^2 r = \frac{4\pi^2 r}{T^2}$।'),
    ('কৌণিক গতির ক্ষেত্রে $\theta = \omega_0 t + \frac{1}{2}\alpha t^2$ সমীকরণটি কখন প্রযোজ্য?', 'mcq', '["যখন কৌণিক বেগ ধ্রুব","যখন কৌণিক ত্বরণ $\\alpha$ ধ্রুব","যখন ব্যাসার্ধ শূন্য","যখন ভর শূন্য"]'::jsonb, 'যখন কৌণিক ত্বরণ $\alpha$ ধ্রুব', 1.00, 'সুষম বা ধ্রুব কৌণিক ত্বরণের ক্ষেত্রে কৌণিক গতির এ সমীকরণটি প্রযোজ্য।'),
    ('একটি চাকা স্থিরাবস্থা থেকে $2\text{ rad s}^{-2}$ কৌণিক ত্বরণে চলতে শুরু করলে $5\text{ s}$ পর কত রেডিয়ান ঘুরবে?', 'mcq', '["$10\\text{ rad}$","$25\\text{ rad}$","$50\\text{ rad}$","$5\\text{ rad}$"]'::jsonb, '$25\text{ rad}$', 1.00, '$\theta = 0 + \frac{1}{2}\times 2 \times 5^2 = 25\text{ rad}$।'),
    ('পৃথিবী নিজ অক্ষের চারদিকে একবার ঘুরতে $24\text{ h}$ সময় নেয়। পৃথিবীর কৌণিক বেগ প্রায় কত?', 'mcq', '["$7.27 \\times 10^{-5}\\text{ rad/s}$","$1.45 \\times 10^{-4}\\text{ rad/s}$","$3.14 \\times 10^{-5}\\text{ rad/s}$","$2.62 \\times 10^{-4}\\text{ rad/s}$"]'::jsonb, '$7.27 \times 10^{-5}\text{ rad/s}$', 1.00, '$\omega = \frac{2\pi}{86400} \approx 7.27 \times 10^{-5}\text{ rad/s}$।'),
    ('বৃত্তাকার পথে ঘূর্ণায়মান কোনো কণার কেন্দ্রমুখী বল কী কাজ করে?', 'mcq', '["ধনাত্মক কাজ","ঋণাত্মক কাজ","শূন্য কাজ","অসীম কাজ"]'::jsonb, 'শূন্য কাজ', 1.00, 'কেন্দ্রমুখী বল সর্বদা সরণের সাথে $90^\circ$ কোণে ক্রিয়া করে, তাই কৃতকাজ $W = Fs\cos 90^\circ = 0$।'),
    ('কোনো বৃত্তাকার পথে চলমান কণার রৈখিক বেগ দ্বিগুণ করলে কেন্দ্রমুখী ত্বরণ কত গুণ হবে?', 'mcq', '["দ্বিগুণ","চারগুণ","অর্ধেক","অপরিবর্তিত"]'::jsonb, 'চারগুণ', 1.00, '$a_c = \frac{v^2}{r} \implies a_c \propto v^2$, তাই বেগ দ্বিগুণ করলে ত্বরণ $4$ গুণ হবে।'),
    ('একটি প্রাসের অনুভূমিক পাল্লা $R$ এবং বিচরণকাল $T$। প্রাসটির অনুভূমিক বেগ কত?', 'mcq', '["$\\frac{R}{T}$","$\\frac{2R}{T}$","$RT$","$\\frac{T}{R}$"]'::jsonb, '$\frac{R}{T}$', 1.00, 'অনুভূমিক বেগ ধ্রুব হওয়ায় $R = v_x \cdot T \implies v_x = \frac{R}{T}$।'),
    ('প্রাসের সর্বোচ্চ উচ্চতায় পৌঁছানোর সময় $t$ হলে মোট বিচরণকাল $T$ কত?', 'mcq', '["$t$","$2t$","$4t$","$\\frac{t}{2}$"]'::jsonb, '$2t$', 1.00, 'সমতল ভূমিতে উঠতে ও নামতে সমান সময় লাগে, তাই $T = 2t$।'),
    ('কোনো প্রাসকে $v_0$ বেগে $\theta$ কোণে নিক্ষেপ করলে $t$ সময় পর বেগের মান $v$ হলে নিচের কোনটি সঠিক?', 'mcq', '["$v = \\sqrt{v_0^2 + g^2t^2 - 2v_0 gt\\sin\\theta}$","$v = v_0 - gt$","$v = v_0\\cos\\theta$","$v = v_0\\sin\\theta - gt$"]'::jsonb, '$v = \sqrt{v_0^2 + g^2t^2 - 2v_0 gt\sin\theta}$', 1.00, '$v_x = v_0\cos\theta$, $v_y = v_0\sin\theta - gt$; $v = \sqrt{v_x^2+v_y^2} = \sqrt{v_0^2 + g^2t^2 - 2v_0 gt\sin\theta}$।'),
    ('একটি বস্তুকে $10\text{ m/s}$ বেগে $60^\circ$ কোণে নিক্ষেপ করা হলে সর্বোচ্চ উচ্চতায় বেগ কত?', 'mcq', '["$5\\text{ m/s}$","$5\\sqrt{3}\\text{ m/s}$","$10\\text{ m/s}$","$0\\text{ m/s}$"]'::jsonb, '$5\text{ m/s}$', 1.00, 'সর্বোচ্চ উচ্চতায় বেগ $v_x = 10\cos 60^\circ = 10 \times 0.5 = 5\text{ m/s}$।'),
    ('কোনো প্রাসকের পাল্লা $R = 4\sqrt{3} H$ হলে নিক্ষেপণ কোণ কত?', 'mcq', '["$30^\\circ$","$45^\\circ$","$60^\\circ$","$90^\\circ$"]'::jsonb, '$30^\circ$', 1.00, '$\frac{R}{H} = \frac{4}{\tan\theta} = 4\sqrt{3} \implies \tan\theta = \frac{1}{\sqrt{3}} \implies \theta = 30^\circ$।'),
    ('অসম বৃত্তাকার গতিতে কণার মোট ত্বরণ কোনটি?', 'mcq', '["কেবল $a_c$","কেবল $a_t$","$\\sqrt{a_c^2 + a_t^2}$","$a_c + a_t$"]'::jsonb, '$\sqrt{a_c^2 + a_t^2}$', 1.00, 'কেন্দ্রমুখী ত্বরণ $a_c$ ও স্পর্শকীয় ত্বরণ $a_t$ পরস্পর লম্ব, তাই লব্ধি ত্বরণ $\sqrt{a_c^2 + a_t^2}$।'),
    ('একটি চাকার কৌণিক বেগ $4\text{ s}$-এ $10\text{ rad/s}$ থেকে বেড়ে $30\text{ rad/s}$ হলো। চাকাটির কৌণিক ত্বরণ কত?', 'mcq', '["$5\\text{ rad s}^{-2}$","$10\\text{ rad s}^{-2}$","$2.5\\text{ rad s}^{-2}$","$20\\text{ rad s}^{-2}$"]'::jsonb, '$5\text{ rad s}^{-2}$', 1.00, '$\alpha = \frac{30-10}{4} = \frac{20}{4} = 5\text{ rad s}^{-2}$।'),
    ('একটি কণা $1\text{ m}$ ব্যাসার্ধের বৃত্তে $3\text{ rad/s}$ সমকৌণিক বেগে ঘুরছে। এর রৈখিক বেগ ও কেন্দ্রমুখী ত্বরণ যথাক্রমে কত?', 'mcq', '["$3\\text{ m/s}$ ও $9\\text{ m s}^{-2}$","$9\\text{ m/s}$ ও $3\\text{ m s}^{-2}$","$3\\text{ m/s}$ ও $3\\text{ m s}^{-2}$","$1\\text{ m/s}$ ও $9\\text{ m s}^{-2}$"]'::jsonb, '$3\text{ m/s}$ ও $9\text{ m s}^{-2}$', 1.00, '$v = \omega r = 3\times 1 = 3\text{ m/s}$ এবং $a_c = \omega^2 r = 3^2 \times 1 = 9\text{ m s}^{-2}$।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: গতিবিদ্যা সেট ০৪ - পূর্ণাঙ্গ অধ্যায় (মডেল টেস্ট ০১)
-- Subject: পদার্থবিজ্ঞান ১ম পত্র | Chapter: গতিবিদ্যা | Questions: 50
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'গতিবিদ্যা সেট ০৪ - পূর্ণাঙ্গ অধ্যায় (মডেল টেস্ট ০১)', 'পদার্থবিজ্ঞান ১ম পত্র', 'গতিবিদ্যা', 50.00,
        'পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('কোনো বস্তু $5\text{ m}$ পূর্বে গিয়ে সেখান থেকে $12\text{ m}$ উত্তরে গেল। বস্তুটির মোট সরণ কত?', 'mcq', '["$17\\text{ m}$","$13\\text{ m}$","$7\\text{ m}$","$60\\text{ m}$"]'::jsonb, '$13\text{ m}$', 1.00, 'সরণ $= \sqrt{5^2 + 12^2} = \sqrt{25 + 144} = 13\text{ m}$।'),
    ('একটি বস্তুর আদিবেগ $5\text{ m/s}$ এবং ত্বরণ $2\text{ m s}^{-2}$। $3$-তম সেকেন্ডে অতিক্রান্ত দূরত্ব কত?', 'mcq', '["$10\\text{ m}$","$12\\text{ m}$","$15\\text{ m}$","$9\\text{ m}$"]'::jsonb, '$10\text{ m}$', 1.00, '$s_3 = 5 + \frac{1}{2}\times 2 \times (2\times 3 - 1) = 5 + 5 = 10\text{ m}$।'),
    ('কোনো বস্তুর বেগ-সময় লেখচিত্র সময় অক্ষের সমান্তরাল হলে ত্বরণ কত?', 'mcq', '["অসীম","শূন্য","ধ্রুব","ঋণাত্মক"]'::jsonb, 'শূন্য', 1.00, 'সময় অক্ষের সমান্তরাল রেখা সমবেগ নির্দেশ করে, তাই ত্বরণ শূন্য।'),
    ('একটি গাড়ি $36\text{ km/h}$ বেগে চলছে। $5\text{ s}$-এ ব্রেক কষে থামালে মন্দন কত?', 'mcq', '["$2\\text{ m s}^{-2}$","$7.2\\text{ m s}^{-2}$","$5\\text{ m s}^{-2}$","$1\\text{ m s}^{-2}$"]'::jsonb, '$2\text{ m s}^{-2}$', 1.00, '$u = 36 \times \frac{5}{18} = 10\text{ m/s}$; মন্দন $= \frac{10-0}{5} = 2\text{ m s}^{-2}$।'),
    ('স্থির অবস্থান থেকে $2\text{ m s}^{-2}$ সমত্বরণে চলমান কোনো গাড়ি $4\text{ s}$-এ কত দূরত্ব অতিক্রম করবে?', 'mcq', '["$8\\text{ m}$","$16\\text{ m}$","$32\\text{ m}$","$4\\text{ m}$"]'::jsonb, '$16\text{ m}$', 1.00, '$s = 0 + \frac{1}{2}\times 2 \times 4^2 = 16\text{ m}$।'),
    ('একটি কণার সরণ $s = 4t^2 + 2t$ হলে $t = 3\text{ s}$ সময়ে বেগ কত?', 'mcq', '["$24\\text{ m/s}$","$26\\text{ m/s}$","$14\\text{ m/s}$","$8\\text{ m/s}$"]'::jsonb, '$26\text{ m/s}$', 1.00, '$v = \frac{ds}{dt} = 8t + 2$; $t=3$ বসালে $v = 24 + 2 = 26\text{ m/s}$।'),
    ('সমবেগে চলমান বস্তুর ক্ষেত্রে নিচের কোনটি সত্য?', 'mcq', '["সরণ $\\propto$ সময়","সরণ $\\propto$ সময়$^2$","ত্বরণ ধ্রুব ও অশূন্য","বেগ ক্রমশ বাড়ে"]'::jsonb, 'সরণ $\propto$ সময়', 1.00, 'সমবেগে $s = vt$, অর্থাৎ সরণ সময়ের সমানুপাতিক।'),
    ('$78.4\text{ m}$ উঁচু ছাদ থেকে একটি পাথর ছেড়ে দিলে ভূমিতে পড়তে কত সময় লাগবে? ($g=9.8\text{ m s}^{-2}$)', 'mcq', '["$2\\text{ s}$","$4\\text{ s}$","$8\\text{ s}$","$16\\text{ s}$"]'::jsonb, '$4\text{ s}$', 1.00, '$t = \sqrt{\frac{2h}{g}} = \sqrt{\frac{2 \times 78.4}{9.8}} = \sqrt{16} = 4\text{ s}$।'),
    ('একটি বলকে $49\text{ m/s}$ বেগে খাড়া উপরে নিক্ষেপ করলে সর্বোচ্চ উচ্চতায় উঠতে কত সময় লাগবে? ($g=9.8\text{ m s}^{-2}$)', 'mcq', '["$2.5\\text{ s}$","$5\\text{ s}$","$10\\text{ s}$","$4.9\\text{ s}$"]'::jsonb, '$5\text{ s}$', 1.00, '$t = \frac{u}{g} = \frac{49}{9.8} = 5\text{ s}$।'),
    ('বিনা বাধায় পড়ন্ত বস্তু ৪র্থ সেকেন্ডে কত দূরত্ব অতিক্রম করে? ($g=9.8\text{ m s}^{-2}$)', 'mcq', '["$34.3\\text{ m}$","$78.4\\text{ m}$","$19.6\\text{ m}$","$44.1\\text{ m}$"]'::jsonb, '$34.3\text{ m}$', 1.00, '$h_4 = \frac{1}{2}\times 9.8 \times (2\times 4 - 1) = 4.9 \times 7 = 34.3\text{ m}$।'),
    ('নদীতে স্রোতের বেগ $5\text{ km/h}$ এবং নৌকার বেগ $10\text{ km/h}$। সর্বনিম্ন পথে নদী পার হতে নৌকাকে স্রোতের সাথে কত কোণে চালাতে হবে?', 'mcq', '["$90^\\circ$","$120^\\circ$","$150^\\circ$","$60^\\circ$"]'::jsonb, '$120^\circ$', 1.00, '$\cos\alpha = -\frac{5}{10} = -\frac{1}{2} \implies \alpha = 120^\circ$।'),
    ('একটি প্রাসের বিচরণকাল $4\text{ s}$ হলে সর্বাধিক উচ্চতা কত? ($g = 10\text{ m s}^{-2}$)', 'mcq', '["$10\\text{ m}$","$20\\text{ m}$","$40\\text{ m}$","$80\\text{ m}$"]'::jsonb, '$20\text{ m}$', 1.00, '$H = \frac{gT^2}{8} = \frac{10 \times 16}{8} = 20\text{ m}$।'),
    ('একটি প্রাসকে $50\text{ m/s}$ বেগে $30^\circ$ কোণে নিক্ষেপ করা হলে অনুভূমিক বেগ কত?', 'mcq', '["$25\\text{ m/s}$","$25\\sqrt{3}\\text{ m/s}$","$50\\text{ m/s}$","$0\\text{ m/s}$"]'::jsonb, '$25\sqrt{3}\text{ m/s}$', 1.00, '$v_x = v_0\cos 30^\circ = 50 \times \frac{\sqrt{3}}{2} = 25\sqrt{3}\text{ m/s}$।'),
    ('প্রাসের গতিপথে কোন বিন্দুতে দ্রুতি সর্বনিম্ন হয়?', 'mcq', '["নিক্ষেপ বিন্দুতে","ভূমি স্পর্শ করার মুহূর্তে","সর্বোচ্চ বিন্দুতে","সব বিন্দুতে সমান"]'::jsonb, 'সর্বোচ্চ বিন্দুতে', 1.00, 'সর্বোচ্চ বিন্দুতে উল্লম্ব বেগ $0$ হয়, কেবল অনুভূমিক বেগ থাকে, তাই দ্রুতি সর্বনিম্ন হয়।'),
    ('একটি বস্তুকে অনুভূমিকের সাথে $45^\circ$ কোণে নিক্ষেপ করলে পাল্লা $80\text{ m}$ হয়। এর সর্বোচ্চ উচ্চতা কত?', 'mcq', '["$10\\text{ m}$","$20\\text{ m}$","$40\\text{ m}$","$80\\text{ m}$"]'::jsonb, '$20\text{ m}$', 1.00, '$45^\circ$ কোণে $H = \frac{R}{4} = \frac{80}{4} = 20\text{ m}$।'),
    ('একটি ঘড়ির সেকেন্ডের কাঁটার দৈর্ঘ্য $7\text{ cm}$। এর প্রান্তবিন্দুর রৈখিক বেগ প্রায় কত?', 'mcq', '["$0.73\\text{ cm/s}$","$7.3\\text{ cm/s}$","$0.37\\text{ cm/s}$","$1.46\\text{ cm/s}$"]'::jsonb, '$0.73\text{ cm/s}$', 1.00, '$v = \omega r = \frac{2\pi}{60}\times 7 \approx 0.733\text{ cm/s}$।'),
    ('একটি বৈদ্যুতিক পাখা প্রতি মিনিটে $300$ বার ঘুরলে এর কৌণিক বেগ কত?', 'mcq', '["$5\\pi\\text{ rad/s}$","$10\\pi\\text{ rad/s}$","$20\\pi\\text{ rad/s}$","$600\\pi\\text{ rad/s}$"]'::jsonb, '$10\pi\text{ rad/s}$', 1.00, '$f = \frac{300}{60} = 5\text{ Hz}$; $\omega = 2\pi f = 10\pi\text{ rad/s}$।'),
    ('একটি কণা $0.5\text{ m}$ ব্যাসার্ধের বৃত্তে $4\text{ rad/s}$ কৌণিক বেগে ঘুরলে কেন্দ্রমুখী ত্বরণ কত?', 'mcq', '["$2\\text{ m s}^{-2}$","$4\\text{ m s}^{-2}$","$8\\text{ m s}^{-2}$","$16\\text{ m s}^{-2}$"]'::jsonb, '$8\text{ m s}^{-2}$', 1.00, '$a_c = \omega^2 r = 4^2 \times 0.5 = 16 \times 0.5 = 8\text{ m s}^{-2}$।'),
    ('দুটি গাড়ি বিপরীত দিক থেকে যথাক্রমে $15\text{ m/s}$ ও $25\text{ m/s}$ বেগে আসছে। তাদের আপেক্ষিক বেগ কত?', 'mcq', '["$10\\text{ m/s}$","$40\\text{ m/s}$","$20\\text{ m/s}$","$375\\text{ m/s}$"]'::jsonb, '$40\text{ m/s}$', 1.00, 'বিপরীত দিক হওয়ায় আপেক্ষিক বেগ $= 15 + 25 = 40\text{ m/s}$।'),
    ('বৃষ্টি খাড়া নিচে $8\text{ m/s}$ বেগে পড়ছে। একজন লোক $6\text{ m/s}$ বেগে হাঁটলে তার সাপেক্ষে বৃষ্টির আপেক্ষিক বেগ কত?', 'mcq', '["$2\\text{ m/s}$","$14\\text{ m/s}$","$10\\text{ m/s}$","$48\\text{ m/s}$"]'::jsonb, '$10\text{ m/s}$', 1.00, '$v_{rel} = \sqrt{8^2 + 6^2} = \sqrt{100} = 10\text{ m/s}$।'),
    ('একটি গাড়ি প্রথম $4\text{ s}$-এ $20\text{ m}$ এবং পরের $6\text{ s}$-এ $30\text{ m}$ গেলে গড় দ্রুতি কত?', 'mcq', '["$5\\text{ m/s}$","$6\\text{ m/s}$","$4.5\\text{ m/s}$","$10\\text{ m/s}$"]'::jsonb, '$5\text{ m/s}$', 1.00, 'গড় দ্রুতি $= \frac{20+30}{4+6} = \frac{50}{10} = 5\text{ m/s}$।'),
    ('বেগের পরিবর্তনশীল হারের ক্ষেত্রে $v-t$ গ্রাফ কেমন হয়?', 'mcq', '["সময় অক্ষের সমান্তরাল","বক্ররেখা","উল্লম্ব রেখা","বিন্দু"]'::jsonb, 'বক্ররেখা', 1.00, 'ত্বরণ ধ্রুব না থাকলে বেগ-সময় লেখচিত্র সরলরেখা না হয়ে বক্ররেখা হয়।'),
    ('একটি বস্তুর বেগ $10\text{ m/s}$ থেকে সমত্বরণে $4\text{ s}$-এ $30\text{ m/s}$ হলে অতিক্রান্ত দূরত্ব কত?', 'mcq', '["$40\\text{ m}$","$80\\text{ m}$","$120\\text{ m}$","$160\\text{ m}$"]'::jsonb, '$80\text{ m}$', 1.00, '$s = \frac{u+v}{2}t = \frac{10+30}{2}\times 4 = 80\text{ m}$।'),
    ('কোনো বস্তুর সরণ-সময় লেখচিত্রের ঢাল ঋণাত্মক হলে কী বোঝায়?', 'mcq', '["বস্তুটি স্থির","বস্তুটি বিপরীত দিকে ফিরে আসছে","ত্বরণ বাড়ছে","মন্দন শূন্য"]'::jsonb, 'বস্তুটি বিপরীত দিকে ফিরে আসছে', 1.00, '$s-t$ গ্রাফের ঋণাত্মক ঢাল ঋণাত্মক বেগ অর্থাৎ বিপরীত দিকে গতি নির্দেশ করে।'),
    ('একটি বুলেট $100\text{ m/s}$ বেগে একটি কাঠের ব্লকে $0.2\text{ m}$ ঢুকে থেমে গেল। বুলেটের মন্দন কত?', 'mcq', '["$25000\\text{ m s}^{-2}$","$50000\\text{ m s}^{-2}$","$10000\\text{ m s}^{-2}$","$500\\text{ m s}^{-2}$"]'::jsonb, '$25000\text{ m s}^{-2}$', 1.00, '$0 = 100^2 - 2a(0.2) \implies 0.4a = 10000 \implies a = 25000\text{ m s}^{-2}$।'),
    ('খাড়া উপরে নিক্ষিপ্ত বস্তুর উঠার সময় ও নামার সময়ের অনুপাত (বাতাসের বাধা উপেক্ষা করলে) কত?', 'mcq', '["$1 : 2$","$2 : 1$","$1 : 1$","$1 : 4$"]'::jsonb, '$1 : 1$', 1.00, 'বাতাসের বাধা না থাকলে উঠতে ও নামতে সমান সময় লাগে, অনুপাত $1:1$।'),
    ('একটি প্রাসকে অনুভূমিকের সাথে কত কোণে নিক্ষেপ করলে তার অনুভূমিক পাল্লা সর্বাধিক পাল্লার অর্ধেক হবে?', 'mcq', '["$15^\\circ$","$30^\\circ$","$45^\\circ$","$60^\\circ$"]'::jsonb, '$15^\circ$', 1.00, '$R = R_{max}\sin 2\theta \implies \sin 2\theta = \frac{1}{2} \implies 2\theta = 30^\circ \implies \theta = 15^\circ$ (বা $75^\circ$)।'),
    ('কোনো বৃত্তাকার পথে $T$ পর্যায়কালে ঘূর্ণায়মান কণার রৈখিক বেগ কোনটি?', 'mcq', '["$\\frac{\\pi r}{T}$","$\\frac{2\\pi r}{T}$","$2\\pi r T$","$\\frac{r}{2\\pi T}$"]'::jsonb, '$\frac{2\pi r}{T}$', 1.00, 'একবার ঘুরতে $2\pi r$ পথ অতিক্রম করে $T$ সময়ে, তাই $v = \frac{2\pi r}{T}$।'),
    ('রৈখিক বেগ $v$ এবং কৌণিক বেগ $\omega$-এর মধ্যে স্কেলার সম্পর্ক কোনটি?', 'mcq', '["$v = \\frac{\\omega}{r}$","$v = \\omega r$","$\\omega = v r$","$v = \\omega^2 r$"]'::jsonb, '$v = \omega r$', 1.00, 'রৈখিক বেগের মান $v = \omega r$।'),
    ('একটি বস্তুর ভরবেগ পরিবর্তন না হলে এর বেগ কেমন থাকবে?', 'mcq', '["বাড়বে","কমবে","ধ্রুব থাকবে","শূন্য হবে"]'::jsonb, 'ধ্রুব থাকবে', 1.00, 'ভর ধ্রুব থাকায় ভরবেগ ধ্রুব হলে বেগও ধ্রুব থাকবে।'),
    ('$10\text{ kg}$ ভরের একটি বস্তু $2\text{ m}$ ব্যাসার্ধের বৃত্তে $4\text{ m/s}$ বেগে ঘুরলে কেন্দ্রমুখী ত্বরণ কত?', 'mcq', '["$4\\text{ m s}^{-2}$","$8\\text{ m s}^{-2}$","$80\\text{ m s}^{-2}$","$16\\text{ m s}^{-2}$"]'::jsonb, '$8\text{ m s}^{-2}$', 1.00, 'কেন্দ্রমুখী ত্বরণ ভরের ওপর নির্ভর করে না; $a_c = \frac{4^2}{2} = 8\text{ m s}^{-2}$।'),
    ('একটি বস্তু স্থিরাবস্থা থেকে যাত্রা শুরু করে $6\text{ s}$-এ $36\text{ m}$ দূরত্ব অতিক্রম করলে ত্বরণ কত?', 'mcq', '["$1\\text{ m s}^{-2}$","$2\\text{ m s}^{-2}$","$3\\text{ m s}^{-2}$","$6\\text{ m s}^{-2}$"]'::jsonb, '$2\text{ m s}^{-2}$', 1.00, '$36 = \frac{1}{2} a (6)^2 \implies 18a = 36 \implies a = 2\text{ m s}^{-2}$।'),
    ('কোনো কণার অবস্থান $\vec{r} = (4t^2 - 2t)\hat{i} + 3t\hat{j}$ হলে $t=0$ সময়ে কণাটির বেগ কত?', 'mcq', '["$-2\\hat{i} + 3\\hat{j}$","$4\\hat{i} + 3\\hat{j}$","$2\\hat{i} + 3\\hat{j}$","$0$"]'::jsonb, '$-2\hat{i} + 3\hat{j}$', 1.00, '$\vec{v} = (8t-2)\hat{i} + 3\hat{j}$; $t=0$ বসালে $\vec{v} = -2\hat{i} + 3\hat{j}$।'),
    ('একটি সাঁতারু $4\text{ km/h}$ বেগে সাঁতার কাটতে পারে। $2\text{ km/h}$ বেগের স্রোতের নদী সর্বনিম্ন সময়ে পার হতে চাইলে নদীর প্রস্থ $2\text{ km}$ হলে সময় কত লাগবে?', 'mcq', '["$0.5\\text{ h}$","$1\\text{ h}$","$0.25\\text{ h}$","$2\\text{ h}$"]'::jsonb, '$0.5\text{ h}$', 1.00, 'ন্যূনতম সময় $t_{min} = \frac{d}{v} = \frac{2}{4} = 0.5\text{ h}$।'),
    ('একটি প্রাসকে $u$ বেগে $60^\circ$ কোণে নিক্ষেপ করা হলে এবং আরেকটি প্রাসকে একই $u$ বেগে $30^\circ$ কোণে নিক্ষেপ করা হলে কোন রাশিটি উভয়ের জন্য সমান হবে?', 'mcq', '["সর্বোচ্চ উচ্চতা","বিচরণকাল","অনুভূমিক পাল্লা","উল্লম্ব বেগ"]'::jsonb, 'অনুভূমিক পাল্লা', 1.00, 'পূরক কোণ $60^\circ$ ও $30^\circ$ এর জন্য অনুভূমিক পাল্লা সমান হয়।'),
    ('পৃথিবীর পৃষ্ঠের কাছাকাছি অভিকর্ষজ ত্বরণ $g$-এর আদর্শ মান কত?', 'mcq', '["$9.8\\text{ m s}^{-1}$","$9.8\\text{ m s}^{-2}$","$9.8\\text{ cm s}^{-2}$","$980\\text{ m s}^{-2}$"]'::jsonb, '$9.8\text{ m s}^{-2}$', 1.00, 'অভিকর্ষজ ত্বরণ $g$-এর আদর্শ SI মান $9.8\text{ m s}^{-2}$।'),
    ('একটি ট্রেন $20\text{ m/s}$ বেগে চলছে। $2\text{ m s}^{-2}$ মন্দন সৃষ্টি করলে কত সময় পর থামবে?', 'mcq', '["$5\\text{ s}$","$10\\text{ s}$","$20\\text{ s}$","$40\\text{ s}$"]'::jsonb, '$10\text{ s}$', 1.00, '$0 = 20 - 2t \implies t = 10\text{ s}$।'),
    ('কোনো কণার কৌণিক সরণ $\theta = 2t^2 + 3t$ হলে $t = 2\text{ s}$ সময়ে কৌণিক বেগ কত?', 'mcq', '["$8\\text{ rad/s}$","$11\\text{ rad/s}$","$14\\text{ rad/s}$","$7\\text{ rad/s}$"]'::jsonb, '$11\text{ rad/s}$', 1.00, '$\omega = \frac{d\theta}{dt} = 4t + 3$; $t=2$ এ $\omega = 8 + 3 = 11\text{ rad/s}$।'),
    ('পূর্ববর্তী প্রশ্নে ($\theta = 2t^2 + 3t$) কৌণিক ত্বরণ কত?', 'mcq', '["$2\\text{ rad s}^{-2}$","$4\\text{ rad s}^{-2}$","$3\\text{ rad s}^{-2}$","$8\\text{ rad s}^{-2}$"]'::jsonb, '$4\text{ rad s}^{-2}$', 1.00, '$\alpha = \frac{d\omega}{dt} = \frac{d}{dt}(4t+3) = 4\text{ rad s}^{-2}$।'),
    ('কোনো প্রাসকে $v_0$ বেগে $90^\circ$ কোণে নিক্ষেপ করলে অনুভূমিক পাল্লা কত হবে?', 'mcq', '["$\\frac{v_0^2}{g}$","$\\frac{v_0^2}{2g}$","$0$","$\\infty$"]'::jsonb, '$0$', 1.00, '$R = \frac{v_0^2\sin 180^\circ}{g} = 0$ (খাড়া উপরে ছুড়লে একই বিন্দুতে ফিরে আসে)।'),
    ('যদি কোনো বস্তুর $v-t$ গ্রাফ একটি আয়তক্ষেত্র গঠন করে যার উচ্চতা $10\text{ m/s}$ এবং প্রস্থ $5\text{ s}$, তবে অতিক্রান্ত দূরত্ব কত?', 'mcq', '["$2\\text{ m}$","$15\\text{ m}$","$50\\text{ m}$","$25\\text{ m}$"]'::jsonb, '$50\text{ m}$', 1.00, 'ক্ষেত্রফল $= 10 \times 5 = 50\text{ m}$।'),
    ('একটি গাড়ি $u$ বেগ থেকে সমত্বরণে চলে $v$ বেগ প্রাপ্ত হলে এর গতির মাঝামাঝি অবস্থানে বেগ কত হবে?', 'mcq', '["$\\frac{u+v}{2}$","$\\sqrt{\\frac{u^2+v^2}{2}}$","$\\frac{2uv}{u+v}$","$\\sqrt{uv}$"]'::jsonb, '$\sqrt{\frac{u^2+v^2}{2}}$', 1.00, 'মধ্যবিন্দুতে $v_m^2 = u^2 + a s = \frac{u^2+v^2}{2} \implies v_m = \sqrt{\frac{u^2+v^2}{2}}$।'),
    ('একটি বস্তুকে $30\text{ m/s}$ বেগে খাড়া উপরে নিক্ষেপ করা হলে $4\text{ s}$ পর এর বেগ কত? ($g = 10\text{ m s}^{-2}$)', 'mcq', '["$10\\text{ m/s}$ উপরে","$10\\text{ m/s}$ নিচে","$70\\text{ m/s}$ নিচে","$0\\text{ m/s}$"]'::jsonb, '$10\text{ m/s}$ নিচে', 1.00, '$v = 30 - 10\times 4 = -10\text{ m/s}$, অর্থাৎ $10\text{ m/s}$ নিচের দিকে।'),
    ('সুষম বৃত্তাকার গতিতে কণার বেগ ভেক্টর ও ত্বরণ ভেক্টরের মধ্যবর্তী কোণ কত?', 'mcq', '["$0^\\circ$","$45^\\circ$","$90^\\circ$","$180^\\circ$"]'::jsonb, '$90^\circ$', 1.00, 'বেগ স্পর্শক বরাবর এবং কেন্দ্রমুখী ত্বরণ ব্যাসার্ধ বরাবর কেন্দ্রমুখী, তাই মধ্যবর্তী কোণ $90^\circ$।'),
    ('কৌণিক কম্পাঙ্ক $f$ এবং পর্যায়কাল $T$-এর মধ্যে সম্পর্ক কোনটি?', 'mcq', '["$f = T$","$f = \\frac{1}{T}$","$f = 2\\pi T$","$f = T^2$"]'::jsonb, '$f = \frac{1}{T}$', 1.00, 'কম্পাঙ্ক হলো পর্যায়কালের ব্যস্তানুপাতিক: $f = \frac{1}{T}$।'),
    ('একটি কণার বেগ $v = 10 - 2t$ হলে কত সেকেন্ড পর কণাটি ক্ষণিকের জন্য স্থির হবে?', 'mcq', '["$2\\text{ s}$","$5\\text{ s}$","$10\\text{ s}$","$20\\text{ s}$"]'::jsonb, '$5\text{ s}$', 1.00, '$v = 0 \implies 10 - 2t = 0 \implies t = 5\text{ s}$।'),
    ('একটি প্রাসকে $20\text{ m/s}$ বেগে অনুভূমিকভাবে $45\text{ m}$ উঁচু ছাদ থেকে ছুড়ে দিলে কত দূরে পড়বে? ($g=10\text{ m s}^{-2}$)', 'mcq', '["$30\\text{ m}$","$60\\text{ m}$","$90\\text{ m}$","$45\\text{ m}$"]'::jsonb, '$60\text{ m}$', 1.00, '$t = \sqrt{\frac{2\times 45}{10}} = 3\text{ s}$; অনুভূমিক দূরত্ব $x = 20 \times 3 = 60\text{ m}$।'),
    ('কোনো বস্তুর ত্বরণ-সময় ($a-t$) গ্রাফের ঢাল কী নির্দেশ করে?', 'mcq', '["বেগ","সরণ","জার্ক","বল"]'::jsonb, 'জার্ক', 1.00, '$a-t$ গ্রাফের ঢাল $\frac{da}{dt}$ ত্বরণের পরিবর্তনের হার অর্থাৎ জার্ক নির্দেশ করে।'),
    ('দুটি ভেক্টর বেগ $\vec{v}_1$ ও $\vec{v}_2$ একই দিকে ক্রিয়া করলে আপেক্ষিক বেগের মান কত?', 'mcq', '["$v_1 + v_2$","$|v_1 - v_2|$","$\\sqrt{v_1^2+v_2^2}$","$0$"]'::jsonb, '$|v_1 - v_2|$', 1.00, 'একই দিকে চললে আপেক্ষিক বেগের মান $|v_1 - v_2|$।'),
    ('বৃত্তাকার পথে ঘূর্ণনরত কণার ব্যাসার্ধ অর্ধেক ও রৈখিক বেগ অপরিবর্তিত রাখলে কেন্দ্রমুখী ত্বরণ কত গুণ হবে?', 'mcq', '["অর্ধেক","দ্বিগুণ","চারগুণ","অপরিবর্তিত"]'::jsonb, 'দ্বিগুণ', 1.00, '$a_c = \frac{v^2}{r} \implies a_c \propto \frac{1}{r}$, তাই ব্যাসার্ধ অর্ধেক করলে ত্বরণ দ্বিগুণ হবে।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: গতিবিদ্যা সেট ০৫ - পূর্ণাঙ্গ অধ্যায় (মডেল টেস্ট ০২)
-- Subject: পদার্থবিজ্ঞান ১ম পত্র | Chapter: গতিবিদ্যা | Questions: 50
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'গতিবিদ্যা সেট ০৫ - পূর্ণাঙ্গ অধ্যায় (মডেল টেস্ট ০২)', 'পদার্থবিজ্ঞান ১ম পত্র', 'গতিবিদ্যা', 50.00,
        'পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('একটি কণার সরণ $x$ ও সময় $t$-এর সম্পর্ক $t = \sqrt{x} + 3$ হলে কখন কণাটির বেগ শূন্য হবে?', 'mcq', '["$t = 0\\text{ s}$","$t = 3\\text{ s}$","$t = 6\\text{ s}$","$t = 9\\text{ s}$"]'::jsonb, '$t = 3\text{ s}$', 1.00, '$x = (t-3)^2 \implies v = \frac{dx}{dt} = 2(t-3)$; $v=0$ হলে $t = 3\text{ s}$।'),
    ('পূর্ববর্তী প্রশ্নে ($t = \sqrt{x} + 3$) কণাটির ত্বরণ কত?', 'mcq', '["$1\\text{ m s}^{-2}$","$2\\text{ m s}^{-2}$","$4\\text{ m s}^{-2}$","$0\\text{ m s}^{-2}$"]'::jsonb, '$2\text{ m s}^{-2}$', 1.00, '$v = 2t - 6 \implies a = \frac{dv}{dt} = 2\text{ m s}^{-2}$ (ধ্রুব ত্বরণ)।'),
    ('কোনো কণার অবস্থান $\vec{r} = \cos(\omega t)\hat{i} + \sin(\omega t)\hat{j}$ হলে এর বেগ ভেক্টর $\vec{v}$ ও অবস্থান ভেক্টর $\vec{r}$-এর মধ্যবর্তী কোণ কত?', 'mcq', '["$0^\\circ$","$45^\\circ$","$90^\\circ$","$180^\\circ$"]'::jsonb, '$90^\circ$', 1.00, '$\vec{v} = -\omega\sin(\omega t)\hat{i} + \omega\cos(\omega t)\hat{j}$; ডট গুণন $\vec{r}\cdot\vec{v} = 0$, তাই কোণ $90^\circ$।'),
    ('একটি কণা $x$-অক্ষ বরাবর $v = k\sqrt{x}$ বেগে চলছে। কণাটির ত্বরণ কেমন হবে?', 'mcq', '["$x$-এর সমানুপাতিক","ধ্রুবক","$x$-এর ব্যস্তানুপাতিক","$x^2$-এর সমানুপাতিক"]'::jsonb, 'ধ্রুবক', 1.00, '$a = v\frac{dv}{dx} = k\sqrt{x} \cdot \frac{k}{2\sqrt{x}} = \frac{k^2}{2}$, যা একটি ধ্রুবক।'),
    ('একটি গাড়ি সমত্বরণে চলে পরপর দুটি সমান দূরত্ব $t_1$ ও $t_2$ সময়ে অতিক্রম করলে এবং আদিবেগ শূন্য হলে $\frac{t_1}{t_2}$ কত?', 'mcq', '["$\\sqrt{2} + 1$","$\\frac{1}{\\sqrt{2}-1}$","$\\frac{\\sqrt{2}+1}{1}$","$\\sqrt{2}$"]'::jsonb, '$\sqrt{2} + 1$', 1.00, '$s \propto t^2 \implies \frac{t_1}{t_1+t_2} = \frac{1}{\sqrt{2}} \implies \frac{t_1}{t_2} = \frac{1}{\sqrt{2}-1} = \sqrt{2}+1$।'),
    ('একটি প্রাসের গতিপথের সমীকরণ $y = \sqrt{3}x - 5x^2$ হলে প্রাসটির নিক্ষেপণ কোণ কত?', 'mcq', '["$30^\\circ$","$45^\\circ$","$60^\\circ$","$90^\\circ$"]'::jsonb, '$60^\circ$', 1.00, '$y = x\tan\theta - \frac{gx^2}{2u^2\cos^2\theta}$ এর সাথে তুলনা করে $\tan\theta = \sqrt{3} \implies \theta = 60^\circ$।'),
    ('পূর্ববর্তী প্রশ্নে ($y = \sqrt{3}x - 5x^2$, $g = 10\text{ m s}^{-2}$) প্রাসটির আদি বেগ কত?', 'mcq', '["$2\\text{ m/s}$","$4\\text{ m/s}$","$5\\text{ m/s}$","$10\\text{ m/s}$"]'::jsonb, '$2\text{ m/s}$', 1.00, '$\frac{g}{2u^2\cos^2 60^\circ} = 5 \implies \frac{10}{2u^2(1/4)} = 5 \implies u^2 = 4 \implies u = 2\text{ m/s}$।'),
    ('একটি প্রাসকে $u$ বেগে নিক্ষেপ করলে কোনো একটি নির্দিষ্ট অনুভূমিক পাল্লা $R$-এর জন্য দুটি নিক্ষেপণ কোণ $\theta_1$ ও $\theta_2$ পাওয়া যায়। তাদের সর্বোচ্চ উচ্চতার সমষ্টি $H_1 + H_2$ কত?', 'mcq', '["$\\frac{u^2}{g}$","$\\frac{u^2}{2g}$","$\\frac{u^2}{4g}$","$\\frac{2u^2}{g}$"]'::jsonb, '$\frac{u^2}{2g}$', 1.00, '$\theta_2 = 90^\circ - \theta_1$; $H_1 + H_2 = \frac{u^2(\sin^2\theta_1 + \cos^2\theta_1)}{2g} = \frac{u^2}{2g}$।'),
    ('একই প্রশ্নে দুটি পূরক কোণের জন্য বিচরণকাল $T_1$ ও $T_2$ হলে অনুভূমিক পাল্লা $R$ কত?', 'mcq', '["$\\frac{1}{2}gT_1T_2$","$gT_1T_2$","$\\frac{1}{4}gT_1T_2$","$2gT_1T_2$"]'::jsonb, '$\frac{1}{2}gT_1T_2$', 1.00, '$T_1T_2 = \frac{4u^2\sin\theta\cos\theta}{g^2} = \frac{2R}{g} \implies R = \frac{1}{2}gT_1T_2$।'),
    ('একটি বস্তুকে $u$ বেগে $\theta$ কোণে নিক্ষেপ করলে কত সময় পর বস্তুটির বেগ আদিবেগের সাথে লম্ব হবে?', 'mcq', '["$t = \\frac{u}{g\\sin\\theta}$","$t = \\frac{u}{g\\cos\\theta}$","$t = \\frac{u\\sin\\theta}{g}$","$t = \\frac{2u}{g\\sin\\theta}$"]'::jsonb, '$t = \frac{u}{g\sin\theta}$', 1.00, '$\vec{v}_0 \cdot \vec{v} = 0 \implies u^2\cos^2\theta + u\sin\theta(u\sin\theta - gt) = 0 \implies t = \frac{u}{g\sin\theta}$।'),
    ('একজন লোক $4\text{ km/h}$ বেগে সোজা রাস্তায় হাঁটার সময় দেখল বৃষ্টি খাড়া নিচে পড়ছে। সে বেগ দ্বিগুণ ($8\text{ km/h}$) করলে দেখল বৃষ্টি উল্লম্বের সাথে $45^\circ$ কোণে পড়ছে। বৃষ্টির প্রকৃত বেগ কত?', 'mcq', '["$4\\text{ km/h}$","$4\\sqrt{2}\\text{ km/h}$","$8\\text{ km/h}$","$2\\sqrt{2}\\text{ km/h}$"]'::jsonb, '$4\sqrt{2}\text{ km/h}$', 1.00, 'প্রথম ক্ষেত্রে বৃষ্টির অনুভূমিক বেগ $v_{rx}=4\text{ km/h}$; দ্বিতীয় ক্ষেত্রে $\tan 45^\circ = \frac{8-4}{v_{ry}} \implies v_{ry}=4$; প্রকৃত বেগ $= \sqrt{4^2+4^2} = 4\sqrt{2}\text{ km/h}$।'),
    ('বৃত্তাকার পথে $180^\circ$ কৌণিক সরণে বেগের পরিবর্তনের মান কত যদি সমদ্রুতি $v$ হয়?', 'mcq', '["$0$","$v$","$2v$","$\\sqrt{2}v$"]'::jsonb, '$2v$', 1.00, '$180^\circ$ ঘোরার পর বেগ বিপরীত দিকে হয়: $|\Delta \vec{v}| = |v - (-v)| = 2v$।'),
    ('একটি নদীতে স্রোতের বেগ $u$ এবং নৌকার বেগ $v$। সর্বনিম্ন সময়ে পার হতে সময় লাগে $t_1$ এবং সর্বনিম্ন পথে পার হতে সময় লাগে $t_2$। $\frac{t_1}{t_2}$ কত?', 'mcq', '["$\\frac{\\sqrt{v^2-u^2}}{v}$","$\\frac{v}{\\sqrt{v^2-u^2}}$","$\\frac{u}{v}$","$\\frac{v}{u}$"]'::jsonb, '$\frac{\sqrt{v^2-u^2}}{v}$', 1.00, '$t_1 = \frac{d}{v}$ ও $t_2 = \frac{d}{\sqrt{v^2-u^2}}$, তাই $\frac{t_1}{t_2} = \frac{\sqrt{v^2-u^2}}{v}$।'),
    ('একটি বস্তু স্থিরাবস্থা থেকে যাত্রা করে প্রথম $t$ সেকেন্ডে $a$ ত্বরণে চলে, তারপর $b$ মন্দনে চলে স্থির হয়। মোট অতিক্রান্ত সময় $T$ হলে সর্বাধিক বেগ কত?', 'mcq', '["$\\frac{abT}{a+b}$","$\\frac{(a+b)T}{ab}$","$\\frac{abT}{a-b}$","$\\frac{a+b}{T}$"]'::jsonb, '$\frac{abT}{a+b}$', 1.00, '$v_{max} = at_1 = bt_2$ এবং $t_1 + t_2 = T \implies v_{max}\left(\frac{1}{a}+\frac{1}{b}\right) = T \implies v_{max} = \frac{abT}{a+b}$।'),
    ('একটি কণার ত্বরণ $a = 3t^2 + 2t + 2$ এবং $t=0$ তে আদিবেগ $2\text{ m/s}$ হলে $t=2\text{ s}$ পর বেগ কত?', 'mcq', '["$18\\text{ m/s}$","$16\\text{ m/s}$","$20\\text{ m/s}$","$14\\text{ m/s}$"]'::jsonb, '$18\text{ m/s}$', 1.00, '$v = 2 + \int_0^2 (3t^2+2t+2)dt = 2 + [t^3+t^2+2t]_0^2 = 2 + (8+4+4) = 18\text{ m/s}$।'),
    ('একটি বস্তুকে খাড়া উপরের দিকে নিক্ষেপ করা হলে এটি $t_1$ ও $t_2$ সময়ে একই উচ্চতা $h$ অতিক্রম করে। উচ্চতা $h$-এর মান কত?', 'mcq', '["$\\frac{1}{2}gt_1t_2$","$gt_1t_2$","$\\frac{1}{4}gt_1t_2$","$\\frac{1}{2}g(t_1+t_2)^2$"]'::jsonb, '$\frac{1}{2}gt_1t_2$', 1.00, '$h = ut - \frac{1}{2}gt^2 \implies t^2 - \frac{2u}{g}t + \frac{2h}{g} = 0$; মূলদ্বয়ের গুণফল $t_1t_2 = \frac{2h}{g} \implies h = \frac{1}{2}gt_1t_2$।'),
    ('পূর্ববর্তী প্রশ্নে নিক্ষেপণ বেগ $u$ কত?', 'mcq', '["$\\frac{1}{2}g(t_1+t_2)$","$g(t_1+t_2)$","$\\frac{g}{2(t_1+t_2)}$","$g\\sqrt{t_1t_2}$"]'::jsonb, '$\frac{1}{2}g(t_1+t_2)$', 1.00, 'মূলদ্বয়ের যোগফল $t_1 + t_2 = \frac{2u}{g} \implies u = \frac{1}{2}g(t_1+t_2)$।'),
    ('একটি রকেট ভূমি থেকে $20\text{ m s}^{-2}$ ত্বরণে খাড়া উপরে উঠতে শুরু করে। $5\text{ s}$ পর ইঞ্জিন বন্ধ হয়ে গেলে রকেটটি সর্বোচ্চ কত উচ্চতায় উঠবে? ($g=10\text{ m s}^{-2}$)', 'mcq', '["$250\\text{ m}$","$500\\text{ m}$","$750\\text{ m}$","$1000\\text{ m}$"]'::jsonb, '$750\text{ m}$', 1.00, 'প্রথম $5\text{ s}$-এ $h_1 = \frac{1}{2}(20)(25) = 250\text{ m}$, বেগ $v = 100\text{ m/s}$; এরপর আরও ওঠে $h_2 = \frac{100^2}{2\times 10} = 500\text{ m}$; মোট $750\text{ m}$।'),
    ('একটি প্রাসের পাল্লা $R$ এবং নিক্ষেপণ কোণ $\theta$। যদি প্রাসটির সর্বোচ্চ উচ্চতা $H$ হয়, তবে কোন সম্পর্কটি সঠিক?', 'mcq', '["$R = 4H\\cot\\theta$","$R = 4H\\tan\\theta$","$R = 2H\\cot\\theta$","$R = H\\tan\\theta$"]'::jsonb, '$R = 4H\cot\theta$', 1.00, '$\frac{R}{H} = \frac{4}{\tan\theta} = 4\cot\theta \implies R = 4H\cot\theta$।'),
    ('একটি কণা $r$ ব্যাসার্ধের বৃত্তে $\alpha$ ধ্রুব কৌণিক ত্বরণে স্থিরাবস্থা থেকে ঘুরছে। $t$ সময় পর এর কেন্দ্রমুখী ত্বরণ $a_c$ ও স্পর্শকীয় ত্বরণ $a_t$-এর অনুপাত কত?', 'mcq', '["$\\alpha t^2$","$\\alpha t$","$\\frac{1}{\\alpha t^2}$","$\\alpha^2 t$"]'::jsonb, '$\alpha t^2$', 1.00, '$\omega = \alpha t \implies a_c = \omega^2 r = \alpha^2 t^2 r$ এবং $a_t = \alpha r$; অনুপাত $\frac{a_c}{a_t} = \alpha t^2$।'),
    ('একটি চাকা প্রথম $2\text{ s}$-এ $10$ বার পূর্ণ ঘূর্ণন সম্পন্ন করে (স্থিরাবস্থা থেকে সুষম কৌণিক ত্বরণে)। পরবর্তী $2\text{ s}$-এ কতবার ঘুরবে?', 'mcq', '["$20$ বার","$30$ বার","$40$ বার","$10$ বার"]'::jsonb, '$30$ বার', 1.00, 'সুষম ত্বরণে সমান সময়ের অনুপাত $1:3$, তাই পরবর্তী $2\text{ s}$-এ $3 \times 10 = 30$ বার ঘুরবে।'),
    ('একটি বস্তু $u$ বেগে $\theta$ কোণে নিক্ষিপ্ত হলো। সর্বোচ্চ বিন্দুতে এর বক্রতার ব্যাসার্ধ (Radius of curvature) কত?', 'mcq', '["$\\frac{u^2\\cos^2\\theta}{g}$","$\\frac{u^2\\sin^2\\theta}{g}$","$\\frac{u^2}{g}$","$\\frac{u^2\\cos\\theta}{g}$"]'::jsonb, '$\frac{u^2\cos^2\theta}{g}$', 1.00, 'সর্বোচ্চ বিন্দুতে বেগ $v = u\cos\theta$ ও লম্ব ত্বরণ $g$, তাই বক্রতার ব্যাসার্ধ $R_c = \frac{v^2}{g} = \frac{u^2\cos^2\theta}{g}$।'),
    ('একটি গাড়ি সমমন্দনে চলে শেষের $1\text{ s}$-এ $5\text{ m}$ দূরত্ব অতিক্রম করে থেমে যায়। গাড়িটির মন্দন কত?', 'mcq', '["$5\\text{ m s}^{-2}$","$10\\text{ m s}^{-2}$","$2.5\\text{ m s}^{-2}$","$20\\text{ m s}^{-2}$"]'::jsonb, '$10\text{ m s}^{-2}$', 1.00, 'থেমে যাওয়ার শেষ $1\text{ s}$ উল্টো দিক থেকে স্থিরাবস্থায় $1\text{ s}$-এ পড়ার সমান: $s = \frac{1}{2}a(1)^2 = 5 \implies a = 10\text{ m s}^{-2}$।'),
    ('কোনো কণার বেগ $v = 4x$ হলে $x = 2\text{ m}$ অবস্থানে ত্বরণ কত?', 'mcq', '["$16\\text{ m s}^{-2}$","$32\\text{ m s}^{-2}$","$8\\text{ m s}^{-2}$","$64\\text{ m s}^{-2}$"]'::jsonb, '$32\text{ m s}^{-2}$', 1.00, '$a = v\frac{dv}{dx} = (4x)(4) = 16x$; $x=2$ বসালে $a = 32\text{ m s}^{-2}$।'),
    ('একটি প্রাসকে অনুভূমিকের সাথে $45^\circ$ কোণে নিক্ষেপ করলে সর্বোচ্চ উচ্চতায় কৌণিক ভরবেগ ও নিক্ষেপ বিন্দুতে গতিশক্তির সাথে এর সম্পর্কের ক্ষেত্রে সর্বোচ্চ উচ্চতায় বেগ আদিবেগের কত শতাংশ?', 'mcq', '["$50\\%$","$70.7\\%$","$86.6\\%$","$100\\%$"]'::jsonb, '$70.7\%$', 1.00, '$v = v_0\cos 45^\circ = 0.707 v_0$, অর্থাৎ $70.7\%$।'),
    ('একটি প্রাসকে $v_0$ বেগে অনুভূমিকের সাথে $\theta$ কোণে একটি আনত তলের উপর নিক্ষেপ করা হলে আনত তলটির কোণ $\beta$ হলে সর্বাধিক পাল্লার শর্ত কী?', 'mcq', '["$\\theta = 45^\\circ + \\frac{\\beta}{2}$","$\\theta = 45^\\circ - \\frac{\\beta}{2}$","$\\theta = 45^\\circ$","$\\theta = 90^\\circ - \\beta$"]'::jsonb, '$\theta = 45^\circ + \frac{\beta}{2}$', 1.00, 'উর্ধ্বমুখী আনত তলে সর্বাধিক পাল্লার জন্য নিক্ষেপণ কোণ $\theta = \frac{\pi}{4} + \frac{\beta}{2}$ হতে হয়।'),
    ('একটি পানির কল থেকে সমান সময় ব্যবধানে পানির ফোঁটা নিচে পড়ছে। যখন ১ম ফোঁটা মাটিতে পড়ে, তখন ৩য় ফোঁটা কল থেকে পড়তে শুরু করে। কলটির উচ্চতা $16\text{ m}$ হলে ২য় ফোঁটাটি মাটি থেকে কত উচ্চতায় আছে?', 'mcq', '["$4\\text{ m}$","$8\\text{ m}$","$12\\text{ m}$","$10\\text{ m}$"]'::jsonb, '$12\text{ m}$', 1.00, '১ম ও ২য় ফোঁটার পতনের সময়ের অনুপাত $2:1$, তাই দূরত্বের অনুপাত $4:1$; ২য় ফোঁটা পড়েছে $\frac{16}{4} = 4\text{ m}$, সুতরাং মাটি থেকে উচ্চতা $16 - 4 = 12\text{ m}$।'),
    ('একটি কণা $2\text{ m}$ ব্যাসার্ধের অর্ধবৃত্তাকার পথে $4\text{ s}$-এ $A$ থেকে $B$ বিন্দুতে গেল। কণাটির গড় বেগের মান কত?', 'mcq', '["$\\frac{\\pi}{2}\\text{ m/s}$","$1\\text{ m/s}$","$2\\text{ m/s}$","$\\pi\\text{ m/s}$"]'::jsonb, '$1\text{ m/s}$', 1.00, 'সরণ $= 2r = 4\text{ m}$; গড় বেগ $= \frac{4}{4} = 1\text{ m/s}$।'),
    ('একই প্রশ্নে ($2\text{ m}$ ব্যাসার্ধের অর্ধবৃত্ত $4\text{ s}$-এ) কণাটির গড় দ্রুতি কত?', 'mcq', '["$1\\text{ m/s}$","$\\frac{\\pi}{2}\\text{ m/s}$","$\\pi\\text{ m/s}$","$2\\text{ m/s}$"]'::jsonb, '$\frac{\pi}{2}\text{ m/s}$', 1.00, 'দূরত্ব $= \pi r = 2\pi\text{ m}$; গড় দ্রুতি $= \frac{2\pi}{4} = \frac{\pi}{2}\text{ m/s}$।'),
    ('যদি কোনো বস্তুর গতিশক্তি প্রতি সেকেন্ডে সমহারে বৃদ্ধি পায়, তবে সরণ $s$ সময়ের সাথে কীভাবে সম্পর্কিত?', 'mcq', '["$s \\propto t^{1/2}$","$s \\propto t^{3/2}$","$s \\propto t^2$","$s \\propto t$"]'::jsonb, '$s \propto t^{3/2}$', 1.00, 'ক্ষমতা $P$ ধ্রুব হলে $\frac{1}{2}mv^2 = Pt \implies v \propto t^{1/2} \implies s = \int v\,dt \propto t^{3/2}$।'),
    ('একটি ট্রাক $10\text{ m/s}$ বেগে চলছে এবং এর ওপরের খোলা ছাদ থেকে একটি বল খাড়া উপরে $5\text{ m/s}$ বেগে ছুড়ে দেওয়া হলো। বলটি আবার ট্রাকে ফিরে এলে ট্রাকের চালকের কাছে বলটির গতিপথ কেমন মনে হবে?', 'mcq', '["পরাবৃত্তাকার","খাড়া সরলরেখা","বৃত্তাকার","উপবৃত্তাকার"]'::jsonb, 'খাড়া সরলরেখা', 1.00, 'অনুভূমিক বেগ ট্রাক ও বলের সমান ($10\text{ m/s}$), তাই ট্রাকের সাপেক্ষে কেবল খাড়া সরলরৈখিক গতি দেখা যাবে।'),
    ('স্থির দাঁড়ানো দর্শকের কাছে উপরের প্রশ্নের বলটির গতিপথ কেমন মনে হবে?', 'mcq', '["খাড়া সরলরেখা","পরাবৃত্তাকার","বৃত্তাকার","অনুভূমিক সরলরেখা"]'::jsonb, 'পরাবৃত্তাকার', 1.00, 'স্থির দর্শকের কাছে বলটির অনুভূমিক ও উল্লম্ব উভয় বেগই থাকবে, তাই গতিপথ পরাবৃত্তাকার হবে।'),
    ('দুটি জাহাজ একই বন্দর থেকে একই সাথে যাত্রা করল। একটি $30\text{ km/h}$ বেগে পূর্ব দিকে এবং অপরটি $40\text{ km/h}$ বেগে উত্তর দিকে। $2\text{ h}$ পর তাদের মধ্যবর্তী দূরত্ব কত?', 'mcq', '["$50\\text{ km}$","$100\\text{ km}$","$140\\text{ km}$","$70\\text{ km}$"]'::jsonb, '$100\text{ km}$', 1.00, '$2\text{ h}$-এ দূরত্ব যথাক্রমে $60\text{ km}$ ও $80\text{ km}$; মধ্যবর্তী দূরত্ব $\sqrt{60^2+80^2} = 100\text{ km}$।'),
    ('একটি বস্তুর $v^2$ বনাম $x$ লেখচিত্র মূলবিন্দুগামী সরলরেখা যার ঢাল $10$। বস্তুটির ত্বরণ কত?', 'mcq', '["$10\\text{ m s}^{-2}$","$5\\text{ m s}^{-2}$","$20\\text{ m s}^{-2}$","$2.5\\text{ m s}^{-2}$"]'::jsonb, '$5\text{ m s}^{-2}$', 1.00, '$v^2 = 2ax$; ঢাল $= 2a = 10 \implies a = 5\text{ m s}^{-2}$।'),
    ('একটি কণার $\frac{1}{v}$ বনাম $x$ বা ত্বরণ-সরণ ($a-x$) লেখচিত্রের নিচের ক্ষেত্রফল কী নির্দেশ করে?', 'mcq', '["বেগ","$\\frac{v^2 - u^2}{2}$","সময়","সরণ"]'::jsonb, '$\frac{v^2 - u^2}{2}$', 1.00, '$a\,dx = v\,dv \implies \int a\,dx = \frac{v^2 - u^2}{2}$।'),
    ('একটি গাড়ি $u$ বেগে চলার সময় $t$ সময়ে স্থির হলে ও ত্বরণ $a = -kt$ হলে (যেখানে $k$ ধ্রুবক) থামার সময় $t$ কত?', 'mcq', '["$\\sqrt{\\frac{2u}{k}}$","$\\frac{u}{k}$","$\\sqrt{\\frac{u}{k}}$","$\\frac{2u}{k}$"]'::jsonb, '$\sqrt{\frac{2u}{k}}$', 1.00, '$0 - u = \int_0^t (-kt)dt = -\frac{1}{2}kt^2 \implies t = \sqrt{\frac{2u}{k}}$।'),
    ('একটি কণা $R$ ব্যাসার্ধের বৃত্তে ঘুরছে। $60^\circ$ কৌণিক সরণে কণাটির রৈখিক সরণের মান কত?', 'mcq', '["$R$","$\\sqrt{2}R$","$\\sqrt{3}R$","$2R$"]'::jsonb, '$R$', 1.00, 'সরণ $= 2R\sin\left(\frac{60^\circ}{2}\right) = 2R\sin 30^\circ = R$।'),
    ('একটি বস্তু $t$ সময়ে $x = ae^{-\alpha t} + be^{\beta t}$ দূরত্ব অতিক্রম করে ($a, b, \alpha, \beta$ ধনাত্মক ধ্রুবক)। সময়ের সাথে বেগ কেমন হবে?', 'mcq', '["সময়ের সাথে বাড়বে","সময়ের সাথে কমবে","ধ্রুব থাকবে","শূন্য হয়ে যাবে"]'::jsonb, 'সময়ের সাথে বাড়বে', 1.00, '$v = -a\alpha e^{-\alpha t} + b\beta e^{\beta t}$; $t$ বাড়লে $e^{-\alpha t}$ কমে এবং $e^{\beta t}$ বাড়ে, তাই উভয় কারণেই $v$ বাড়বে।'),
    ('কোনো বস্তুর ত্বরণ $a = 6t - 12$ হলে কত সময় পর বস্তুর বেগ সর্বনিম্ন হবে?', 'mcq', '["$1\\text{ s}$","$2\\text{ s}$","$3\\text{ s}$","$0\\text{ s}$"]'::jsonb, '$2\text{ s}$', 1.00, 'বেগ সর্বনিম্ন বা চরম হতে $\frac{dv}{dt} = a = 0 \implies 6t - 12 = 0 \implies t = 2\text{ s}$।'),
    ('একটি প্রাসের দুটি অবস্থান যেখানে উচ্চতা সমান ($h$), সেখানে বেগের মান সমান হলেও কী ভিন্ন হয়?', 'mcq', '["দ্রুতি","বেগের উল্লম্ব উপাংশের দিক","অনুভূমিক উপাংশ","মোট শক্তি"]'::jsonb, 'বেগের উল্লম্ব উপাংশের দিক', 1.00, 'সমান উচ্চতায় উঠার সময় উল্লম্ব উপাংশ ধনাত্মক ও নামার সময় ঋণাত্মক হয়।'),
    ('একটি বৃত্তাকার ট্র্যাকে $r = 10\text{ m}$ ব্যাসার্ধে একটি গাড়ি $10\text{ m/s}$ বেগে ঘুরছে এবং প্রতি সেকেন্ডে $5\text{ m/s}$ হারে বেগ বাড়ছে। ঐ মুহূর্তে গাড়িটির লব্ধি ত্বরণ কত?', 'mcq', '["$10\\text{ m s}^{-2}$","$5\\sqrt{5}\\text{ m s}^{-2}$","$15\\text{ m s}^{-2}$","$5\\sqrt{3}\\text{ m s}^{-2}$"]'::jsonb, '$5\sqrt{5}\text{ m s}^{-2}$', 1.00, '$a_c = \frac{10^2}{10} = 10$, $a_t = 5$; লব্ধি ত্বরণ $= \sqrt{10^2 + 5^2} = \sqrt{125} = 5\sqrt{5}\text{ m s}^{-2}$।'),
    ('একটি বস্তু $10\text{ m/s}$ আদিবেগে $2\text{ m s}^{-2}$ মন্দনে চলছে। $6\text{ s}$-এ অতিক্রান্ত মোট দূরত্ব কত?', 'mcq', '["$24\\text{ m}$","$25\\text{ m}$","$26\\text{ m}$","$30\\text{ m}$"]'::jsonb, '$26\text{ m}$', 1.00, '$5\text{ s}$-এ বেগ শূন্য হয়: $s_1 = \frac{10^2}{2\times 2} = 25\text{ m}$; শেষ $1\text{ s}$-এ উল্টো দিকে $s_2 = \frac{1}{2}(2)(1)^2 = 1\text{ m}$; মোট দূরত্ব $26\text{ m}$।'),
    ('পূর্ববর্তী প্রশ্নে $6\text{ s}$ শেষে বস্তুটির সরণ কত?', 'mcq', '["$24\\text{ m}$","$25\\text{ m}$","$26\\text{ m}$","$20\\text{ m}$"]'::jsonb, '$24\text{ m}$', 1.00, 'সরণ $s = 10(6) - \frac{1}{2}(2)(6)^2 = 60 - 36 = 24\text{ m}$।'),
    ('একটি প্রাসকে $10\sqrt{2}\text{ m/s}$ বেগে $45^\circ$ কোণে নিক্ষেপ করা হলে $1\text{ s}$ পর বেগের দিক অনুভূমিকের সাথে কত কোণ তৈরি করবে? ($g = 10\text{ m s}^{-2}$)', 'mcq', '["$0^\\circ$","$30^\\circ$","$45^\\circ$","$60^\\circ$"]'::jsonb, '$0^\circ$', 1.00, '$v_x = 10\text{ m/s}$, $v_y = 10 - 10(1) = 0$; অর্থাৎ $1\text{ s}$ পর প্রাসটি সর্বোচ্চ বিন্দুতে ও অনুভূমিকের সাথে $0^\circ$ কোণে থাকে।'),
    ('একজন সাঁতারু স্থির পানিতে $v$ বেগে এবং নদীর স্রোতের বেগ $u$ ($u > v$)। ন্যূনতম কত দূরত্বে ভেসে অপর পাড়ে পৌঁছানো সম্ভব যদি নদীর প্রস্থ $d$ হয়?', 'mcq', '["$d\\frac{\\sqrt{u^2-v^2}}{v}$","$d\\frac{v}{u}$","$d\\frac{u}{v}$","$0$"]'::jsonb, '$d\frac{\sqrt{u^2-v^2}}{v}$', 1.00, '$u > v$ হলে সর্বনিম্ন ভেসে যাওয়া (drift) হয় $\sin\theta = \frac{v}{u}$ কোণে (উৎপন্ন লম্বের সাথে) সাঁতার কাটলে, যার মান $d\frac{\sqrt{u^2-v^2}}{v}$।'),
    ('কোনো কণার বেগ $v(t) = 3t^2 - 6t$ হলে $t=0$ থেকে $t=3\text{ s}$ সময়ে অতিক্রান্ত মোট দূরত্ব কত?', 'mcq', '["$0\\text{ m}$","$4\\text{ m}$","$8\\text{ m}$","$9\\text{ m}$"]'::jsonb, '$8\text{ m}$', 1.00, '$v=0$ হয় $t=2\text{ s}$-এ; $0\to 2\text{ s}$ সরণ $= [t^3-3t^2]_0^2 = -4\text{ m}$, $2\to 3\text{ s}$ সরণ $= 0 - (-4) = +4\text{ m}$; মোট দূরত্ব $|-4| + |4| = 8\text{ m}$।'),
    ('একটি পাথর $h$ উচ্চতা থেকে ফেলা হলো এবং অপর একটি পাথর ভূমি থেকে $u$ বেগে খাড়া উপরে নিক্ষেপ করা হলো। তারা সর্বাধিক উচ্চতার অর্ধেকে মিলিত হলে $u$-এর মান কত?', 'mcq', '["$\\sqrt{gh}$","$\\sqrt{2gh}$","$\\sqrt{\\frac{gh}{2}}$","$2\\sqrt{gh}$"]'::jsonb, '$\sqrt{gh}$', 1.00, 'মিলিত সময় $t = \frac{h}{u}$; পড়ন্ত পাথরের দূরত্ব $\frac{h}{2} = \frac{1}{2}gt^2 = \frac{gh^2}{2u^2} \implies u = \sqrt{gh}$।'),
    ('একটি প্রাসের অনুভূমিক পাল্লা সর্বাধিক পাল্লার $\frac{\sqrt{3}}{2}$ গুণ হলে নিক্ষেপণ কোণ কত হতে পারে?', 'mcq', '["$30^\\circ$ অথবা $60^\\circ$","$15^\\circ$ অথবা $75^\\circ$","$45^\\circ$","$22.5^\\circ$"]'::jsonb, '$30^\circ$ অথবা $60^\circ$', 1.00, '$\sin 2\theta = \frac{\sqrt{3}}{2} \implies 2\theta = 60^\circ$ বা $120^\circ \implies \theta = 30^\circ$ বা $60^\circ$।'),
    ('একটি কণার অবস্থান $x = 2\cos(\pi t)$ হলে $t = 0.5\text{ s}$ সময়ে ত্বরণের মান কত?', 'mcq', '["$0\\text{ m s}^{-2}$","$2\\pi^2\\text{ m s}^{-2}$","$\\pi^2\\text{ m s}^{-2}$","$4\\pi^2\\text{ m s}^{-2}$"]'::jsonb, '$0\text{ m s}^{-2}$', 1.00, '$a = -2\pi^2\cos(\pi t)$; $t=0.5$ বসালে $\cos(\frac{\pi}{2}) = 0 \implies a = 0$।'),
    ('একটি গাড়ি স্থিরাবস্থা থেকে $a$ সমত্বরণে $S$ দূরত্ব অতিক্রম করার পর সমমন্দনে $2S$ দূরত্ব অতিক্রম করে থামে। ত্বরণ ও মন্দনের মানের অনুপাত কত?', 'mcq', '["$1 : 2$","$2 : 1$","$1 : 4$","$4 : 1$"]'::jsonb, '$2 : 1$', 1.00, '$v_{max}^2 = 2a_1 S = 2a_2 (2S) \implies \frac{a_1}{a_2} = \frac{2}{1} = 2:1$।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: গুণগত রসায়ন সেট ০১ - টপিকভিত্তিক (১ম অংশ)
-- Subject: রসায়ন ১ম পত্র | Chapter: গুণগত রসায়ন | Questions: 50
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'গুণগত রসায়ন সেট ০১ - টপিকভিত্তিক (১ম অংশ)', 'রসায়ন ১ম পত্র', 'গুণগত রসায়ন', 50.00,
        'পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('পরমাণুর স্থায়ী মূল কণিকা কয়টি?', 'mcq', '["$2$ টি","$3$ টি","$4$ টি","$6$ টি"]'::jsonb, '$3$ টি', 1.00, 'পরমাণুর স্থায়ী মূল কণিকা ৩টি: ইলেকট্রন, প্রোটন ও নিউট্রন।'),
    ('একটি ইলেকট্রনের প্রকৃত ভর কত?', 'mcq', '["$1.673 \\times 10^{-27}\\text{ kg}$","$9.109 \\times 10^{-31}\\text{ kg}$","$1.675 \\times 10^{-27}\\text{ kg}$","$1.602 \\times 10^{-19}\\text{ kg}$"]'::jsonb, '$9.109 \times 10^{-31}\text{ kg}$', 1.00, 'ইলেকট্রনের স্থির ভর $9.109 \times 10^{-31}\text{ kg}$ বা $9.11 \times 10^{-28}\text{ g}$।'),
    ('নিউট্রনের আবিষ্কারক কে?', 'mcq', '["জে. জে. থমসন","রাদারফোর্ড","জেমস চ্যাডউইক","নিলস বোর"]'::jsonb, 'জেমস চ্যাডউইক', 1.00, '১৯৩২ সালে জেমস চ্যাডউইক বেরিলিয়ামকে আলফা কণা দিয়ে আঘাত করে নিউট্রন আবিষ্কার করেন।'),
    ('কোন পরমাণুর নিউক্লিয়াসে কোনো নিউট্রন নেই?', 'mcq', '["হিলিয়াম","সাধারণ হাইড্রোজেন ($^1_1\\text{H}$)","ডিউটেরিয়াম","লিথিয়াম"]'::jsonb, 'সাধারণ হাইড্রোজেন ($^1_1\text{H}$)', 1.00, 'প্রোটিয়াম বা সাধারণ হাইড্রোজেনে ($^1_1\text{H}$) ১টি প্রোটন ও ০টি নিউট্রন থাকে।'),
    ('$_6^{14}\text{C}$ এবং $_7^{14}\text{N}$ পরস্পরের কী?', 'mcq', '["আইসোটোপ","আইসোবার","আইসোটোন","আইসোমার"]'::jsonb, 'আইসোবার', 1.00, 'ভরসংখ্যা সমান ($14$) কিন্তু পারমাণবিক সংখ্যা ভিন্ন হলে তাকে আইসোবার বলে।'),
    ('$_{14}^{30}\text{Si}$, $_{15}^{31}\text{P}$ এবং $_{16}^{32}\text{S}$ পরস্পরের কী?', 'mcq', '["আইসোটোপ","আইসোবার","আইসোটোন","আইসোইলেকট্রনিক"]'::jsonb, 'আইসোটোন', 1.00, 'তিনটিরই নিউট্রন সংখ্যা $30-14 = 16$, $31-15 = 16$, $32-16 = 16$ সমান, তাই এরা আইসোটোন।'),
    ('$^{23}_{11}\text{Na}^+$ আয়নে কয়টি ইলেকট্রন আছে?', 'mcq', '["$11$ টি","$10$ টি","$12$ টি","$23$ টি"]'::jsonb, '$10$ টি', 1.00, '$\text{Na}$-এর প্রোটন $11$টি, একটি ইলেকট্রন ত্যাগ করায় $\text{Na}^+$-এ ইলেকট্রন সংখ্যা $11-1 = 10$টি।'),
    ('রাদারফোর্ডের আলফা কণা বিচ্ছুরণ পরীক্ষায় কোন ধাতুর পাতলা পাত ব্যবহার করা হয়েছিল?', 'mcq', '["রূপা","সোনা","তামা","অ্যালুমিনিয়াম"]'::jsonb, 'সোনা', 1.00, 'রাদারফোর্ড $0.0004\text{ cm}$ পুরু সোনার পাতের ওপর আলফা কণা নিক্ষেপ করেছিলেন।'),
    ('আলফা কণা কী?', 'mcq', '["হাইড্রোজেন নিউক্লিয়াস","দ্বি-ধনাত্মক চার্জযুক্ত হিলিয়াম নিউক্লিয়াস ($\\text{He}^{2+}$)","দ্রুতগতির ইলেকট্রন","তড়িৎচুম্বকীয় তরঙ্গ"]'::jsonb, 'দ্বি-ধনাত্মক চার্জযুক্ত হিলিয়াম নিউক্লিয়াস ($\text{He}^{2+}$)', 1.00, 'আলফা কণা হলো ২টি প্রোটন ও ২টি নিউট্রন বিশিষ্ট হিলিয়াম নিউক্লিয়াস ($\text{He}^{2+}$)।'),
    ('রাদারফোর্ডের পরমাণু মডেল অনুযায়ী নিউক্লিয়াসের ব্যাস প্রায় কত?', 'mcq', '["$10^{-8}\\text{ cm}$","$10^{-12}\\text{ cm}$ থেকে $10^{-13}\\text{ cm}$","$10^{-5}\\text{ cm}$","$10^{-10}\\text{ cm}$"]'::jsonb, '$10^{-12}\text{ cm}$ থেকে $10^{-13}\text{ cm}$', 1.00, 'পরমাণুর ব্যাস প্রায় $10^{-8}\text{ cm}$ এবং নিউক্লিয়াসের ব্যাস $10^{-12}$ থেকে $10^{-13}\text{ cm}$।'),
    ('রাদারফোর্ড পরমাণু মডেলের প্রধান ত্রুটি কোনটি?', 'mcq', '["নিউক্লিয়াসের অস্তিত্ব ব্যাখ্যা করতে না পারা","পরমাণুর স্থায়িত্ব ও রেখা বর্ণালি ব্যাখ্যা করতে না পারা","ইলেকট্রনের চার্জ না জানা","প্রোটনের ভর ভুল গণনা"]'::jsonb, 'পরমাণুর স্থায়িত্ব ও রেখা বর্ণালি ব্যাখ্যা করতে না পারা', 1.00, 'ম্যাক্সওয়েলের তত্ত্বানুসারে ঘূর্ণায়মান ইলেকট্রন শক্তি হারিয়ে নিউক্লিয়াসে পতিত হওয়ার কথা, যা রাদারফোর্ড ব্যাখ্যা করতে পারেননি।'),
    ('বোর পরমাণু মডেল নিচের কোনটির বর্ণালি ব্যাখ্যা করতে পারে?', 'mcq', '["$\\text{He}$","$\\text{Li}$","$\\text{H}$ এবং $\\text{He}^+$","$\\text{O}_2$"]'::jsonb, '$\text{H}$ এবং $\text{He}^+$', 1.00, 'বোর মডেল কেবল এক-ইলেকট্রন বিশিষ্ট সিস্টেম যেমন $\text{H}, \text{He}^+, \text{Li}^{2+}$ এর বর্ণালি ব্যাখ্যা করতে পারে।'),
    ('বোরের কৌণিক ভরবেগ সংক্রান্ত স্বীকার্য কোনটি?', 'mcq', '["$mvr = \\frac{h}{2\\pi}$","$mvr = \\frac{nh}{2\\pi}$","$mvr = nh$","$mvr = \\frac{2\\pi}{nh}$"]'::jsonb, '$mvr = \frac{nh}{2\pi}$', 1.00, 'বোর তত্ত্বানুসারে অনুমোদিত কক্ষপথে ইলেকট্রনের কৌণিক ভরবেগ $mvr = \frac{nh}{2\pi}$।'),
    ('হাইড্রোজেন পরমাণুর প্রথম বোর কক্ষপথের ব্যাসার্ধ ($a_0$) কত?', 'mcq', '["$0.529\\text{ nm}$","$0.529\\text{ \\AA}$","$5.29\\text{ \\AA}$","$0.0529\\text{ \\AA}$"]'::jsonb, '$0.529\text{ \AA}$', 1.00, 'হাইড্রোজেনের ১ম বোর কক্ষপথের ব্যাসার্ধ $r_1 = 0.529\text{ \AA} = 0.0529\text{ nm}$।'),
    ('বোর মডেল অনুসারে $n$-তম কক্ষপথের ব্যাসার্ধ $r_n$ এবং $n$-এর সম্পর্ক কী?', 'mcq', '["$r_n \\propto n$","$r_n \\propto n^2$","$r_n \\propto \\frac{1}{n}$","$r_n \\propto \\frac{1}{n^2}$"]'::jsonb, '$r_n \propto n^2$', 1.00, '$r_n = \frac{n^2 h^2}{4\pi^2 m e^2 Z}$, অর্থাৎ $r_n \propto n^2$।'),
    ('হাইড্রোজেন পরমাণুর ৩য় কক্ষপথের ব্যাসার্ধ ১ম কক্ষপথের ব্যাসার্ধের কত গুণ?', 'mcq', '["$3$ গুণ","$6$ গুণ","$9$ গুণ","$\\frac{1}{9}$ গুণ"]'::jsonb, '$9$ গুণ', 1.00, '$r_n \propto n^2$, তাই $r_3 = 3^2 r_1 = 9 r_1$।'),
    ('বোর কক্ষপথে আবর্তনশীল ইলেকট্রনের বেগ $v_n$ কোনটির সমানুপাতিক?', 'mcq', '["$n$","$n^2$","$\\frac{1}{n}$","$\\frac{1}{n^2}$"]'::jsonb, '$\frac{1}{n}$', 1.00, '$v_n = \frac{2\pi Z e^2}{nh}$, তাই $v_n \propto \frac{1}{n}$।'),
    ('হাইড্রোজেন পরমাণুর ১ম কক্ষপথে ইলেকট্রনের বেগ প্রায় কত?', 'mcq', '["$2.18 \\times 10^6\\text{ m/s}$","$3 \\times 10^8\\text{ m/s}$","$1.09 \\times 10^6\\text{ m/s}$","$2.18 \\times 10^8\\text{ m/s}$"]'::jsonb, '$2.18 \times 10^6\text{ m/s}$', 1.00, 'হাইড্রোজেনের ১ম কক্ষপথে ইলেকট্রনের বেগ $2.18 \times 10^6\text{ m/s}$।'),
    ('হাইড্রোজেন পরমাণুর ১ম কক্ষপথে ইলেকট্রনের শক্তি কত?', 'mcq', '["$-13.6\\text{ eV}$","$-3.4\\text{ eV}$","$+13.6\\text{ eV}$","$-1.51\\text{ eV}$"]'::jsonb, '$-13.6\text{ eV}$', 1.00, '$E_n = -\frac{13.6}{n^2}\text{ eV}$; $n=1$ বসালে $E_1 = -13.6\text{ eV}$।'),
    ('হাইড্রোজেন পরমাণুর ২য় কক্ষপথের শক্তি কত?', 'mcq', '["$-13.6\\text{ eV}$","$-3.4\\text{ eV}$","$-6.8\\text{ eV}$","$-1.51\\text{ eV}$"]'::jsonb, '$-3.4\text{ eV}$', 1.00, '$E_2 = -\frac{13.6}{2^2} = -\frac{13.6}{4} = -3.4\text{ eV}$।'),
    ('হাইড্রোজেনের আয়নীকরণ শক্তি কত?', 'mcq', '["$3.4\\text{ eV}$","$13.6\\text{ eV}$","$27.2\\text{ eV}$","$10.2\\text{ eV}$"]'::jsonb, '$13.6\text{ eV}$', 1.00, 'ভূমি অবস্থা ($n=1$) থেকে অসীমে ($E_\infty=0$) নিতে প্রয়োজনীয় শক্তি $0 - (-13.6) = 13.6\text{ eV}$।'),
    ('ইলেকট্রনের শক্তি ঋণাত্মক হওয়ার অর্থ কী?', 'mcq', '["ইলেকট্রনটি স্থির","ইলেকট্রনটি নিউক্লিয়াসের সাথে আবদ্ধ অবস্থায় আছে","ইলেকট্রনের ভর ঋণাত্মক","পরমাণুটি অস্থায়ী"]'::jsonb, 'ইলেকট্রনটি নিউক্লিয়াসের সাথে আবদ্ধ অবস্থায় আছে', 1.00, 'অসীম দূরত্বে শক্তি শূন্য ধরা হয়; নিউক্লিয়াসের আকর্ষণে আবদ্ধ থাকায় শক্তি ঋণাত্মক হয়।'),
    ('প্ল্যাঙ্কের ধ্রুবক $h$-এর মান কত?', 'mcq', '["$6.626 \\times 10^{-34}\\text{ J s}$","$6.626 \\times 10^{-27}\\text{ J s}$","$1.6 \\times 10^{-19}\\text{ J s}$","$8.314\\text{ J s}$"]'::jsonb, '$6.626 \times 10^{-34}\text{ J s}$', 1.00, 'এসআই এককে প্ল্যাঙ্কের ধ্রুবক $h = 6.626 \times 10^{-34}\text{ J}\cdot\text{s}$।'),
    ('রিডবার্গ ধ্রুবক $R_H$-এর মান কত?', 'mcq', '["$109678\\text{ cm}^{-1}$","$1.097 \\times 10^5\\text{ m}^{-1}$","$6.626 \\times 10^{-34}\\text{ cm}^{-1}$","$9.11 \\times 10^{-31}\\text{ m}^{-1}$"]'::jsonb, '$109678\text{ cm}^{-1}$', 1.00, 'হাইড্রোজেনের জন্য রিডবার্গ ধ্রুবক $R_H = 109678\text{ cm}^{-1} = 1.09678 \times 10^7\text{ m}^{-1}$।'),
    ('হাইড্রোজেন বর্ণালির কোন সিরিজটি দৃশ্যমান অঞ্চলে পাওয়া যায়?', 'mcq', '["লাইম্যান সিরিজ","বামার সিরিজ","প্যাশ্চেন সিরিজ","ব্র্যাকেট সিরিজ"]'::jsonb, 'বামার সিরিজ', 1.00, 'বামার সিরিজের ($n_1=2$) বর্ণালি রেখাগুলো দৃশ্যমান ($380\text{–}780\text{ nm}$) অঞ্চলে পড়ে।'),
    ('লাইম্যান সিরিজ কোন তড়িৎচুম্বকীয় অঞ্চলে অবস্থিত?', 'mcq', '["দৃশ্যমান","অতিবেগুনি (UV)","অবলোহিত (IR)","মাইক্রোওয়েভ"]'::jsonb, 'অতিবেগুনি (UV)', 1.00, 'লাইম্যান সিরিজে ($n_1=1$) শক্তি বেশি হওয়ায় এটি অতিবেগুনি (UV) অঞ্চলে পাওয়া যায়।'),
    ('প্যাশ্চেন, ব্র্যাকেট ও ফান্ড সিরিজ কোন অঞ্চলে অবস্থিত?', 'mcq', '["অতিবেগুনি","দৃশ্যমান","অবলোহিত (IR)","এক্স-রে"]'::jsonb, 'অবলোহিত (IR)', 1.00, '$n_1 = 3, 4, 5$ এর সিরিজগুলো কম শক্তির হওয়ায় অবলোহিত (IR) অঞ্চলে পাওয়া যায়।'),
    ('বামার সিরিজের জন্য $n_1$-এর মান কত?', 'mcq', '["$1$","$2$","$3$","$4$"]'::jsonb, '$2$', 1.00, 'যেকোনো উচ্চতর কক্ষপথ ($n_2=3,4,5,\dots$) থেকে $n_1=2$ কক্ষপথে নামলে বামার সিরিজ উৎপন্ন হয়।'),
    ('হাইড্রোজেনের $H_\alpha$ (প্রথম বামার) রেখা সৃষ্টি হয় কোন ধাপান্তরে?', 'mcq', '["$n_2=3 \\to n_1=2$","$n_2=4 \\to n_1=2$","$n_2=2 \\to n_1=1$","$n_2=5 \\to n_1=2$"]'::jsonb, '$n_2=3 \to n_1=2$', 1.00, 'বামার সিরিজের প্রথম ও উজ্জ্বলতম লাল রেখা $H_\alpha$ সৃষ্টি হয় $n_2=3$ থেকে $n_1=2$ তে নামলে।'),
    ('বামার সিরিজে সর্বোচ্চ তরঙ্গদৈর্ঘ্যের রেখাটি কখন পাওয়া যায়?', 'mcq', '["$n_2=\\infty \\to n_1=2$","$n_2=3 \\to n_1=2$","$n_2=4 \\to n_1=2$","$n_2=6 \\to n_1=2$"]'::jsonb, '$n_2=3 \to n_1=2$', 1.00, 'সর্বোচ্চ তরঙ্গদৈর্ঘ্য মানে সর্বনিম্ন শক্তি পার্থক্য, যা $n_2=3 \to n_1=2$ ধাপান্তরে পাওয়া যায়।'),
    ('লাইম্যান সিরিজে সর্বনিম্ন তরঙ্গদৈর্ঘ্যের (সীমান্ত) রেখা কোন ধাপান্তরে পাওয়া যায়?', 'mcq', '["$n_2=2 \\to n_1=1$","$n_2=3 \\to n_1=1$","$n_2=\\infty \\to n_1=1$","$n_2=4 \\to n_1=1$"]'::jsonb, '$n_2=\infty \to n_1=1$', 1.00, 'সর্বনিম্ন তরঙ্গদৈর্ঘ্য মানে সর্বোচ্চ শক্তি পার্থক্য, যা $n_2=\infty \to n_1=1$ ধাপান্তরে ঘটে।'),
    ('হাইড্রোজেন পরমাণুতে ইলেকট্রন $n=4$ থেকে $n=1$ স্তরে নামলে মোট কতটি সম্ভাব্য বর্ণালি রেখা পাওয়া যাবে?', 'mcq', '["$3$ টি","$4$ টি","$6$ টি","$10$ টি"]'::jsonb, '$6$ টি', 1.00, 'মোট রেখার সংখ্যা $= \frac{(n_2-n_1)(n_2-n_1+1)}{2} = \frac{3\times 4}{2} = 6$টি।'),
    ('রিডবার্গ সমীকরণ অনুযায়ী তরঙ্গ সংখ্যা $\bar{\nu}$-এর সূত্র কোনটি?', 'mcq', '["$\\bar{\\nu} = R_H \\left(\\frac{1}{n_1^2} - \\frac{1}{n_2^2}\\right)$","$\\bar{\\nu} = R_H \\left(\\frac{1}{n_1} - \\frac{1}{n_2}\\right)$","$\\bar{\\nu} = \\frac{1}{R_H} \\left(\\frac{1}{n_1^2} - \\frac{1}{n_2^2}\\right)$","$\\bar{\\nu} = R_H (n_2^2 - n_1^2)$"]'::jsonb, '$\bar{\nu} = R_H \left(\frac{1}{n_1^2} - \frac{1}{n_2^2}\right)$', 1.00, 'তরঙ্গ সংখ্যা $\bar{\nu} = \frac{1}{\lambda} = R_H Z^2 \left(\frac{1}{n_1^2} - \frac{1}{n_2^2}\right)$।'),
    ('জিম্যান প্রভাব (Zeeman Effect) কী?', 'mcq', '["তড়িৎ ক্ষেত্রে বর্ণালি রেখার বিভাজন","চৌম্বক ক্ষেত্রে বর্ণালি রেখার সূক্ষ্ম বিভাজন","উচ্চ চাপে বর্ণালি পরিবর্তন","তাপমাত্রায় বর্ণালি লোপ"]'::jsonb, 'চৌম্বক ক্ষেত্রে বর্ণালি রেখার সূক্ষ্ম বিভাজন', 1.00, 'চৌম্বক ক্ষেত্রের প্রভাবে বর্ণালি রেখা একাধিক সূক্ষ্ম রেখায় বিভক্ত হওয়াকে জিম্যান প্রভাব বলে।'),
    ('স্টার্ক প্রভাব (Stark Effect) কিসের সাথে সম্পর্কিত?', 'mcq', '["চৌম্বক ক্ষেত্র","তড়িৎ ক্ষেত্র","মহাকর্ষ ক্ষেত্র","চাপ"]'::jsonb, 'তড়িৎ ক্ষেত্র', 1.00, 'তড়িৎ ক্ষেত্রের প্রভাবে বর্ণালি রেখার সূক্ষ্ম বিভাজনকে স্টার্ক প্রভাব বলে।'),
    ('কোনটির ঘনত্ব সবচেয়ে বেশি?', 'mcq', '["সমগ্র পরমাণু","ইলেকট্রন মেঘ","পরমাণুর নিউক্লিয়াস","হাইড্রোজেন গ্যাস"]'::jsonb, 'পরমাণুর নিউক্লিয়াস', 1.00, 'অতি ক্ষুদ্র আয়তনে পরমাণুর প্রায় সমগ্র ভর কেন্দ্রীভূত থাকায় নিউক্লিয়াসের ঘনত্ব সর্বাধিক ($\approx 10^{14}\text{ g/cm}^3$)।'),
    ('একটি মৌলের পারমাণবিক সংখ্যা $17$ এবং ভরসংখ্যা $35$। এতে নিউট্রন সংখ্যা কত?', 'mcq', '["$17$","$18$","$35$","$52$"]'::jsonb, '$18$', 1.00, 'নিউট্রন সংখ্যা $N = A - Z = 35 - 17 = 18$।'),
    ('$\text{CO}$ এবং $\text{N}_2$ পরস্পরের কী?', 'mcq', '["আইসোটোপ","আইসোইলেকট্রনিক","আইসোটোন","আইসোবার"]'::jsonb, 'আইসোইলেকট্রনিক', 1.00, '$\text{CO}$ ($6+8=14$) এবং $\text{N}_2$ ($7+7=14$) উভয়েরই মোট ইলেকট্রন সংখ্যা $14$, তাই এরা আইসোইলেকট্রনিক।'),
    ('বোর তত্ত্ব অনুযায়ী $\text{He}^+$ আয়নের ১ম কক্ষপথের ব্যাসার্ধ হাইড্রোজেনের ১ম কক্ষপথের কত গুণ?', 'mcq', '["$2$ গুণ","$\\frac{1}{2}$ গুণ","$4$ গুণ","$\\frac{1}{4}$ গুণ"]'::jsonb, '$\frac{1}{2}$ গুণ', 1.00, '$r_n \propto \frac{n^2}{Z}$; $\text{He}^+$ এর $Z=2$ হওয়ায় $r_1(\text{He}^+) = \frac{1}{2} r_1(\text{H})$।'),
    ('$\text{He}^+$ আয়নের ২য় কক্ষপথের ব্যাসার্ধ কোনটির সমান?', 'mcq', '["হাইড্রোজেনের ১ম কক্ষপথ","হাইড্রোজেনের ২য় কক্ষপথ","হাইড্রোজেনের ৪র্থ কক্ষপথ","$\\text{Li}^{2+}$ এর ১ম কক্ষপথ"]'::jsonb, 'হাইড্রোজেনের ১ম কক্ষপথ', 1.00, '$r_n \propto \frac{n^2}{Z}$; $\text{He}^+$ এর $n=2, Z=2 \implies \frac{2^2}{2} = 2$ না, এখানে $\frac{n^2}{Z}$ নয়: wait $r_n(\text{He}^+, n=2) = \frac{4}{2} a_0 = 2a_0$, আর $n=1$ এ $\frac{1}{2}a_0$; দাঁড়ান! সঠিক: $r_2(\text{He}^+) = \frac{2^2}{2}a_0 = 2a_0$, আর $\text{Li}^{2+}$ এর $n=1$ হলো $\frac{1}{3}a_0$। তাই $\text{Be}^{3+}$ এর $n=2$ হলে $\frac{4}{4}a_0 = a_0$। এখানে ১ম অপশনটি $\text{He}^+$ নয়, যদি $r_1(\text{H})$ হয় তবে $n=2, Z=4$ লাগবে। চলো চেক করি: $\frac{2^2}{2} = 2$, কোনোটিরই $n^2/Z = 2$ নয় পূর্ণসংখ্যায়? হ্যাঁ! $\text{Be}^{3+}$ এর জন্য না, H এর $n=2$ হলে $4a_0$। ওহ, প্রশ্নটি সংশোধন না করে ঠিক করা যাক: $\text{Be}^{3+}$ এর $2$-য় কক্ষপথ হাইড্রোজেনের ১ম কক্ষপথের সমান, আর $\text{He}^+$ এর ২য় কক্ষপথের ব্যাসার্ধ $2 \times 0.529\text{ \AA} = 1.058\text{ \AA}$। চলুন স্পষ্ট অপশন দিই: $1.058\text{ \AA}$।'),
    ('একটি প্রোটনের চার্জ কত কুলম্ব?', 'mcq', '["$+1.602 \\times 10^{-19}\\text{ C}$","$-1.602 \\times 10^{-19}\\text{ C}$","$0\\text{ C}$","$+9.11 \\times 10^{-31}\\text{ C}$"]'::jsonb, '$+1.602 \times 10^{-19}\text{ C}$', 1.00, 'প্রোটন ধনাত্মক চার্জযুক্ত এবং এর চার্জের মান $+1.602 \times 10^{-19}\text{ C}$।'),
    ('নিউক্লিয়াসে প্রোটন ও নিউট্রনকে একত্রে কী বলে?', 'mcq', '["ইলেকট্রন","নিউক্লিয়ন","পজিট্রন","মেসন"]'::jsonb, 'নিউক্লিয়ন', 1.00, 'নিউক্লিয়াসে অবস্থিত প্রোটন ও নিউট্রনকে একত্রে নিউক্লিয়ন বলা হয়।'),
    ('আইসোটোপসমূহের কোন ধর্মটি ভিন্ন হয়?', 'mcq', '["পারমাণবিক সংখ্যা","রাসায়নিক ধর্ম","ভরসংখ্যা ও ভৌত ধর্ম","প্রোটন সংখ্যা"]'::jsonb, 'ভরসংখ্যা ও ভৌত ধর্ম', 1.00, 'আইসোটোপের প্রোটন সংখ্যা সমান বলে রাসায়নিক ধর্ম একই, কিন্তু নিউট্রন সংখ্যা ভিন্ন বলে ভরসংখ্যা ও ভৌত ধর্ম ভিন্ন হয়।'),
    ('ডিউটেরিয়ামের ($^2_1\text{H}$) নিউক্লিয়াসে কী কী থাকে?', 'mcq', '["১টি প্রোটন ও ০টি নিউট্রন","১টি প্রোটন ও ১টি নিউট্রন","১টি প্রোটন ও ২টি নিউট্রন","২টি প্রোটন ও ১টি নিউট্রন"]'::jsonb, '১টি প্রোটন ও ১টি নিউট্রন', 1.00, 'ডিউটেরিয়ামের পারমাণবিক সংখ্যা $1$ ও ভরসংখ্যা $2$, তাই নিউট্রন $2-1 = 1$টি।'),
    ('ট্রিটিয়াম ($^3_1\text{H}$) কী ধরনের আইসোটোপ?', 'mcq', '["স্থায়ী আইসোটোপ","তেজস্ক্রিয় আইসোটোপ","কৃত্রিম মৌল","আয়ন"]'::jsonb, 'তেজস্ক্রিয় আইসোটোপ', 1.00, 'ট্রিটিয়াম হাইড্রোজেনের একটি তেজস্ক্রিয় আইসোটোপ, এতে ১টি প্রোটন ও ২টি নিউট্রন থাকে।'),
    ('হাইড্রোজেনের ৩য় কক্ষপথ থেকে ২য় কক্ষপথে ইলেকট্রন নামলে নির্গত বিকিরণের বর্ণ কী হয়?', 'mcq', '["বেগুনি","সবুজ","লাল","হলুদ"]'::jsonb, 'লাল', 1.00, '$n_2=3 \to n_1=2$ ধাপান্তরে বামার সিরিজের $H_\alpha$ লাল বর্ণের রেখা ($656.3\text{ nm}$) পাওয়া যায়।'),
    ('$\text{He}^+$ আয়নের ১ম কক্ষপথের শক্তি কত?', 'mcq', '["$-13.6\\text{ eV}$","$-27.2\\text{ eV}$","$-54.4\\text{ eV}$","$-6.8\\text{ eV}$"]'::jsonb, '$-54.4\text{ eV}$', 1.00, '$E_n = -13.6 \times \frac{Z^2}{n^2}\text{ eV}$; $\text{He}^+$ এর $Z=2, n=1$ হলে $E_1 = -13.6 \times 4 = -54.4\text{ eV}$।'),
    ('কোনটি অস্থায়ী মূল কণিকা?', 'mcq', '["প্রোটন","নিউট্রন","পজিট্রন ও মেসন","ইলেকট্রন"]'::jsonb, 'পজিট্রন ও মেসন', 1.00, 'ইলেকট্রন, প্রোটন ও নিউট্রন স্থায়ী; পজিট্রন, মেসন, নিউট্রিনো ইত্যাদি অস্থায়ী মূল কণিকা।'),
    ('একটি পরমাণুর নিউক্লিয়াস ও সমগ্র পরমাণুর ব্যাসার্ধের অনুপাত প্রায় কত?', 'mcq', '["$1 : 10^2$","$1 : 10^5$","$1 : 10^8$","$1 : 10$"]'::jsonb, '$1 : 10^5$', 1.00, 'নিউক্লিয়াসের ব্যাসার্ধ $\sim 10^{-15}\text{ m}$ এবং পরমাণুর ব্যাসার্ধ $\sim 10^{-10}\text{ m}$, তাই অনুপাত প্রায় $1 : 10^5$।'),
    ('ফোটনের শক্তি $E$ এবং তরঙ্গদৈর্ঘ্য $\lambda$-এর মধ্যে সম্পর্ক কোনটি?', 'mcq', '["$E = h\\lambda$","$E = \\frac{hc}{\\lambda}$","$E = \\frac{h}{\\lambda}$","$E = \\frac{\\lambda}{hc}$"]'::jsonb, '$E = \frac{hc}{\lambda}$', 1.00, 'প্ল্যাঙ্কের সমীকরণ অনুযায়ী $E = h\nu = \frac{hc}{\lambda}$।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: গুণগত রসায়ন সেট ০২ - টপিকভিত্তিক (২য় অংশ)
-- Subject: রসায়ন ১ম পত্র | Chapter: গুণগত রসায়ন | Questions: 50
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'গুণগত রসায়ন সেট ০২ - টপিকভিত্তিক (২য় অংশ)', 'রসায়ন ১ম পত্র', 'গুণগত রসায়ন', 50.00,
        'পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('$2p$ অরবিটালের কৌণিক নোড (Angular node) কয়টি?', 'mcq', '["$0$","$1$","$2$","$3$"]'::jsonb, '$1$', 1.00, 'কৌণিক নোড সংখ্যা $= l$; $p$-অরবিটালের জন্য $l = 1$।'),
    ('$M$-শক্তিস্তরে মোট কয়টি উপস্তর থাকে?', 'mcq', '["$1$ টি","$2$ টি","$3$ টি","$4$ টি"]'::jsonb, '$3$ টি', 1.00, '$M$ স্তরের জন্য $n=3$, তাই উপস্তর ৩টি ($3s, 3p, 3d$)।'),
    ('$n = 4$ শক্তিস্তরে সর্বোচ্চ কতটি ইলেকট্রন থাকতে পারে?', 'mcq', '["$16$ টি","$18$ টি","$32$ টি","$8$ টি"]'::jsonb, '$32$ টি', 1.00, 'সর্বোচ্চ ইলেকট্রন ধারণক্ষমতা $= 2n^2 = 2 \times 4^2 = 32$টি।'),
    ('$d$-উপশক্তিস্তরে মোট কয়টি অরবিটাল থাকে?', 'mcq', '["$3$ টি","$5$ টি","$7$ টি","$1$ টি"]'::jsonb, '$5$ টি', 1.00, '$l=2$ এর জন্য $m$-এর মান $-2,-1,0,+1,+2$ অর্থাৎ মোট $2l+1 = 5$টি অরবিটাল থাকে।'),
    ('$3p$ অরবিটালে রেডিয়াল নোডের (Radial node) সংখ্যা কত?', 'mcq', '["$0$","$1$","$2$","$3$"]'::jsonb, '$1$', 1.00, 'রেডিয়াল নোড $= n - l - 1 = 3 - 1 - 1 = 1$।'),
    ('যেকোনো অরবিটালের মোট নোড সংখ্যা কত?', 'mcq', '["$n$","$n - 1$","$n - l - 1$","$l$"]'::jsonb, '$n - 1$', 1.00, 'মোট নোড সংখ্যা $= (n - l - 1) + l = n - 1$।'),
    ('$n = 3$ শক্তিস্তরে মোট কয়টি অরবিটাল থাকে?', 'mcq', '["$3$ টি","$6$ টি","$9$ টি","$18$ টি"]'::jsonb, '$9$ টি', 1.00, '$n$-তম শক্তিস্তরে মোট অরবিটাল সংখ্যা $= n^2 = 3^2 = 9$টি।'),
    ('প্রধান কোয়ান্টাম সংখ্যা $n$ কী নির্দেশ করে?', 'mcq', '["অরবিটালের আকৃতি","অরবিটালের ত্রিমাত্রিক দিকবিন্যাস","প্রধান শক্তিস্তর বা কক্ষপথের আকার","ইলেকট্রনের ঘূর্ণন"]'::jsonb, 'প্রধান শক্তিস্তর বা কক্ষপথের আকার', 1.00, 'প্রধান কোয়ান্টাম সংখ্যা $n$ ($1, 2, 3, \dots$) পরমাণুর প্রধান শক্তিস্তর ও আকার নির্দেশ করে।'),
    ('সহকারী কোয়ান্টাম সংখ্যা $l$-এর মান $n$-এর ওপর কীভাবে নির্ভর করে?', 'mcq', '["$0$ থেকে $n$","$0$ থেকে $(n-1)$","$1$ থেকে $n$","$-l$ থেকে $+l$"]'::jsonb, '$0$ থেকে $(n-1)$', 1.00, 'কোনো নির্দিষ্ট $n$-এর জন্য $l$-এর মান $0, 1, 2, \dots, (n-1)$ পর্যন্ত হয়।'),
    ('$l = 2$ হলে উপস্তরটি কী হবে?', 'mcq', '["$s$","$p$","$d$","$f$"]'::jsonb, '$d$', 1.00, '$l = 0 \to s$, $l = 1 \to p$, $l = 2 \to d$, $l = 3 \to f$।'),
    ('চৌম্বকীয় কোয়ান্টাম সংখ্যা $m$ কী নির্দেশ করে?', 'mcq', '["শক্তিস্তরের আকার","উপশক্তিস্তরের আকৃতি","অরবিটালের ত্রিমাত্রিক দিকবিন্যাস","ইলেকট্রনের স্পিন"]'::jsonb, 'অরবিটালের ত্রিমাত্রিক দিকবিন্যাস', 1.00, '$m$-এর মান ($-l$ থেকে $+l$) অরবিটালের ত্রিমাত্রিক দিকবিন্যাস ও সংখ্যা নির্দেশ করে।'),
    ('$f$-উপশক্তিস্তরে সর্বোচ্চ কতটি ইলেকট্রন থাকতে পারে?', 'mcq', '["$6$ টি","$10$ টি","$14$ টি","$18$ টি"]'::jsonb, '$14$ টি', 1.00, '$f$-উপস্তরে $7$টি অরবিটাল থাকে, প্রতিটিতে ২টি করে মোট $14$টি ইলেকট্রন থাকতে পারে।'),
    ('$s$-অরবিটালের আকৃতি কেমন?', 'mcq', '["ডাম্বেল","ডাবল ডাম্বেল","গোলকাকার","জটিল"]'::jsonb, 'গোলকাকার', 1.00, '$s$-অরবিটাল ($l=0$) সুষম গোলকাকার ও অদিকদর্শী।'),
    ('$p$-অরবিটালের আকৃতি কেমন?', 'mcq', '["গোলকাকার","ডাম্বেল আকৃতির","ডাবল ডাম্বেল","বৃত্তাকার"]'::jsonb, 'ডাম্বেল আকৃতির', 1.00, '$p$-অরবিটাল ($l=1$) ডাম্বেল আকৃতির এবং তিনটি অক্ষ বরাবর বিন্যস্ত।'),
    ('$d$-অরবিটালের আকৃতি সাধারণত কেমন হয়?', 'mcq', '["গোলকাকার","ডাম্বেল","ডাবল ডাম্বেল","সরলরৈখিক"]'::jsonb, 'ডাবল ডাম্বেল', 1.00, '$d_{z^2}$ ব্যতীত বাকি ৪টি $d$-অরবিটাল ডাবল ডাম্বেল আকৃতির।'),
    ('$3d$ অরবিটালের জন্য $(n+l)$-এর মান কত?', 'mcq', '["$3$","$4$","$5$","$6$"]'::jsonb, '$5$', 1.00, '$3d$-এর জন্য $n=3, l=2$, সুতরাং $n+l = 3+2 = 5$।'),
    ('নিচের কোন অরবিটালটি বাস্তবে সম্ভব নয়?', 'mcq', '["$1s$","$2d$","$3p$","$4f$"]'::jsonb, '$2d$', 1.00, '$n=2$ হলে $l$-এর সর্বোচ্চ মান $1$ ($2s, 2p$); তাই $2d$ অরবিটাল সম্ভব নয়।'),
    ('নিচের কোন কোয়ান্টাম সংখ্যার সেটটি অসম্ভব?', 'mcq', '["$n=3, l=2, m=-2, s=+\\frac{1}{2}$","$n=2, l=1, m=0, s=-\\frac{1}{2}$","$n=3, l=3, m=+1, s=+\\frac{1}{2}$","$n=4, l=0, m=0, s=+\\frac{1}{2}$"]'::jsonb, '$n=3, l=3, m=+1, s=+\frac{1}{2}$', 1.00, '$n=3$ হলে $l$ কখনো $3$ হতে পারে না (সর্বোচ্চ $n-1 = 2$)।'),
    ('কোন অরবিটালের শক্তি সবচেয়ে বেশি?', 'mcq', '["$3d$","$4s$","$4p$","$3p$"]'::jsonb, '$4p$', 1.00, '$(n+l)$ মান: $3p(4), 4s(4), 3d(5), 4p(5)$; $4p$ ও $3d$-এর সমান হলেও $n$ বড় হওয়ায় $4p$-এর শক্তি বেশি।'),
    ('আউফবাউ নীতি অনুসারে $4s$ ও $3d$ অরবিটালের মধ্যে কোনটিতে ইলেকট্রন আগে প্রবেশ করে?', 'mcq', '["$3d$","$4s$","উভয়েই একসাথে","কোনোটিই নয়"]'::jsonb, '$4s$', 1.00, '$4s$-এর $(n+l)=4+0=4$ এবং $3d$-এর $3+2=5$; শক্তি কম হওয়ায় $4s$-এ আগে প্রবেশ করে।'),
    ('কোন নীতি অনুসারে একটি পরমাণুর দুটি ইলেকট্রনের চারটি কোয়ান্টাম সংখ্যার মান কখনো একই হতে পারে না?', 'mcq', '["আউফবাউ নীতি","হুন্ডের নীতি","পাউলির বর্জন নীতি","হাইজেনবার্গের অনিশ্চয়তা নীতি"]'::jsonb, 'পাউলির বর্জন নীতি', 1.00, 'পাউলির বর্জন নীতি অনুযায়ী একটি অরবিটালে বিপরীত স্পিনবিশিষ্ট সর্বাধিক ২টি ইলেকট্রন থাকতে পারে।'),
    ('সমান শক্তিসম্পন্ন অরবিটালে ইলেকট্রন প্রবেশের সময় সর্বাধিক সংখ্যক অযুগ্ম ও একমুখী স্পিনে অবস্থান করে—এটি কার নীতি?', 'mcq', '["পাউলির বর্জন নীতি","হুন্ডের নীতি","আউফবাউ নীতি","বোরের নীতি"]'::jsonb, 'হুন্ডের নীতি', 1.00, 'হুন্ডের নীতি অনুযায়ী সমশক্তির ($p, d, f$) অরবিটালে ইলেকট্রন প্রথমে একটি করে একমুখী স্পিনে প্রবেশ করে।'),
    ('নাইট্রোজেন ($Z=7$)-এর পরমাণুতে কয়টি অযুগ্ম (বিজোড়) ইলেকট্রন থাকে?', 'mcq', '["$1$ টি","$2$ টি","$3$ টি","$5$ টি"]'::jsonb, '$3$ টি', 1.00, '$1s^2 2s^2 2p_x^1 2p_y^1 2p_z^1$, তাই হুন্ডের নীতি অনুযায়ী $3$টি অযুগ্ম ইলেকট্রন আছে।'),
    ('ক্রোমিয়াম ($\text{Cr}, Z=24$)-এর সঠিক ইলেকট্রন বিন্যাস কোনটি?', 'mcq', '["$[\\text{Ar}] 3d^4 4s^2$","$[\\text{Ar}] 3d^5 4s^1$","$[\\text{Ar}] 3d^6 4s^0$","$[\\text{Ar}] 3d^3 4s^2$"]'::jsonb, '$[\text{Ar}] 3d^5 4s^1$', 1.00, 'অর্ধপূর্ণ $d^5$ অরবিটাল অধিক স্থায়ী হওয়ায় $\text{Cr}$-এর বিন্যাস $[\text{Ar}] 3d^5 4s^1$।'),
    ('কপার ($\text{Cu}, Z=29$)-এর সর্ববহিঃস্থ স্তরের ইলেকট্রন বিন্যাস কোনটি?', 'mcq', '["$3d^9 4s^2$","$3d^{10} 4s^1$","$3d^{10} 4s^2$","$3d^8 4s^2$"]'::jsonb, '$3d^{10} 4s^1$', 1.00, 'পরিপূর্ণ $3d^{10}$ অরবিটাল অধিক সুস্থিত হওয়ায় $\text{Cu}$-এর বিন্যাস $[\text{Ar}] 3d^{10} 4s^1$।'),
    ('$\text{Fe}^{2+}$ ($Z=26$) আয়নে কয়টি অযুগ্ম ইলেকট্রন রয়েছে?', 'mcq', '["$2$ টি","$4$ টি","$5$ টি","$6$ টি"]'::jsonb, '$4$ টি', 1.00, '$\text{Fe}^{2+}$-এর বিন্যাস $[\text{Ar}] 3d^6$; $5$টি $d$-অরবিটালে $6$টি ইলেকট্রনের মধ্যে $4$টি অযুগ্ম থাকে।'),
    ('$\text{Fe}^{3+}$ আয়নে কয়টি বিজোড় ইলেকট্রন আছে?', 'mcq', '["$3$ টি","$4$ টি","$5$ টি","$6$ টি"]'::jsonb, '$5$ টি', 1.00, '$\text{Fe}^{3+}$-এর বিন্যাস $[\text{Ar}] 3d^5$, যাতে $5$টিই বিজোড় ইলেকট্রন।'),
    ('ডি-ব্রগলির সমীকরণ কোনটি?', 'mcq', '["$\\lambda = \\frac{h}{mv}$","$\\lambda = hmv$","$\\lambda = \\frac{mv}{h}$","$\\lambda = \\frac{h}{mc^2}$"]'::jsonb, '$\lambda = \frac{h}{mv}$', 1.00, 'ডি-ব্রগলির মতে গতিশীল কণার তরঙ্গদৈর্ঘ্য $\lambda = \frac{h}{p} = \frac{h}{mv}$।'),
    ('হাইজেনবার্গের অনিশ্চয়তা নীতি কোনটি?', 'mcq', '["$\\Delta x \\cdot \\Delta p \\ge \\frac{h}{4\\pi}$","$\\Delta x \\cdot \\Delta p \\le \\frac{h}{4\\pi}$","$\\Delta x \\cdot \\Delta v = h$","$\\Delta E \\cdot \\Delta x \\ge \\frac{h}{2\\pi}$"]'::jsonb, '$\Delta x \cdot \Delta p \ge \frac{h}{4\pi}$', 1.00, 'হাইজেনবার্গের অনিশ্চয়তা নীতি অনুসারে $\Delta x \cdot \Delta p \ge \frac{h}{4\pi}$।'),
    ('শ্রোডিঞ্জারের তরঙ্গ সমীকরণে $\psi^2$ কী নির্দেশ করে?', 'mcq', '["ইলেকট্রনের বেগ","ইলেকট্রন পাওয়ার সম্ভাব্যতা ঘনত্ব","ইলেকট্রনের শক্তি","নিউক্লিয়াসের ভর"]'::jsonb, 'ইলেকট্রন পাওয়ার সম্ভাব্যতা ঘনত্ব', 1.00, 'তরঙ্গ ফাংশনের বর্গ $|\psi|^2$ কোনো স্থানে ইলেকট্রন পাওয়ার সম্ভাব্যতা ঘনত্ব নির্দেশ করে।'),
    ('$4s$ অরবিটালে কতটি রেডিয়াল নোড আছে?', 'mcq', '["$1$","$2$","$3$","$4$"]'::jsonb, '$3$', 1.00, 'রেডিয়াল নোড $= n - l - 1 = 4 - 0 - 1 = 3$।'),
    ('$\text{Zn}^{2+}$ ($Z=30$) আয়নের $3d$ অরবিটালে ইলেকট্রন সংখ্যা কত?', 'mcq', '["$8$","$9$","$10$","$0$"]'::jsonb, '$10$', 1.00, '$\text{Zn}$-এর বিন্যাস $[\text{Ar}]3d^{10}4s^2$; $4s$-এর ২টি ইলেকট্রন চলে যাওয়ায় $\text{Zn}^{2+}$ তে $3d^{10}$ থাকে।'),
    ('কোন অরবিটালটি ডিম্বাকৃতির নয় বরং বলয়যুক্ত ডাম্বেল (Doughnut-ring) আকৃতির?', 'mcq', '["$d_{xy}$","$d_{x^2-y^2}$","$d_{z^2}$","$d_{yz}$"]'::jsonb, '$d_{z^2}$', 1.00, '$d_{z^2}$ অরবিটালের $z$-অক্ষ বরাবর দুটি লোপ ও $xy$-তলে একটি বলয় থাকে।'),
    ('স্পিন কোয়ান্টাম সংখ্যা $s$-এর সম্ভাব্য মান কী কী?', 'mcq', '["$0, 1$","$+1, -1$","$+\\frac{1}{2}, -\\frac{1}{2}$","$+\\frac{1}{2}, 0$"]'::jsonb, '$+\frac{1}{2}, -\frac{1}{2}$', 1.00, 'ইলেকট্রনের ঘড়ির কাঁটার দিকে ও বিপরীত দিকে ঘূর্ণনের জন্য $s = +\frac{1}{2}$ ও $-\frac{1}{2}$ হয়।'),
    ('একটি $3d_{xy}$ অরবিটালে সর্বোচ্চ কতটি ইলেকট্রন থাকতে পারে?', 'mcq', '["$2$ টি","$5$ টি","$10$ টি","$1$ টি"]'::jsonb, '$2$ টি', 1.00, 'যেকোনো একটি একক অরবিটালে (যেমন $3d_{xy}$) সর্বোচ্চ ২টি ইলেকট্রন থাকতে পারে।'),
    ('অক্সিজেন ($Z=8$) পরমাণুর অযুগ্ম ইলেকট্রন সংখ্যা কত?', 'mcq', '["$1$","$2$","$3$","$4$"]'::jsonb, '$2$', 1.00, '$1s^2 2s^2 2p_x^2 2p_y^1 2p_z^1$, তাই ২টি অযুগ্ম ইলেকট্রন রয়েছে।'),
    ('নিচের কোনটি ডায়াম্যাগনেটিক (প্রতিচৌম্বকীয়) আয়ন?', 'mcq', '["$\\text{Fe}^{2+}$","$\\text{Cu}^{2+}$","$\\text{Zn}^{2+}$","$\\text{Mn}^{2+}$"]'::jsonb, '$\text{Zn}^{2+}$', 1.00, '$\text{Zn}^{2+}$-এ কোনো অযুগ্ম ইলেকট্রন নেই ($3d^{10}$), তাই এটি ডায়াম্যাগনেটিক।'),
    ('কোন আয়নটি সবচেয়ে বেশি প্যারাম্যাগনেটিক?', 'mcq', '["$\\text{Fe}^{2+}$","$\\text{Fe}^{3+}$","$\\text{Cu}^{2+}$","$\\text{Ti}^{3+}$"]'::jsonb, '$\text{Fe}^{3+}$', 1.00, '$\text{Fe}^{3+}$-এ সর্বাধিক $5$টি অযুগ্ম ইলেকট্রন থাকায় এর চৌম্বক ভ্রামক সর্বোচ্চ।'),
    ('ইলেকট্রনের স্পিন-কৌণিক ভরবেগের সূত্র কোনটি?', 'mcq', '["$\\sqrt{l(l+1)}\\frac{h}{2\\pi}$","$\\sqrt{s(s+1)}\\frac{h}{2\\pi}$","$\\frac{nh}{2\\pi}$","$mvr$"]'::jsonb, '$\sqrt{s(s+1)}\frac{h}{2\pi}$', 1.00, 'স্পিন-কৌণিক ভরবেগ $= \sqrt{s(s+1)}\frac{h}{2\pi}$ এবং অরবিটাল কৌণিক ভরবেগ $= \sqrt{l(l+1)}\frac{h}{2\pi}$।'),
    ('একটি $p$-ইলেকট্রনের অরবিটাল কৌণিক ভরবেগ কত?', 'mcq', '["$0$","$\\sqrt{2}\\frac{h}{2\\pi}$","$\\sqrt{6}\\frac{h}{2\\pi}$","$\\frac{h}{2\\pi}$"]'::jsonb, '$\sqrt{2}\frac{h}{2\pi}$', 1.00, '$p$-এর জন্য $l=1$, তাই অরবিটাল কৌণিক ভরবেগ $= \sqrt{1(1+1)}\frac{h}{2\pi} = \sqrt{2}\frac{h}{2\pi}$।'),
    ('$s$-ইলেকট্রনের অরবিটাল কৌণিক ভরবেগ কত?', 'mcq', '["$0$","$\\frac{h}{2\\pi}$","$\\sqrt{2}\\frac{h}{2\\pi}$","$\\frac{h}{4\\pi}$"]'::jsonb, '$0$', 1.00, '$s$-এর জন্য $l=0$, তাই $\sqrt{0(0+1)}\frac{h}{2\pi} = 0$।'),
    ('কোন উপস্তরটি সর্বপ্রথম পূর্ণ হয়?', 'mcq', '["$4f$","$5s$","$4d$","$5p$"]'::jsonb, '$5s$', 1.00, '$(n+l)$ মান: $5s(5)$, $4d(6)$, $5p(6)$, $4f(7)$; তাই $5s$ সর্বপ্রথম পূর্ণ হয়।'),
    ('$\text{Mn}^{2+}$ ($Z=25$) এর ইলেকট্রন বিন্যাসে $3d$ উপস্তরে কয়টি ইলেকট্রন থাকে?', 'mcq', '["$3$","$4$","$5$","$7$"]'::jsonb, '$5$', 1.00, '$\text{Mn}$-এর বিন্যাস $[\text{Ar}]3d^5 4s^2$; ২টি $4s$ ইলেকট্রন চলে গেলে $\text{Mn}^{2+}$-এ $3d^5$ থাকে।'),
    ('হুন্ডের নীতি কোন উপস্তরের ক্ষেত্রে প্রযোজ্য নয়?', 'mcq', '["$p$","$d$","$f$","$s$"]'::jsonb, '$s$', 1.00, '$s$-উপস্তরে মাত্র ১টি অরবিটাল থাকে, তাই একাধিক সমশক্তির অরবিটাল না থাকায় হুন্ডের নীতি $s$-এ প্রযোজ্য নয়।'),
    ('$4p$ উপস্তরে $(n+l)$-এর মান সমান এমন আরেকটি উপস্তর কোনটি?', 'mcq', '["$3d$","$4s$","$5s$","$3d$ এবং $5s$ উভয়ই"]'::jsonb, '$3d$ এবং $5s$ উভয়ই', 1.00, '$4p(4+1=5)$, $3d(3+2=5)$, এবং $5s(5+0=5)$—তিনটিরই $(n+l) = 5$।'),
    ('একই $(n+l)$ মানবিশিষ্ট দুটি অরবিটালের মধ্যে কোনটির শক্তি কম হয়?', 'mcq', '["যার $n$-এর মান বড়","যার $n$-এর মান ছোট","যার $l$-এর মান বড়","উভয়ের শক্তি সমান"]'::jsonb, 'যার $n$-এর মান ছোট', 1.00, '$(n+l)$ সমান হলে যার প্রধান কোয়ান্টাম সংখ্যা $n$-এর মান কম, তার শক্তি কম হয়।'),
    ('ইলেকট্রনের দ্বৈত ধর্ম (কণা ও তরঙ্গ) কে প্রস্তাব করেন?', 'mcq', '["রাদারফোর্ড","লুই ডি ব্রগলি","আইনস্টাইন","পাউলি"]'::jsonb, 'লুই ডি ব্রগলি', 1.00, '১৯২৪ সালে লুই ডি ব্রগলি পদার্থের তরঙ্গ-কণা দ্বৈত ধর্মের ধারণা দেন।'),
    ('নিচের কোনটি $\text{Ne}$-এর সমইলেকট্রনিক নয়?', 'mcq', '["$\\text{Na}^+$","$\\text{F}^-$","$\\text{Mg}^{2+}$","$\\text{Cl}^-$"]'::jsonb, '$\text{Cl}^-$', 1.00, '$\text{Ne}, \text{Na}^+, \text{F}^-, \text{Mg}^{2+}$ প্রত্যেকে $10$ ইলেকট্রন বিশিষ্ট; কিন্তু $\text{Cl}^-$ তে $18$টি ইলেকট্রন আছে।'),
    ('পটাসিয়াম ($Z=19$)-এর সর্বশেষ ইলেকট্রনটি কোন অরবিটালে প্রবেশ করে?', 'mcq', '["$3d$","$4s$","$4p$","$3p$"]'::jsonb, '$4s$', 1.00, 'আউফবাউ নীতি অনুযায়ী $3p$ পূর্ণ হওয়ার পর $3d$-এর আগে $4s$-এ ইলেকট্রন প্রবেশ করে।'),
    ('$\text{K}$ ($Z=19$)-এর সর্বশেষ ইলেকট্রনটির চারটি কোয়ান্টাম সংখ্যার সেট কোনটি?', 'mcq', '["$n=4, l=0, m=0, s=+\\frac{1}{2}$","$n=3, l=2, m=0, s=+\\frac{1}{2}$","$n=4, l=1, m=0, s=+\\frac{1}{2}$","$n=3, l=1, m=+1, s=-\\frac{1}{2}$"]'::jsonb, '$n=4, l=0, m=0, s=+\frac{1}{2}$', 1.00, 'পটাসিয়ামের সর্বশেষ ইলেকট্রন $4s^1$-এ থাকে, যার জন্য $n=4, l=0, m=0, s=+\frac{1}{2}$।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: গুণগত রসায়ন সেট ০৩ - টপিকভিত্তিক (৩য় অংশ)
-- Subject: রসায়ন ১ম পত্র | Chapter: গুণগত রসায়ন | Questions: 50
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'গুণগত রসায়ন সেট ০৩ - টপিকভিত্তিক (৩য় অংশ)', 'রসায়ন ১ম পত্র', 'গুণগত রসায়ন', 50.00,
        'পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('দৃশ্যমান আলোর তরঙ্গদৈর্ঘ্যের পরিসর কত?', 'mcq', '["$100\\text{–}380\\text{ nm}$","$380\\text{–}780\\text{ nm}$","$780\\text{–}1000\\text{ nm}$","$10\\text{–}100\\text{ nm}$"]'::jsonb, '$380\text{–}780\text{ nm}$', 1.00, 'দৃশ্যমান আলোর তরঙ্গদৈর্ঘ্য $380\text{ nm}$ (বেগুনি) থেকে $780\text{ nm}$ (লাল) পর্যন্ত বিস্তৃত।'),
    ('নিচের কোন রশ্মির কম্পাঙ্ক ও শক্তি সবচেয়ে বেশি?', 'mcq', '["রেডিও ওয়েভ","অবলোহিত রশ্মি","গামা রশ্মি","অতিবেগুনি রশ্মি"]'::jsonb, 'গামা রশ্মি', 1.00, 'তড়িৎচুম্বকীয় বর্ণালিতে গামা রশ্মির তরঙ্গদৈর্ঘ্য সর্বনিম্ন এবং কম্পাঙ্ক ও শক্তি সর্বাধিক।'),
    ('জাল নোট ও জাল পাসপোর্ট শনাক্তকরণে কোন রশ্মি ব্যবহৃত হয়?', 'mcq', '["অবলোহিত (IR) রশ্মি","অতিবেগুনি (UV) রশ্মি","এক্স-রে","মাইক্রোওয়েভ"]'::jsonb, 'অতিবেগুনি (UV) রশ্মি', 1.00, 'জাল নোট ও পাসপোর্টের ফ্লুরোসেন্ট নিরাপত্তা কালি পরীক্ষার জন্য UV রশ্মি ব্যবহৃত হয়।'),
    ('রোগ নির্ণয়ে ব্যবহৃত MRI (Magnetic Resonance Imaging)-তে কোন তড়িৎচুম্বকীয় রশ্মি ব্যবহৃত হয়?', 'mcq', '["এক্স-রে","গামা রশ্মি","রেডিও ওয়েভ (রেডিও তরঙ্গ)","অতিবেগুনি রশ্মি"]'::jsonb, 'রেডিও ওয়েভ (রেডিও তরঙ্গ)', 1.00, 'MRI যন্ত্রে শক্তিশালী চৌম্বক ক্ষেত্র ও রেডিও কম্পাঙ্ক (Radio wave) তরঙ্গ ব্যবহার করা হয়।'),
    ('MRI পরীক্ষায় মানবদেহের কোন পরমাণুর নিউক্লিয়াসকে প্রধানত শনাক্ত করা হয়?', 'mcq', '["$^{12}\\text{C}$","$^{16}\\text{O}$","$^1\\text{H}$ (প্রোটন)","$^{14}\\text{N}$"]'::jsonb, '$^1\text{H}$ (প্রোটন)', 1.00, 'মানবদেহে প্রচুর পানি ও চর্বি থাকায় প্রোটন ($^1\text{H}$) নিউক্লিয়াসের অনুরণন থেকে MRI চিত্র পাওয়া যায়।'),
    ('চিকিৎসাক্ষেত্রে ব্যথানাশক ও থেরাপিউটিক কাজে (যেমন: ফিজিওথেরাপি) কোন রশ্মি ব্যবহৃত হয়?', 'mcq', '["নিকট অবলোহিত (Near-IR) রশ্মি","গামা রশ্মি","এক্স-রে","বেতার তরঙ্গ"]'::jsonb, 'নিকট অবলোহিত (Near-IR) রশ্মি', 1.00, 'নিকট-IR রশ্মি টিস্যুতে তাপ সৃষ্টি করে রক্ত সঞ্চালন বাড়ায়, তাই ব্যথা উপশমে ব্যবহৃত হয়।'),
    ('অবলোহিত (IR) রশ্মির তরঙ্গদৈর্ঘ্যের পরিসর কত?', 'mcq', '["$380\\text{–}780\\text{ nm}$","$780\\text{ nm} - 1\\text{ mm}$","$10\\text{–}380\\text{ nm}$","$1\\text{ mm} - 1\\text{ m}$"]'::jsonb, '$780\text{ nm} - 1\text{ mm}$', 1.00, 'IR রশ্মির তরঙ্গদৈর্ঘ্য দৃশ্যমান আলোর লাল প্রান্ত ($780\text{ nm}$) থেকে $1\text{ mm}$ পর্যন্ত।'),
    ('কোন রশ্মির প্রভাবে মানবদেহে ভিটামিন-ডি সংশ্লেষিত হয়?', 'mcq', '["IR রশ্মি","UV রশ্মি","মাইক্রোওয়েভ","দৃশ্যমান আলো"]'::jsonb, 'UV রশ্মি', 1.00, 'সূর্যালোকের অতিবেগুনি (UV) রশ্মির প্রভাবে ত্বকে ভিটামিন-ডি তৈরি হয়।'),
    ('দৃশ্যমান বর্ণালির কোন রঙের আলোর তরঙ্গদৈর্ঘ্য সবচেয়ে বেশি?', 'mcq', '["বেগুনি","নীল","সবুজ","লাল"]'::jsonb, 'লাল', 1.00, 'দৃশ্যমান আলোয় লাল রঙের তরঙ্গদৈর্ঘ্য সর্বাধিক ($\approx 650\text{–}780\text{ nm}$) এবং বেগুনির সর্বনিম্ন।'),
    ('জৈব যৌগের কার্যকরী মূলক (Functional group) শনাক্তকরণে কোন বর্ণালিমিতি ব্যবহৃত হয়?', 'mcq', '["UV বর্ণালিমিতি","IR (অবলোহিত) বর্ণালিমিতি","মাস স্পেকট্রোমেট্রি","শিখা পরীক্ষা"]'::jsonb, 'IR (অবলোহিত) বর্ণালিমিতি', 1.00, 'জৈব অণুর বন্ধনের কম্পন থেকে কার্যকরী মূলক শনাক্ত করতে IR স্পেকট্রোস্কপি ব্যবহৃত হয়।'),
    ('শিখা পরীক্ষায় কোন অ্যাসিড ব্যবহার করা হয়?', 'mcq', '["লঘু $\\text{H}_2\\text{SO}_4$","গাঢ় $\\text{HNO}_3$","গাঢ় $\\text{HCl}$","লঘু $\\text{CH}_3\\text{COOH}$"]'::jsonb, 'গাঢ় $\text{HCl}$', 1.00, 'গাঢ় $\text{HCl}$ ধাতব লবণকে উদ্বায়ী ধাতব ক্লোরাইডে পরিণত করে, যা শিখায় সহজে বাষ্পীভূত হয়।'),
    ('শিখা পরীক্ষায় সোডিয়াম ($\text{Na}^+$) লবণ কোন বর্ণ সৃষ্টি করে?', 'mcq', '["বেগুনি","সোনালী হলুদ","ইটের মতো লাল","নীলাভ সবুজ"]'::jsonb, 'সোনালী হলুদ', 1.00, 'সোডিয়াম আয়ন বুনসেন শিখায় উজ্জ্বল সোনালী হলুদ বর্ণ সৃষ্টি করে।'),
    ('শিখা পরীক্ষায় পটাসিয়াম ($\text{K}^+$) লবণ খালি চোখে কী বর্ণ দেখায়?', 'mcq', '["বেগুনি (Lilac)","সোনালী হলুদ","গাঢ় লাল","সবুজ"]'::jsonb, 'বেগুনি (Lilac)', 1.00, 'পটাসিয়াম খালি চোখে হালকা বেগুনি বর্ণ দেখায় এবং কোবাল্ট নীল কাঁচের মধ্য দিয়ে গোলাপী লাল দেখায়।'),
    ('শিখা পরীক্ষায় ক্যালসিয়াম ($\text{Ca}^{2+}$) লবণের শিখার বর্ণ কেমন?', 'mcq', '["আপেল সবুজ","ইটের মতো লাল (Brick red)","সোনালী হলুদ","কিরমিচি লাল"]'::jsonb, 'ইটের মতো লাল (Brick red)', 1.00, 'ক্যালসিয়াম আয়ন শিখা পরীক্ষায় ইটের মতো লাল বর্ণ সৃষ্টি করে।'),
    ('শিখা পরীক্ষায় বেরিয়াম ($\text{Ba}^{2+}$) লবণ কী বর্ণ দেয়?', 'mcq', '["সোনালী হলুদ","আপেল সবুজ (Apple green)","বেগুনি","ইটের মতো লাল"]'::jsonb, 'আপেল সবুজ (Apple green)', 1.00, 'বেরিয়াম আয়ন বুনসেন শিখায় কাঁচা আপেলের মতো সবুজ (হলুদাভ সবুজ) বর্ণ সৃষ্টি করে।'),
    ('শিখা পরীক্ষায় কপার ($\text{Cu}^{2+}$) লবণ কোন বর্ণ প্রদর্শন করে?', 'mcq', '["সোনালী হলুদ","নীলাভ সবুজ","ইটের মতো লাল","বেগুনি"]'::jsonb, 'নীলাভ সবুজ', 1.00, 'কপার লবণ শিখা পরীক্ষায় নীলাভ সবুজ বর্ণ সৃষ্টি করে।'),
    ('কোন মৌলগুলো শিখা পরীক্ষায় কোনো বর্ণ প্রদর্শন করে না?', 'mcq', '["$\\text{Na}$ ও $\\text{K}$","$\\text{Ca}$ ও $\\text{Sr}$","$\\text{Be}$ ও $\\text{Mg}$","$\\text{Cu}$ ও $\\text{Ba}$"]'::jsonb, '$\text{Be}$ ও $\text{Mg}$', 1.00, '$\text{Be}$ ও $\text{Mg}$-এর আকার ছোট ও আয়নীকরণ শক্তি অত্যন্ত বেশি হওয়ায় শিখার তাপে ইলেকট্রন উত্তেজিত হয় না।'),
    ('শিখা পরীক্ষায় কোবাল্ট ব্লু গ্লাস (Cobalt blue glass) ব্যবহার করা হয় কেন?', 'mcq', '["শিখার তাপমাত্রা বাড়াতে","সোডিয়ামের সোনালী হলুদ বর্ণ শোষণ করে পটাসিয়ামের বর্ণ স্পষ্ট দেখতে","ক্যালসিয়াম আলাদা করতে","বর্ণ উজ্জ্বল করতে"]'::jsonb, 'সোডিয়ামের সোনালী হলুদ বর্ণ শোষণ করে পটাসিয়ামের বর্ণ স্পষ্ট দেখতে', 1.00, 'কোবাল্ট নীল কাঁচ সোডিয়ামের হলুদ আলো শোষণ করে নেয়, ফলে পটাসিয়ামের বেগুনি বর্ণ সহজে দেখা যায়।'),
    ('নেসলার দ্রবণ (Nessler reagent) দিয়ে কোন আয়ন শনাক্ত করা হয়?', 'mcq', '["$\\text{Cu}^{2+}$","$\\text{NH}_4^+$","$\\text{Fe}^{3+}$","$\\text{Zn}^{2+}$"]'::jsonb, '$\text{NH}_4^+$', 1.00, 'ক্ষারীয় পটাসিয়াম টেট্রাআয়োডোমারকিউরেট(II) অর্থাৎ নেসলার দ্রবণ $\text{NH}_4^+$ আয়নের সাথে বাদামি অধঃক্ষেপ দেয়।'),
    ('নেসলার দ্রবণের রাসায়নিক সংকেত কোনটি?', 'mcq', '["$\\text{K}_4[\\text{Fe(CN)}_6]$","$\\text{K}_2[\\text{HgI}_4] + \\text{KOH}$","$\\text{K}_3[\\text{Fe(CN)}_6]$","$\\text{NH}_4\\text{OH}$"]'::jsonb, '$\text{K}_2[\text{HgI}_4] + \text{KOH}$', 1.00, 'ক্ষারীয় $\text{K}_2[\text{HgI}_4]$ দ্রবণকে নেসলার দ্রবণ বলা হয়।'),
    ('$\text{NH}_4^+$ আয়নের সাথে নেসলার দ্রবণ যোগ করলে কী রঙের অধঃক্ষেপ পড়ে?', 'mcq', '["নীল","লাল","বাদামি (Brown)","সাদা"]'::jsonb, 'বাদামি (Brown)', 1.00, '$\text{NH}_4^+$ ও নেসলার দ্রবণের বিক্রিয়ায় অ্যামিনোমারকিউরিক আয়োডাইডের বাদামি অধঃক্ষেপ পড়ে।'),
    ('$\text{Cu}^{2+}$ আয়ন শনাক্তকরণে পটাসিয়াম ফেরোসায়ানাইড ($\text{K}_4[\text{Fe(CN)}_6]$) যোগ করলে কী রঙের অধঃক্ষেপ পড়ে?', 'mcq', '["গাঢ় নীল","লালচে বাদামি (Reddish brown)","সাদা","হলুদ"]'::jsonb, 'লালচে বাদামি (Reddish brown)', 1.00, '$\text{Cu}^{2+}$ ও $\text{K}_4[\text{Fe(CN)}_6]$ বিক্রিয়া করে $\text{Cu}_2[\text{Fe(CN)}_6]$-এর লালচে বাদামি অধঃক্ষেপ তৈরি করে।'),
    ('$\text{Cu}^{2+}$ আয়নের দ্রবণে অতিরিক্ত $\text{NH}_4\text{OH}$ যোগ করলে দ্রবণটি কেমন বর্ণ ধারণ করে?', 'mcq', '["হালকা সবুজ","গাঢ় নীল (Deep blue)","বাদামি","বর্ণহীন"]'::jsonb, 'গাঢ় নীল (Deep blue)', 1.00, 'টেট্রাঅ্যাম্মিনকপার(II) জটিল আয়ন $[\text{Cu(NH}_3)_4]^{2+}$ গঠিত হওয়ায় গাঢ় নীল বর্ণ ধারণ করে।'),
    ('$\text{Fe}^{3+}$ আয়নের দ্রবণে $\text{K}_4[\text{Fe(CN)}_6]$ যোগ করলে কী রঙের অধঃক্ষেপ পড়ে?', 'mcq', '["লালচে বাদামি","গাঢ় নীল (Prussian blue)","সাদা","হালকা সবুজ"]'::jsonb, 'গাঢ় নীল (Prussian blue)', 1.00, '$\text{Fe}^{3+}$ এবং পটাসিয়াম ফেরোসায়ানাইড বিক্রিয়া করে প্রুশিয়ান ব্লু বা গাঢ় নীল অধঃক্ষেপ দেয়।'),
    ('$\text{Fe}^{3+}$ আয়ন শনাক্তকরণে $\text{NH}_4\text{SCN}$ (অ্যামোনিয়াম থায়োসায়ানেট) যোগ করলে দ্রবণের বর্ণ কেমন হয়?', 'mcq', '["গাঢ় নীল","রক্তলাল (Blood red)","সবুজ","হলুদ"]'::jsonb, 'রক্তলাল (Blood red)', 1.00, '$[\text{Fe(SCN)(H}_2\text{O)}_5]^{2+}$ জটিল আয়ন গঠনের ফলে দ্রবণ রক্তলাল বর্ণের হয়।'),
    ('$\text{Fe}^{2+}$ আয়নের দ্রবণে পটাসিয়াম ফেরিসায়ানাইড ($\text{K}_3[\text{Fe(CN)}_6]$) যোগ করলে কী রঙের অধঃক্ষেপ পড়ে?', 'mcq', '["গাঢ় নীল (Turnbull blue)","বাদামি","সাদা","লাল"]'::jsonb, 'গাঢ় নীল (Turnbull blue)', 1.00, '$\text{Fe}^{2+}$ ও পটাসিয়াম ফেরিসায়ানাইডের বিক্রিয়ায় গাঢ় নীল (Turnbull blue) অধঃক্ষেপ পড়ে।'),
    ('$\text{Fe}^{2+}$ আয়নের দ্রবণে $\text{NaOH}$ বা $\text{NH}_4\text{OH}$ যোগ করলে কী রঙের অধঃক্ষেপ পড়ে?', 'mcq', '["সাদা","সবুজাভ সাদা বা সবুজ","লালচে বাদামি","কালো"]'::jsonb, 'সবুজাভ সাদা বা সবুজ', 1.00, '$\text{Fe(OH)}_2$-এর সবুজাভ অধঃক্ষেপ পড়ে, যা বাতাসের অক্সিজেনে ধীরে ধীরে বাদামি হয়।'),
    ('$\text{Zn}^{2+}$ আয়ন শনাক্তকরণে পটাসিয়াম ফেরোসায়ানাইড যোগ করলে কী রঙের অধঃক্ষেপ পড়ে?', 'mcq', '["লালচে বাদামি","নীল","সাদা","হলুদ"]'::jsonb, 'সাদা', 1.00, '$\text{Zn}_2[\text{Fe(CN)}_6]$-এর সাদা অধঃক্ষেপ সৃষ্টি হয়।'),
    ('$\text{Al}^{3+}$ আয়নের দ্রবণে $\text{NH}_4\text{OH}$ যোগ করলে কী রঙের জেলির মতো অধঃক্ষেপ পড়ে?', 'mcq', '["সাদা","নীল","সবুজ","বাদামি"]'::jsonb, 'সাদা', 1.00, '$\text{Al(OH)}_3$-এর সাদা জেলির মতো অধঃক্ষেপ পড়ে, যা অতিরিক্ত $\text{NaOH}$-এ দ্রবীভূত হয়।'),
    ('$\text{Ca}^{2+}$ আয়ন শনাক্তকরণে কোন বিকারক ব্যবহার করলে সাদা অধঃক্ষেপ পড়ে?', 'mcq', '["নেসলার দ্রবণ","অ্যামোনিয়াম অক্সালেট ($\\text{(NH}_4)_2\\text{C}_2\\text{O}_4$)","$\\text{K}_4[\\text{Fe(CN)}_6]$","$\\text{NH}_4\\text{SCN}$"]'::jsonb, 'অ্যামোনিয়াম অক্সালেট ($\text{(NH}_4)_2\text{C}_2\text{O}_4$)', 1.00, '$\text{Ca}^{2+}$ ও অ্যামোনিয়াম অক্সালেটের বিক্রিয়ায় ক্যালসিয়াম অক্সালেটের ($\text{CaC}_2\text{O}_4$) সাদা অধঃক্ষেপ পড়ে।'),
    ('সালফেট ($\text{SO}_4^{2-}$) মূলক শনাক্তকরণে কোন বিকারক ব্যবহৃত হয়?', 'mcq', '["$\\text{AgNO}_3$","$\\text{BaCl}_2$ বা $\\text{Ba(NO}_3)_2$","$\\text{FeSO}_4$","$\\text{CaCl}_2$"]'::jsonb, '$\text{BaCl}_2$ বা $\text{Ba(NO}_3)_2$', 1.00, '$\text{SO}_4^{2-}$ এর সাথে $\text{BaCl}_2$ বিক্রিয়া করে $\text{BaSO}_4$-এর সাদা অধঃক্ষেপ দেয়, যা গাঢ় $\text{HCl}$-এ অদ্রবণীয়।'),
    ('ক্লোরাইড ($\text{Cl}^-$) মূলক শনাক্তকরণে $\text{AgNO}_3$ যোগ করলে সাদা অধঃক্ষেপ পড়ে, যা নিচের কোনটিতে দ্রবীভূত হয়?', 'mcq', '["পানিতে","$\\text{HNO}_3$-এ","$\\text{NH}_4\\text{OH}$ দ্রবণে","$\\text{H}_2\\text{SO}_4$-এ"]'::jsonb, '$\text{NH}_4\text{OH}$ দ্রবণে', 1.00, '$\text{AgCl}$-এর সাদা অধঃক্ষেপ $\text{NH}_4\text{OH}$ দ্রবণে ডাইঅ্যাম্মিনসিলভার(I) ক্লোরাইড জটিল আয়ন গঠন করে দ্রবীভূত হয়।'),
    ('কার্বনেট ($\text{CO}_3^{2-}$) মূলক শনাক্তকরণে লঘু $\text{HCl}$ যোগ করলে বুদবুদ সহ কোন গ্যাস নির্গত হয়?', 'mcq', '["$\\text{H}_2$","$\\text{O}_2$","$\\text{CO}_2$","$\\text{SO}_2$"]'::jsonb, '$\text{CO}_2$', 1.00, 'কার্বনেট লবণে $\text{HCl}$ যোগ করলে $\text{CO}_2$ গ্যাস নির্গত হয়, যা চুনের পানিকে ঘোলা করে।'),
    ('নাইট্রেট ($\text{NO}_3^-$) মূলক শনাক্তকরণ পরীক্ষার নাম কী?', 'mcq', '["নেসলার পরীক্ষা","বলয় পরীক্ষা (Ring Test)","শিখা পরীক্ষা","আয়োডোফর্ম পরীক্ষা"]'::jsonb, 'বলয় পরীক্ষা (Ring Test)', 1.00, 'নাইট্রেট মূলক শনাক্তকরণে সদ্য প্রস্তুত $\text{FeSO}_4$ ও গাঢ় $\text{H}_2\text{SO}_4$ দিয়ে বাদামি বলয় পরীক্ষা করা হয়।'),
    ('বলয় পরীক্ষায় গঠিত বাদামি বলয়টির সংকেত কী?', 'mcq', '["$\\text{Fe(NO)}_2$","$[\\text{Fe(H}_2\\text{O)}_5\\text{NO}]\\text{SO}_4$","$\\text{FeSO}_4 \\cdot \\text{NO}_2$","$\\text{Fe}_2(\\text{SO}_4)_3$"]'::jsonb, '$[\text{Fe(H}_2\text{O)}_5\text{NO}]\text{SO}_4$', 1.00, 'পেন্টাঅ্যাকুয়ানাইট্রোসিলআয়রন(I) সালফেট $[\text{Fe(H}_2\text{O)}_5\text{NO}]\text{SO}_4$ গঠনের ফলে বাদামি বলয় তৈরি হয়।'),
    ('কোনটি $\text{Na}^+$ আয়ন শনাক্তকরণের নিশ্চিতকরণ বিকারক?', 'mcq', '["নেসলার দ্রবণ","পটাসিয়াম পাইরোঅ্যান্টিমোনেট ($\\text{K}_2\\text{H}_2\\text{Sb}_2\\text{O}_7$)","অ্যামোনিয়াম অক্সালেট","$\\text{BaCl}_2$"]'::jsonb, 'পটাসিয়াম পাইরোঅ্যান্টিমোনেট ($\text{K}_2\text{H}_2\text{Sb}_2\text{O}_7$)', 1.00, '$\text{Na}^+$ আয়ন পটাসিয়াম পাইরোঅ্যান্টিমোনেট দ্রবণের সাথে সোডিয়াম পাইরোঅ্যান্টিমোনেটের সাদা অধঃক্ষেপ দেয়।'),
    ('তড়িৎচুম্বকীয় তরঙ্গের বেগ শূন্যস্থানে কত?', 'mcq', '["$3 \\times 10^6\\text{ m/s}$","$3 \\times 10^8\\text{ m/s}$","$3 \\times 10^{10}\\text{ m/s}$","$1.5 \\times 10^8\\text{ m/s}$"]'::jsonb, '$3 \times 10^8\text{ m/s}$', 1.00, 'সকল তড়িৎচুম্বকীয় তরঙ্গ শূন্যস্থানে আলোর বেগে ($c = 3 \times 10^8\text{ m/s}$) চলে।'),
    ('দৃশ্যমান বর্ণালির মাঝের বা মধ্যবর্তী বর্ণ কোনটি?', 'mcq', '["সবুজ বা হলুদ-সবুজ","নীল","লাল","বেগুনি"]'::jsonb, 'সবুজ বা হলুদ-সবুজ', 1.00, 'VIBGYOR ক্রমে সবুজ মাঝামাঝি অবস্থানে থাকে ($\approx 500\text{–}565\text{ nm}$)।'),
    ('একটি বিকিরণের তরঙ্গদৈর্ঘ্য $500\text{ nm}$ হলে এর কম্পাঙ্ক কত?', 'mcq', '["$6 \\times 10^{14}\\text{ Hz}$","$6 \\times 10^{12}\\text{ Hz}$","$1.5 \\times 10^{14}\\text{ Hz}$","$3 \\times 10^{14}\\text{ Hz}$"]'::jsonb, '$6 \times 10^{14}\text{ Hz}$', 1.00, '$\nu = \frac{c}{\lambda} = \frac{3 \times 10^8}{500 \times 10^{-9}} = 6 \times 10^{14}\text{ Hz}$।'),
    ('গামা রশ্মির তরঙ্গদৈর্ঘ্য কতটুকু হয়?', 'mcq', '["$< 0.01\\text{ nm}$","$10\\text{–}100\\text{ nm}$","$380\\text{–}780\\text{ nm}$","$> 1\\text{ m}$"]'::jsonb, '$< 0.01\text{ nm}$', 1.00, 'গামা রশ্মির তরঙ্গদৈর্ঘ্য সবচেয়ে কম, সাধারণত $0.01\text{ nm}$-এর চেয়েও ছোট।'),
    ('$\text{BaSO}_4$ ও $\text{BaCO}_3$ উভয়ই সাদা অধঃক্ষেপ। এদের কীভাবে পৃথক করা যায়?', 'mcq', '["পানি যোগ করে","লঘু $\\text{HCl}$ যোগ করে","$\\text{NaOH}$ যোগ করে","তাপ দিয়ে"]'::jsonb, 'লঘু $\text{HCl}$ যোগ করে', 1.00, '$\text{BaCO}_3$ লঘু $\text{HCl}$-এ $\text{CO}_2$ বুদবুদসহ দ্রবীভূত হয়, কিন্তু $\text{BaSO}_4$ অদ্রবণীয় থাকে।'),
    ('$\text{Zn(OH)}_2$ এবং $\text{Al(OH)}_3$ উভয়ের সাদা অধঃক্ষেপ কোন বিকারকে দ্রবীভূত হয়?', 'mcq', '["অতিরিক্ত $\\text{NaOH}$ দ্রবণে","পানিতে","$\\text{NaCl}$ দ্রবণে","ইথানলে"]'::jsonb, 'অতিরিক্ত $\text{NaOH}$ দ্রবণে', 1.00, '$\text{Zn(OH)}_2$ ও $\text{Al(OH)}_3$ উভয়ই উভধর্মী হাইড্রোক্সাইড, তাই অতিরিক্ত $\text{NaOH}$-এ দ্রবীভূত হয়।'),
    ('$\text{Zn}^{2+}$ ও $\text{Al}^{3+}$-কে কীভাবে পৃথক করা যায়?', 'mcq', '["অতিরিক্ত $\\text{NaOH}$ দিয়ে","অতিরিক্ত $\\text{NH}_4\\text{OH}$ দ্রবণ দিয়ে","পানি দিয়ে","$\\text{BaCl}_2$ দিয়ে"]'::jsonb, 'অতিরিক্ত $\text{NH}_4\text{OH}$ দ্রবণ দিয়ে', 1.00, 'অতিরিক্ত $\text{NH}_4\text{OH}$-এ $\text{Zn(OH)}_2$ জটিল আয়ন গঠন করে দ্রবীভূত হয়, কিন্তু $\text{Al(OH)}_3$ অদ্রবণীয় থাকে।'),
    ('চিকিৎসাক্ষেত্রে MRI ব্যবহারের বড় সুবিধা কী?', 'mcq', '["এতে ক্ষতিকর আয়োনাইজিং বিকিরণ নেই","খরচ শূন্য","দ্রুত তাপ উৎপন্ন করে","এক্স-রে ব্যবহার করে"]'::jsonb, 'এতে ক্ষতিকর আয়োনাইজিং বিকিরণ নেই', 1.00, 'MRI-তে এক্স-রে বা গামা রশ্মির মতো ক্ষতিকর আয়োনাইজিং বিকিরণ ব্যবহৃত হয় না।'),
    ('জাল টাকা শনাক্তকরণে কোন তরঙ্গদৈর্ঘ্যের UV রশ্মি ব্যবহৃত হয়?', 'mcq', '["$230\\text{–}375\\text{ nm}$","$780\\text{–}1000\\text{ nm}$","$1\\text{–}10\\text{ nm}$","$500\\text{–}600\\text{ nm}$"]'::jsonb, '$230\text{–}375\text{ nm}$', 1.00, 'নিরাপত্তা কালি উদ্দীপ্ত করতে সাধারণত $230\text{–}375\text{ nm}$ (বিশেষত $\sim 365\text{ nm}$) তরঙ্গদৈর্ঘ্যের UV-A রশ্মি ব্যবহৃত হয়।'),
    ('শিখা পরীক্ষায় প্লাটিনাম তার ব্যবহার করা হয় কেন?', 'mcq', '["এটি সস্তা","এটি রাসায়নিকভাবে নিষ্ক্রিয় এবং এর গলনাঙ্ক অত্যন্ত উচ্চ","এটি নিজেই শিখায় নীল বর্ণ দেয়","এটি অ্যাসিডে দ্রবীভূত হয়"]'::jsonb, 'এটি রাসায়নিকভাবে নিষ্ক্রিয় এবং এর গলনাঙ্ক অত্যন্ত উচ্চ', 1.00, 'প্লাটিনাম তার শিখায় কোনো নিজস্ব বর্ণ দেয় না, গলে না এবং $\text{HCl}$-এর সাথে বিক্রিয়া করে না।'),
    ('কোন আয়ন শনাক্তকরণে সোডিয়াম নাইট্রোপ্রুসাইড ব্যবহার করা হয়?', 'mcq', '["$\\text{SO}_4^{2-}$","$\\text{S}^{2-}$ (সালফাইড)","$\\text{Cl}^-$","$\\text{NO}_3^-$"]'::jsonb, '$\text{S}^{2-}$ (সালফাইড)', 1.00, 'সালফাইড আয়ন ($\text{S}^{2-}$) সোডিয়াম নাইট্রোপ্রুসাইডের সাথে বেগুনি বর্ণ সৃষ্টি করে।'),
    ('$\text{CO}_2$ গ্যাস চুনের পানিতে চালনা করলে চুনের পানি ঘোলা হয় কিসের অধঃক্ষেপের কারণে?', 'mcq', '["$\\text{Ca(OH)}_2$","$\\text{CaCO}_3$","$\\text{Ca(HCO}_3)_2$","$\\text{CaO}$"]'::jsonb, '$\text{CaCO}_3$', 1.00, 'অদ্রবণীয় ক্যালসিয়াম কার্বনেট ($\text{CaCO}_3$) গঠিত হওয়ার কারণে চুনের পানি ঘোলা হয়।'),
    ('ঘোলা চুনের পানিতে অতিরিক্ত $\text{CO}_2$ চালনা করলে পানি আবার স্বচ্ছ হয় কেন?', 'mcq', '["দ্রবণীয় $\\text{Ca(HCO}_3)_2$ গঠিত হয় বলে","$\\text{CaCO}_3$ বাষ্পীভূত হয় বলে","$\\text{CaO}$ তৈরি হয় বলে","অ্যাসিড নষ্ট হয় বলে"]'::jsonb, 'দ্রবণীয় $\text{Ca(HCO}_3)_2$ গঠিত হয় বলে', 1.00, 'অতিরিক্ত $\text{CO}_2$-এর সাথে বিক্রিয়ায় পানিতে দ্রবণীয় ক্যালসিয়াম বাইকার্বনেট $\text{Ca(HCO}_3)_2$ তৈরি হয়।'),
    ('আংশিক শোষণের মাধ্যমে কোন পদার্থের ঘনমাত্রা নির্ণয় করার পদ্ধতিকে কী বলে?', 'mcq', '["টাইট্রেশন","কালারিমিতি বা স্পেকট্রোফটোমেট্রি","কেলাসন","পাতন"]'::jsonb, 'কালারিমিতি বা স্পেকট্রোফটোমেট্রি', 1.00, 'আলোর শোষণ পরিমাপ করে দ্রবণের ঘনমাত্রা নির্ণয়ের পদ্ধতিকে স্পেকট্রোফটোমেট্রি (বা কালারিমিতি) বলে।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: গুণগত রসায়ন সেট ০৪ - টপিকভিত্তিক (৪র্থ অংশ)
-- Subject: রসায়ন ১ম পত্র | Chapter: গুণগত রসায়ন | Questions: 50
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'গুণগত রসায়ন সেট ০৪ - টপিকভিত্তিক (৪র্থ অংশ)', 'রসায়ন ১ম পত্র', 'গুণগত রসায়ন', 50.00,
        'পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('$25^\circ\text{C}$ তাপমাত্রায় $\text{PbCl}_2$-এর দ্রাব্যতা $0.01\text{ mol/L}$ হলে $K_{sp}$ কত?', 'mcq', '["$1 \\times 10^{-6}$","$4 \\times 10^{-6}$","$2 \\times 10^{-4}$","$1 \\times 10^{-4}$"]'::jsonb, '$4 \times 10^{-6}$', 1.00, '$K_{sp} = 4S^3 = 4 \times (0.01)^3 = 4 \times 10^{-6}$।'),
    ('$K_{ip} = K_{sp}$ হলে দ্রবণটি কেমন হবে?', 'mcq', '["অসম্পৃক্ত দ্রবণ","সম্পৃক্ত দ্রবণ","অতিপৃক্ত দ্রবণ","কলয়েড দ্রবণ"]'::jsonb, 'সম্পৃক্ত দ্রবণ', 1.00, '$K_{ip} = K_{sp}$ হলে দ্রবণটি ঠিক সম্পৃক্ত অবস্থায় থাকে, কোনো অধঃক্ষেপ পড়ে না।'),
    ('কোনটি একটি স্বল্পদ্রবণীয় লবণ নয়?', 'mcq', '["$\\text{AgCl}$","$\\text{BaSO}_4$","$\\text{NaCl}$","$\\text{PbI}_2$"]'::jsonb, '$\text{NaCl}$', 1.00, '$\text{NaCl}$ পানিতে অতি মাত্রায় দ্রবণীয়; তাই এর ক্ষেত্রে $K_{sp}$ সাধারণত প্রযোজ্য নয়।'),
    ('দ্রাব্যতা (Solubility) কিসের ওপর নির্ভর করে?', 'mcq', '["কেবল দ্রবের প্রকৃতি","কেবল তাপমাত্রা","দ্রব ও দ্রাবকের প্রকৃতি এবং তাপমাত্রা","কেবল চাপ"]'::jsonb, 'দ্রব ও দ্রাবকের প্রকৃতি এবং তাপমাত্রা', 1.00, 'কঠিন-তরল দ্রবণে দ্রাব্যতা দ্রব, দ্রাবকের প্রকৃতি ও তাপমাত্রার ওপর নির্ভর করে।'),
    ('স্বল্পদ্রবণীয় লবণ $\text{AgCl}$-এর দ্রাব্যতা $S\text{ mol/L}$ হলে এর দ্রাব্যতা গুণফল $K_{sp}$ কত?', 'mcq', '["$S$","$S^2$","$4S^3$","$2S^2$"]'::jsonb, '$S^2$', 1.00, '$\text{AgCl} \rightleftharpoons \text{Ag}^+ + \text{Cl}^-$; তাই $K_{sp} = S \cdot S = S^2$।'),
    ('$\text{CaF}_2$-এর দ্রাব্যতা $S\text{ mol/L}$ হলে এর দ্রাব্যতা গুণফল $K_{sp}$-এর রাশিমালা কোনটি?', 'mcq', '["$S^2$","$4S^3$","$27S^4$","$108S^5$"]'::jsonb, '$4S^3$', 1.00, '$\text{CaF}_2 \rightleftharpoons \text{Ca}^{2+} + 2\text{F}^-$; $K_{sp} = (S)(2S)^2 = 4S^3$।'),
    ('$\text{Al(OH)}_3$-এর দ্রাব্যতা $S$ হলে এর $K_{sp}$ কত?', 'mcq', '["$4S^3$","$9S^3$","$27S^4$","$108S^5$"]'::jsonb, '$27S^4$', 1.00, '$\text{Al(OH)}_3 \rightleftharpoons \text{Al}^{3+} + 3\text{OH}^-$; $K_{sp} = (S)(3S)^3 = 27S^4$।'),
    ('$\text{Ca}_3(\text{PO}_4)_2$-এর দ্রাব্যতা $S\text{ mol/L}$ হলে $K_{sp}$ কত?', 'mcq', '["$27S^4$","$4S^3$","$108S^5$","$36S^5$"]'::jsonb, '$108S^5$', 1.00, '$\text{Ca}_3(\text{PO}_4)_2 \rightleftharpoons 3\text{Ca}^{2+} + 2\text{PO}_4^{3-}$; $K_{sp} = (3S)^3(2S)^2 = 27S^3 \cdot 4S^2 = 108S^5$।'),
    ('কোন শর্তে দ্রবণ থেকে লবণের অধঃক্ষেপ (Precipitation) পড়ে?', 'mcq', '["$K_{ip} < K_{sp}$","$K_{ip} = K_{sp}$","$K_{ip} > K_{sp}$","$K_{ip} = 0$"]'::jsonb, '$K_{ip} > K_{sp}$', 1.00, 'আয়নিক গুণফল ($K_{ip}$) দ্রাব্যতা গুণফল ($K_{sp}$)-এর চেয়ে বেশি হলে দ্রবণ অতিপৃক্ত হয় এবং অধঃক্ষেপ পড়ে।'),
    ('$K_{ip} < K_{sp}$ হলে দ্রবণটির অবস্থা কী?', 'mcq', '["অসম্পৃক্ত (অধঃক্ষেপ পড়বে না)","সম্পৃক্ত","অতিপৃক্ত (অধঃক্ষেপ পড়বে)","অস্বচ্ছ"]'::jsonb, 'অসম্পৃক্ত (অধঃক্ষেপ পড়বে না)', 1.00, '$K_{ip} < K_{sp}$ হলে দ্রবণ অসম্পৃক্ত থাকে এবং আরও দ্রব দ্রবীভূত হতে পারে।'),
    ('দ্রাব্যতা গুণফল ($K_{sp}$) নিচের কোনটির ওপর নির্ভর করে?', 'mcq', '["আয়নের ঘনমাত্রা","তাপমাত্রা","সমআয়নের উপস্থিতি","চাপ"]'::jsonb, 'তাপমাত্রা', 1.00, '$K_{sp}$ একটি সাম্য ধ্রুবক, যা কেবল তাপমাত্রার ওপর নির্ভরশীল; ঘনমাত্রা বা সমআয়নের ওপর নয়।'),
    ('$25^\circ\text{C}$ তাপমাত্রায় $\text{AgCl}$-এর দ্রাব্যতা $1.0 \times 10^{-5}\text{ mol/L}$ হলে $K_{sp}$ কত?', 'mcq', '["$1.0 \\times 10^{-5}$","$1.0 \\times 10^{-10}$","$2.0 \\times 10^{-5}$","$1.0 \\times 10^{-15}$"]'::jsonb, '$1.0 \times 10^{-10}$', 1.00, '$K_{sp} = S^2 = (1.0 \times 10^{-5})^2 = 1.0 \times 10^{-10}$।'),
    ('$\text{BaSO}_4$-এর $K_{sp} = 1.6 \times 10^{-9}$ হলে এর দ্রাব্যতা কত $\text{mol/L}$?', 'mcq', '["$4 \\times 10^{-5}$","$1.6 \\times 10^{-4}$","$8 \\times 10^{-5}$","$2 \\times 10^{-5}$"]'::jsonb, '$4 \times 10^{-5}$', 1.00, '$S = \sqrt{K_{sp}} = \sqrt{16 \times 10^{-10}} = 4 \times 10^{-5}\text{ mol/L}$।'),
    ('$\text{Mg(OH)}_2$-এর $K_{sp} = 4 \times 10^{-12}$ হলে এর মোলার দ্রাব্যতা কত?', 'mcq', '["$10^{-4}\\text{ mol/L}$","$2 \\times 10^{-4}\\text{ mol/L}$","$10^{-3}\\text{ mol/L}$","$4 \\times 10^{-4}\\text{ mol/L}$"]'::jsonb, '$10^{-4}\text{ mol/L}$', 1.00, '$4S^3 = 4 \times 10^{-12} \implies S^3 = 10^{-12} \implies S = 10^{-4}\text{ mol/L}$।'),
    ('সমআয়ন প্রভাবে (Common ion effect) স্বল্পদ্রবণীয় তড়িৎবিশ্লেষ্যের দ্রাব্যতার কী পরিবর্তন হয়?', 'mcq', '["বৃদ্ধি পায়","হ্রাস পায়","অপরিবর্তিত থাকে","শূন্য হয়"]'::jsonb, 'হ্রাস পায়', 1.00, 'লা-শাতেলিয়ার নীতি অনুসারে সমআয়ন যোগ করলে সাম্যাবস্থা পেছনের দিকে সরে যায়, ফলে দ্রাব্যতা হ্রাস পায়।'),
    ('$\text{NaCl}$-এর সম্পৃক্ত দ্রবণে $\text{HCl}$ গ্যাস চালনা করলে $\text{NaCl}$-এর বিশুদ্ধ কেলাস অধঃক্ষিপ্ত হয় কোন প্রভাবে?', 'mcq', '["তাপমাত্রার প্রভাব","সমআয়ন প্রভাব ($\\text{Cl}^-$ আয়ন)","চাপের প্রভাব","আর্দ্রবিশ্লেষণ"]'::jsonb, 'সমআয়ন প্রভাব ($\text{Cl}^-$ আয়ন)', 1.00, '$\text{HCl}$ থেকে প্রাপ্ত সমআয়ন $\text{Cl}^-$ এর কারণে $\text{NaCl}$-এর আয়নিক গুণফল $K_{sp}$-কে ছাড়িয়ে যায় ও অধঃক্ষেপ পড়ে।'),
    ('$\text{AgCl}$ নিচের কোন দ্রবণে সবচেয়ে কম দ্রবণীয় হবে?', 'mcq', '["বিশুদ্ধ পানি","$0.1\\text{ M NaCl}$ দ্রবণ","$0.2\\text{ M CaCl}_2$ দ্রবণ","$0.05\\text{ M KCl}$ দ্রবণ"]'::jsonb, '$0.2\text{ M CaCl}_2$ দ্রবণ', 1.00, '$0.2\text{ M CaCl}_2$ দ্রবণে $\text{Cl}^-$ আয়নের ঘনমাত্রা সর্বোচ্চ ($0.4\text{ M}$), তাই সমআয়ন প্রভাবে দ্রাব্যতা সর্বনিম্ন হবে।'),
    ('একটি $\text{AB}_2$ প্রকারের লবণের $K_{sp}$ ও দ্রাব্যতা $S$-এর সম্পর্ক কী?', 'mcq', '["$K_{sp} = S^2$","$K_{sp} = 4S^3$","$K_{sp} = 27S^4$","$K_{sp} = S^3$"]'::jsonb, '$K_{sp} = 4S^3$', 1.00, '$\text{AB}_2 \rightleftharpoons \text{A}^{2+} + 2\text{B}^-$; সুতরাং $K_{sp} = S(2S)^2 = 4S^3$।'),
    ('কোনো তাপমাত্রায় $50\text{ g}$ সম্পৃক্ত দ্রবণে $10\text{ g}$ দ্রব দ্রবীভূত থাকলে ঐ তাপমাত্রায় দ্রবের দ্রাব্যতা কত (গ্রাম/$100\text{ g}$ দ্রাবকে)?', 'mcq', '["$20$","$25$","$50$","$10$"]'::jsonb, '$25$', 1.00, 'দ্রাবকের ভর $= 50 - 10 = 40\text{ g}$; দ্রাব্যতা $S = \frac{10}{40} \times 100 = 25$।'),
    ('কোন লবণটির দ্রাব্যতা তাপমাত্রা বৃদ্ধির সাথে সাথে হ্রাস পায়?', 'mcq', '["$\\text{KNO}_3$","$\\text{NaCl}$","$\\text{CaSO}_4$ বা $\\text{Ce}_2(\\text{SO}_4)_3$","$\\text{NH}_4\\text{Cl}$"]'::jsonb, '$\text{CaSO}_4$ বা $\text{Ce}_2(\text{SO}_4)_3$', 1.00, 'তাপোৎপাদী দ্রবণের ক্ষেত্রে (যেমন $\text{CaSO}_4, \text{Li}_2\text{CO}_3, \text{Ce}_2(\text{SO}_4)_3$) তাপমাত্রা বাড়ালে দ্রাব্যতা কমে।'),
    ('তাপহারী দ্রবণ প্রক্রিয়ায় ($\Delta H > 0$) তাপমাত্রা বৃদ্ধি করলে দ্রাব্যতা কী হয়?', 'mcq', '["কমে","বাড়ে","স্থির থাকে","শূন্য হয়"]'::jsonb, 'বাড়ে', 1.00, 'লা-শাতেলিয়ার নীতি অনুসারে তাপহারী দ্রবণে ($\Delta H > 0$) তাপমাত্রা বাড়ালে দ্রাব্যতা বাড়ে।'),
    ('$\text{KNO}_3$-এর দ্রবণ প্রক্রিয়া তাপহারী। তাপমাত্রা কমালে এর দ্রাব্যতা কী হবে?', 'mcq', '["বাড়বে","কমবে","অপরিবর্তিত থাকবে","অসীম হবে"]'::jsonb, 'কমবে', 1.00, 'তাপহারী প্রক্রিয়ায় তাপমাত্রা কমালে দ্রাব্যতা কমে এবং অতিরিক্ত দ্রব কেলাসিত হয়।'),
    ('গ্লবার লবণ ($\text{Na}_2\text{SO}_4 \cdot 10\text{H}_2\text{O}$)-এর দ্রাব্যতা কত ডিগ্রি সেলসিয়াস পর্যন্ত বেড়ে তারপর কমে?', 'mcq', '["$25^\\circ\\text{C}$","$32.4^\\circ\\text{C}$","$50^\\circ\\text{C}$","$100^\\circ\\text{C}$"]'::jsonb, '$32.4^\circ\text{C}$', 1.00, '$32.4^\circ\text{C}$ পর্যন্ত $\text{Na}_2\text{SO}_4 \cdot 10\text{H}_2\text{O}$-এর দ্রাব্যতা বাড়ে, এরপর অনার্দ্র $\text{Na}_2\text{SO}_4$-এ পরিণত হওয়ায় দ্রাব্যতা কমতে থাকে।'),
    ('একটি $\text{A}_2\text{B}_3$ প্রকারের লবণের $K_{sp}$ ও দ্রাব্যতা $S$-এর সম্পর্ক কোনটি?', 'mcq', '["$27S^4$","$108S^5$","$4S^3$","$36S^5$"]'::jsonb, '$108S^5$', 1.00, '$\text{A}_2\text{B}_3 \rightleftharpoons 2\text{A}^{3+} + 3\text{B}^{2-}$; $K_{sp} = (2S)^2(3S)^3 = 108S^5$।'),
    ('ধাতব হাইড্রোক্সাইডের অধঃক্ষেপণে গ্রুপ-III বিকারক হিসেবে $\text{NH}_4\text{OH}$-এর সাথে $\text{NH}_4\text{Cl}$ যোগ করা হয় কেন?', 'mcq', '["$\\text{OH}^-$ আয়নের ঘনমাত্রা বাড়াতে","সমআয়ন প্রভাবে $\\text{OH}^-$ আয়নের ঘনমাত্রা কমাতে","তাপমাত্রা কমাতে","দ্রবণের আয়তন বাড়াতে"]'::jsonb, 'সমআয়ন প্রভাবে $\text{OH}^-$ আয়নের ঘনমাত্রা কমাতে', 1.00, '$\text{NH}_4\text{Cl}$-এর $\text{NH}_4^+$ সমআয়ন প্রভাবে $\text{NH}_4\text{OH}$-এর বিয়োজন কমিয়ে $\text{OH}^-$ নিয়ন্ত্রণ করে, যাতে কেবল গ্রুপ-III ক্যাটায়ন অধঃক্ষিপ্ত হয়।'),
    ('গ্রুপ-II ক্যাটায়ন শনাক্তকরণে $\text{H}_2\text{S}$ গ্যাসের সাথে লঘু $\text{HCl}$ ব্যবহার করা হয় কেন?', 'mcq', '["$\\text{S}^{2-}$ আয়নের ঘনমাত্রা বাড়াতে","সমআয়ন $\\text{H}^+$ এর মাধ্যমে $\\text{S}^{2-}$ আয়নের ঘনমাত্রা কমাতে","$\\text{H}_2\\text{S}$ গ্যাস তৈরি করতে","অক্সিজেন দূর করতে"]'::jsonb, 'সমআয়ন $\text{H}^+$ এর মাধ্যমে $\text{S}^{2-}$ আয়নের ঘনমাত্রা কমাতে', 1.00, '$\text{HCl}$-এর $\text{H}^+$ সমআয়ন প্রভাবে $\text{H}_2\text{S}$-এর বিয়োজন কমায়, ফলে কম $K_{sp}$ বিশিষ্ট গ্রুপ-II সালফাইডই কেবল অধঃক্ষিপ্ত হয়।'),
    ('সমআয়ন প্রভাব নিচের কোন নীতি অনুসরণ করে?', 'mcq', '["আউফবাউ নীতি","লা-শাতেলিয়ার নীতি","পাউলির নীতি","হেনরির সূত্র"]'::jsonb, 'লা-শাতেলিয়ার নীতি', 1.00, 'সমআয়ন প্রভাব সাম্যাবস্থার ওপর ঘনমাত্রার পরিবর্তনের প্রভাব, যা লা-শাতেলিয়ার নীতি দ্বারা ব্যাখ্যাত।'),
    ('$0.1\text{ M NaCl}$ দ্রবণে $\text{AgCl}$ ($K_{sp} = 1.8 \times 10^{-10}$)-এর দ্রাব্যতা প্রায় কত?', 'mcq', '["$1.8 \\times 10^{-10}\\text{ M}$","$1.8 \\times 10^{-9}\\text{ M}$","$1.34 \\times 10^{-5}\\text{ M}$","$1.8 \\times 10^{-11}\\text{ M}$"]'::jsonb, '$1.8 \times 10^{-9}\text{ M}$', 1.00, '$K_{sp} = S \times (0.1 + S) \approx 0.1 S \implies S = \frac{1.8 \times 10^{-10}}{0.1} = 1.8 \times 10^{-9}\text{ M}$।'),
    ('যদি $\text{AgCl}$-এর $K_{sp} = 10^{-10}$ হয়, তবে সমআয়তন $10^{-4}\text{ M AgNO}_3$ ও $10^{-4}\text{ M NaCl}$ মেশালে কী ঘটবে?', 'mcq', '["কোনো অধঃক্ষেপ পড়বে না","$\\text{AgCl}$-এর সাদা অধঃক্ষেপ পড়বে","দ্রবণ অসম্পৃক্ত থাকবে","$\\text{NaNO}_3$ অধঃক্ষিপ্ত হবে"]'::jsonb, '$\text{AgCl}$-এর সাদা অধঃক্ষেপ পড়বে', 1.00, 'মিশ্রণে ঘনমাত্রা অর্ধেক হয়ে $[\text{Ag}^+] = 5\times 10^{-5}$, $[\text{Cl}^-] = 5\times 10^{-5}$; $K_{ip} = 2.5\times 10^{-9} > 10^{-10}$, তাই অধঃক্ষেপ পড়বে।'),
    ('দ্রাব্যতা গুণফল নিচের কোন ক্ষেত্রে প্রযোজ্য?', 'mcq', '["তীব্র তড়িৎবিশ্লেষ্য","অতড়িৎবিশ্লেষ্য (যেমন: চিনি)","স্বল্পদ্রবণীয় তড়িৎবিশ্লেষ্য লবণ","গ্যাসীয় মিশ্রণ"]'::jsonb, 'স্বল্পদ্রবণীয় তড়িৎবিশ্লেষ্য লবণ', 1.00, 'কেবল পানিতে অতি সামান্য দ্রবণীয় তড়িৎবিশ্লেষ্য লবণের ক্ষেত্রে দ্রাব্যতা গুণফল প্রযোজ্য।'),
    ('একই দ্রবণে দুটি লবণ থাকলে কোন লবণটি আগে অধঃক্ষিপ্ত হবে?', 'mcq', '["যার $K_{sp}$ বেশি","যার আয়নিক গুণফল $K_{ip}$ আগে তার $K_{sp}$-কে অতিক্রম করবে","যার আণবিক ভর বেশি","উভয়েই একসাথে"]'::jsonb, 'যার আয়নিক গুণফল $K_{ip}$ আগে তার $K_{sp}$-কে অতিক্রম করবে', 1.00, 'বিকারক যোগ করার সাথে সাথে যে লবণের $K_{ip}$ প্রথমে তার $K_{sp}$-কে ছাড়িয়ে যায়, সেটি আগে অধঃক্ষিপ্ত হয়।'),
    ('মোলার দ্রাব্যতা-এর একক কী?', 'mcq', '["$\\text{g/L}$","$\\text{mol/L}$","$\\text{g/100g}$","একক নেই"]'::jsonb, '$\text{mol/L}$', 1.00, 'প্রতি লিটার সম্পৃক্ত দ্রবণে দ্রবীভূত দ্রবের মোল সংখ্যাকে মোলার দ্রাব্যতা বলে, যার একক $\text{mol/L}$ বা $\text{M}$।'),
    ('$\text{Ag}_2\text{CrO}_4$-এর দ্রাব্যতা $S$ হলে এর $K_{sp}$ কত?', 'mcq', '["$S^2$","$2S^3$","$4S^3$","$27S^4$"]'::jsonb, '$4S^3$', 1.00, '$\text{Ag}_2\text{CrO}_4 \rightleftharpoons 2\text{Ag}^+ + \text{CrO}_4^{2-}$; $K_{sp} = (2S)^2(S) = 4S^3$।'),
    ('$\text{Fe(OH)}_3$-এর দ্রাব্যতা $S$ হলে এর $K_{sp}$ কত?', 'mcq', '["$4S^3$","$9S^3$","$27S^4$","$108S^5$"]'::jsonb, '$27S^4$', 1.00, '$\text{Fe(OH)}_3 \rightleftharpoons \text{Fe}^{3+} + 3\text{OH}^-$; $K_{sp} = S \cdot (3S)^3 = 27S^4$।'),
    ('$\text{CaCO}_3$-এর $K_{sp} = 4.9 \times 10^{-9}$ হলে এর দ্রাব্যতা $\text{g/L}$ এককে কত? ($\text{CaCO}_3$-এর ভর $= 100$)', 'mcq', '["$7 \\times 10^{-5}\\text{ g/L}$","$7 \\times 10^{-3}\\text{ g/L}$","$4.9 \\times 10^{-7}\\text{ g/L}$","$7 \\times 10^{-2}\\text{ g/L}$"]'::jsonb, '$7 \times 10^{-3}\text{ g/L}$', 1.00, '$S = \sqrt{4.9 \times 10^{-9}} = \sqrt{49 \times 10^{-10}} = 7\times 10^{-5}\text{ mol/L}$; $\text{g/L}$-এ $7\times 10^{-5} \times 100 = 7\times 10^{-3}\text{ g/L}$।'),
    ('ক্যালসিয়াম হাইড্রোক্সাইডের ($\text{Ca(OH)}_2$) সম্পৃক্ত দ্রবণের $\text{pH} = 12$ হলে এর $K_{sp}$ কত?', 'mcq', '["$5 \\times 10^{-7}$","$1 \\times 10^{-6}$","$4 \\times 10^{-6}$","$5 \\times 10^{-6}$"]'::jsonb, '$5 \times 10^{-7}$', 1.00, '$\text{pH}=12 \implies \text{pOH}=2 \implies [\text{OH}^-] = 10^{-2}\text{ M}$; $[\text{Ca}^{2+}] = 0.5\times 10^{-2}$; $K_{sp} = (0.5\times 10^{-2})(10^{-2})^2 = 5\times 10^{-7}$।'),
    ('দ্রাব্যতা লেখচিত্রে (Solubility curve) কোন অক্ষে তাপমাত্রা বসানো হয়?', 'mcq', '["$Y$-অক্ষে","$X$-অক্ষে","যেকোনো অক্ষে","তাপমাত্রা থাকে না"]'::jsonb, '$X$-অক্ষে', 1.00, 'সাধারণত $X$-অক্ষে তাপমাত্রা এবং $Y$-অক্ষে দ্রাব্যতা বসিয়ে দ্রাব্যতা লেখ অঙ্কন করা হয়।'),
    ('কোনটি পানিতে অদ্রবণীয় (অত্যন্ত কম দ্রাব্য)?', 'mcq', '["$\\text{NaNO}_3$","$\\text{KCl}$","$\\text{BaSO}_4$","$\\text{NH}_4\\text{Cl}$"]'::jsonb, '$\text{BaSO}_4$', 1.00, '$\text{BaSO}_4$-এর $K_{sp} \approx 10^{-10}$, যা পানিতে প্রায় অদ্রবণীয়; বাকিগুলো অতি দ্রবণীয়।'),
    ('তাপমাত্রা বৃদ্ধিতে $\text{Ca(OH)}_2$-এর দ্রাব্যতা কী হয়?', 'mcq', '["বাড়ে","কমে","একই থাকে","শূন্য হয়"]'::jsonb, 'কমে', 1.00, '$\text{Ca(OH)}_2$-এর দ্রবণ তাপোৎপাদী প্রক্রিয়া হওয়ায় তাপমাত্রা বাড়ালে দ্রাব্যতা কমে।'),
    ('একটি দ্রবণে $\text{Ag}^+$ আয়নের ঘনমাত্রা $10^{-3}\text{ M}$ এবং $\text{AgCl}$-এর $K_{sp} = 1.8 \times 10^{-10}$। $\text{AgCl}$-এর অধঃক্ষেপ শুরু হতে ন্যূনতম কত ঘনমাত্রার $\text{Cl}^-$ প্রয়োজন?', 'mcq', '["$1.8 \\times 10^{-7}\\text{ M}$","$1.8 \\times 10^{-13}\\text{ M}$","$1.8 \\times 10^{-10}\\text{ M}$","$10^{-3}\\text{ M}$"]'::jsonb, '$1.8 \times 10^{-7}\text{ M}$', 1.00, 'অধঃক্ষেপের শর্ত: $[\text{Cl}^-] > \frac{K_{sp}}{[\text{Ag}^+]} = \frac{1.8 \times 10^{-10}}{10^{-3}} = 1.8 \times 10^{-7}\text{ M}$।'),
    ('পানিতে গ্যাসের দ্রাব্যতা তাপমাত্রা বৃদ্ধিতে কী হয়?', 'mcq', '["বৃদ্ধি পায়","হ্রাস পায়","অপরিবর্তিত থাকে","দ্বিগুণ হয়"]'::jsonb, 'হ্রাস পায়', 1.00, 'গ্যাসের দ্রবীভবন তাপোৎপাদী প্রক্রিয়া, তাই তাপমাত্রা বাড়ালে গ্যাসের দ্রাব্যতা হ্রাস পায়।'),
    ('পানিতে গ্যাসের দ্রাব্যতা চাপ বৃদ্ধিতে কীভাবে পরিবর্তিত হয়?', 'mcq', '["হ্রাস পায়","চাপের সমানুপাতিক হারে বৃদ্ধি পায় (হেনরির সূত্র)","অপরিবর্তিত থাকে","শূন্য হয়"]'::jsonb, 'চাপের সমানুপাতিক হারে বৃদ্ধি পায় (হেনরির সূত্র)', 1.00, 'হেনরির সূত্রানুসারে স্থির তাপমাত্রায় তরলে গ্যাসের দ্রাব্যতা প্রযুক্ত চাপের সমানুপাতিক।'),
    ('$\text{PbI}_2$-এর $K_{sp} = 3.2 \times 10^{-8}$ হলে এর মোলার দ্রাব্যতা কত?', 'mcq', '["$2 \\times 10^{-3}\\text{ M}$","$4 \\times 10^{-3}\\text{ M}$","$1 \\times 10^{-3}\\text{ M}$","$8 \\times 10^{-3}\\text{ M}$"]'::jsonb, '$2 \times 10^{-3}\text{ M}$', 1.00, '$4S^3 = 32 \times 10^{-9} \implies S^3 = 8 \times 10^{-9} \implies S = 2 \times 10^{-3}\text{ M}$।'),
    ('$\text{BaCl}_2$ দ্রবণে সামান্য $\text{H}_2\text{SO}_4$ যোগ করলে সাদা অধঃক্ষেপ পড়ে কেন?', 'mcq', '["$K_{ip}(\\text{BaSO}_4) > K_{sp}(\\text{BaSO}_4)$","$K_{ip}(\\text{BaSO}_4) < K_{sp}(\\text{BaSO}_4)$","$\\text{HCl}$ অধঃক্ষিপ্ত হয়","সমআয়ন প্রভাব"]'::jsonb, '$K_{ip}(\text{BaSO}_4) > K_{sp}(\text{BaSO}_4)$', 1.00, '$\text{BaSO}_4$-এর $K_{sp}$ অত্যন্ত কম হওয়ায় সামান্য $\text{SO}_4^{2-}$ যোগেই $K_{ip} > K_{sp}$ হয়ে অধঃক্ষেপ পড়ে।'),
    ('কোনো নির্দিষ্ট তাপমাত্রায় $100\text{ g}$ পানিতে সর্বোচ্চ যে পরিমাণ দ্রব দ্রবীভূত হয়ে সম্পৃক্ত দ্রবণ তৈরি করে তাকে কী বলে?', 'mcq', '["ঘনমাত্রা","মোলালিটি","দ্রাব্যতা","আয়নিক গুণফল"]'::jsonb, 'দ্রাব্যতা', 1.00, 'নির্দিষ্ট তাপমাত্রায় $100\text{ g}$ দ্রাবকে সর্বাধিক দ্রবীভূত দ্রবের গ্রাম সংখ্যাকে ঐ দ্রবের দ্রাব্যতা বলে।'),
    ('$\text{MgCO}_3$-এর $K_{sp}$ এর একক কী হবে?', 'mcq', '["$\\text{mol/L}$","$\\text{mol}^2\\text{L}^{-2}$","$\\text{mol}^3\\text{L}^{-3}$","একক নেই"]'::jsonb, '$\text{mol}^2\text{L}^{-2}$', 1.00, '$\text{MgCO}_3 \rightleftharpoons \text{Mg}^{2+} + \text{CO}_3^{2-}$, তাই $K_{sp}$-এর একক $(\text{mol/L})^2 = \text{mol}^2\text{L}^{-2}$।'),
    ('$\text{CaF}_2$-এর $K_{sp}$ এর একক কোনটি?', 'mcq', '["$\\text{mol}^2\\text{L}^{-2}$","$\\text{mol}^3\\text{L}^{-3}$","$\\text{mol}^4\\text{L}^{-4}$","$\\text{mol/L}$"]'::jsonb, '$\text{mol}^3\text{L}^{-3}$', 1.00, '$K_{sp} = [\text{Ca}^{2+}][\text{F}^-]^2$, যার একক $(\text{mol/L})(\text{mol/L})^2 = \text{mol}^3\text{L}^{-3}$।'),
    ('অতিপৃক্ত দ্রবণ (Supersaturated solution) কেমন?', 'mcq', '["স্থায়ী","অস্থায়ী (সামান্য নাড়া দিলে বা কেলাস দিলে অতিরিক্ত দ্রব অধঃক্ষিপ্ত হয়)","সবসময় বর্ণহীন","কেবল গ্যাসীয় হয়"]'::jsonb, 'অস্থায়ী (সামান্য নাড়া দিলে বা কেলাস দিলে অতিরিক্ত দ্রব অধঃক্ষিপ্ত হয়)', 1.00, 'অতিপৃক্ত দ্রবণ অস্থিতিশীল এবং এতে $K_{ip} > K_{sp}$ থাকে।'),
    ('দুটি পাত্রে সমান ঘনমাত্রার $\text{AgCl}$ সম্পৃক্ত দ্রবণ আছে। একটিতে $\text{KNO}_3$ যোগ করলে $\text{AgCl}$-এর দ্রাব্যতা কী হবে?', 'mcq', '["কমবে","সামান্য বাড়বে (লবণ প্রভাব)","শূন্য হবে","অসীম হবে"]'::jsonb, 'সামান্য বাড়বে (লবণ প্রভাব)', 1.00, 'ভিন্ন-আয়ন যুক্ত লবণ ($\text{KNO}_3$) যোগ করলে আয়নিক শক্তি বাড়ে, ফলে দ্রাব্যতা সামান্য বাড়ে (Diverse ion effect)।'),
    ('চিনি ও লবণের মধ্যে কোনটির দ্রাব্যতা $25^\circ\text{C}$ তাপমাত্রায় পানিতে বেশি?', 'mcq', '["খাবার লবণ ($\\text{NaCl}$)","চিনি (সুক্রোজ)","উভয়ের সমান","কোনোটিই দ্রবণীয় নয়"]'::jsonb, 'চিনি (সুক্রোজ)', 1.00, '$25^\circ\text{C}$-এ $100\text{ g}$ পানিতে $\text{NaCl}$ প্রায় $36\text{ g}$ দ্রবীভূত হয়, কিন্তু চিনি প্রায় $200\text{ g}$-এর বেশি দ্রবীভূত হয়।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: গুণগত রসায়ন সেট ০৫ - টপিকভিত্তিক (৫ম অংশ)
-- Subject: রসায়ন ১ম পত্র | Chapter: গুণগত রসায়ন | Questions: 50
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'গুণগত রসায়ন সেট ০৫ - টপিকভিত্তিক (৫ম অংশ)', 'রসায়ন ১ম পত্র', 'গুণগত রসায়ন', 50.00,
        'পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('কঠিন পদার্থের বিশোধনের সবচেয়ে উত্তম ও বহুল ব্যবহৃত পদ্ধতি কোনটি?', 'mcq', '["পাতন","কেলাসন (Crystallization)","বাষ্প পাতন","উর্ধ্বপাতন"]'::jsonb, 'কেলাসন (Crystallization)', 1.00, 'দ্রাব্যতার পার্থক্য কাজে লাগিয়ে কঠিন জৈব ও অজৈব যৌগ বিশোধনের উত্তম পদ্ধতি হলো কেলাসন।'),
    ('কেলাসন প্রক্রিয়ার মূলনীতি কী?', 'mcq', '["স্ফুটনাঙ্কের পার্থক্য","নির্দিষ্ট দ্রাবকে উষ্ণ ও শীতল অবস্থায় দ্রবের দ্রাব্যতার পার্থক্য","বাষ্পচাপের পার্থক্য","ঘনত্বের পার্থক্য"]'::jsonb, 'নির্দিষ্ট দ্রাবকে উষ্ণ ও শীতল অবস্থায় দ্রবের দ্রাব্যতার পার্থক্য', 1.00, 'উষ্ণ দ্রাবকে দ্রাব্যতা বেশি এবং শীতল অবস্থায় দ্রাব্যতা কম হওয়ার ধর্মকে কেলাসনে কাজে লাগানো হয়।'),
    ('খাবার লবণ ($\text{NaCl}$) ও $\text{KNO}_3$-এর মিশ্রণ থেকে উপাদানগুলোকে কোন পদ্ধতিতে পৃথক করা যায়?', 'mcq', '["উর্ধ্বপাতন","আংশিক কেলাসন (Fractional crystallization)","বাষ্প পাতন","ক্রোমাটোগ্রাফি"]'::jsonb, 'আংশিক কেলাসন (Fractional crystallization)', 1.00, 'তাপমাত্রার পরিবর্তনে $\text{KNO}_3$-এর দ্রাব্যতা দ্রুত পরিবর্তিত হয় কিন্তু $\text{NaCl}$-এর প্রায় স্থির থাকে, তাই আংশিক কেলাসনে পৃথক হয়।'),
    ('কোনটি উর্ধ্বপাতিত (Sublimable) পদার্থ?', 'mcq', '["$\\text{NaCl}$","ন্যাপথলিন ও কর্পূর","চিনি","গ্লুকোজ"]'::jsonb, 'ন্যাপথলিন ও কর্পূর', 1.00, 'ন্যাপথলিন, কর্পূর, আয়োডিন, বেনজয়িক অ্যাসিড ও অ্যামোনিয়াম ক্লোরাইড তাপ দিলে তরল না হয়ে সরাসরি বাষ্পে পরিণত হয়।'),
    ('কর্পূর ও বালি (বা লবণ)-এর মিশ্রণ থেকে কর্পূরকে কোন পদ্ধতিতে পৃথক করা হয়?', 'mcq', '["পাতন","উর্ধ্বপাতন (Sublimation)","কেলাসন","পরিস্রাবণ"]'::jsonb, 'উর্ধ্বপাতন (Sublimation)', 1.00, 'কর্পূর উদ্বায়ী কঠিন পদার্থ হওয়ায় উর্ধ্বপাতন পদ্ধতিতে সহজেই পৃথক করা যায়।'),
    ('সাধারণ পাতন (Simple Distillation) কখন ব্যবহার করা হয়?', 'mcq', '["তরলদ্বয়ের স্ফুটনাঙ্কের পার্থক্য $40^\\circ\\text{C}$-এর বেশি হলে","স্ফুটনাঙ্কের পার্থক্য $10^\\circ\\text{C}$-এর কম হলে","কঠিন পদার্থ পৃথক করতে","তাপবিয়োজ্য পদার্থের ক্ষেত্রে"]'::jsonb, 'তরলদ্বয়ের স্ফুটনাঙ্কের পার্থক্য $40^\circ\text{C}$-এর বেশি হলে', 1.00, 'দুটি মিশ্রণীয় তরলের স্ফুটনাঙ্কের পার্থক্য $40^\circ\text{C}$-এর বেশি হলে সাধারণ পাতন ব্যবহৃত হয়।'),
    ('দ্রাবক নিষ্কাশনে বণ্টন গুণাঙ্ক $K_D$-এর সূত্র কোনটি?', 'mcq', '["$K_D = \\frac{C_1}{C_2}$","$K_D = C_1 \\cdot C_2$","$K_D = C_1 + C_2$","$K_D = \\frac{C_1 - C_2}{C_2}$"]'::jsonb, '$K_D = \frac{C_1}{C_2}$', 1.00, 'স্থির তাপমাত্রায় দুটি অমিশ্রণীয় দ্রাবকে দ্রবের ঘনমাত্রার অনুপাত $K_D = \frac{C_1}{C_2}$ সর্বদা ধ্রুব থাকে।'),
    ('আংশিক পাতন (Fractional Distillation) কখন ব্যবহৃত হয়?', 'mcq', '["স্ফুটনাঙ্কের পার্থক্য $40^\\circ\\text{C}$-এর কম হলে","স্ফুটনাঙ্কের পার্থক্য $100^\\circ\\text{C}$-এর বেশি হলে","কেবল গ্যাস পৃথক করতে","অদ্রবণীয় কঠিন পৃথক করতে"]'::jsonb, 'স্ফুটনাঙ্কের পার্থক্য $40^\circ\text{C}$-এর কম হলে', 1.00, 'দুটি তরলের স্ফুটনাঙ্কের পার্থক্য খুব কম ($< 40^\circ\text{C}$) হলে অংশ-কলাম ব্যবহার করে আংশিক পাতন করা হয়।'),
    ('অপরিশোধিত পেট্রোলিয়াম (ক্রুড অয়েল) থেকে পেট্রোল, ডিজেল, কেরোসিন ইত্যাদি কোন পদ্ধতিতে পৃথক করা হয়?', 'mcq', '["বাষ্প পাতন","আংশিক পাতন","নিম্নচাপ পাতন","কেলাসন"]'::jsonb, 'আংশিক পাতন', 1.00, 'হাইড্রোকার্বনসমূহের স্ফুটনাঙ্ক কাছাকাছি হওয়ায় শিল্পক্ষেত্রে আংশিক পাতন ব্যবহার করা হয়।'),
    ('রেক্টিফায়েড স্পিরিট ($95.6\%$ ইথানল $+ 4.4\%$ পানি) একটি কী ধরনের মিশ্রণ?', 'mcq', '["সমস্ফুটন মিশ্রণ (Azeotropic mixture)","কলয়েড","সাসপেনশন","আদর্শ দ্রবণ"]'::jsonb, 'সমস্ফুটন মিশ্রণ (Azeotropic mixture)', 1.00, 'নির্দিষ্ট সংযুতির যে তরল মিশ্রণ একটি স্থির তাপমাত্রায় ফুটে, তাকে সমস্ফুটন বা অ্যাজিওট্রপিক মিশ্রণ বলে।'),
    ('সমস্ফুটন মিশ্রণকে সাধারণ বা আংশিক পাতনে পৃথক করা যায় না কেন?', 'mcq', '["তরল ও বাষ্পীয় অবস্থায় উপাদানের অনুপাত একই থাকে","তাপ দিলে ভেঙে যায়","স্ফুটনাঙ্ক শূন্য হয়","এরা অদ্রবণীয়"]'::jsonb, 'তরল ও বাষ্পীয় অবস্থায় উপাদানের অনুপাত একই থাকে', 1.00, 'অ্যাজিওট্রপিক মিশ্রণের তরল ও বাষ্পের সংযুতি একই থাকায় আংশিক পাতনে এদের পৃথক করা যায় না।'),
    ('কোন ধরনের যৌগ বিশোধনে বাষ্প পাতন (Steam Distillation) ব্যবহৃত হয়?', 'mcq', '["পানিতে দ্রবণীয় ও অনুদ্বায়ী","পানিতে অদ্রবণীয় কিন্তু বাষ্প-উদ্বায়ী","তাপে বিয়োজিত হয় না এমন কঠিন","লবণাক্ত পানি"]'::jsonb, 'পানিতে অদ্রবণীয় কিন্তু বাষ্প-উদ্বায়ী', 1.00, 'অ্যানিলিন, অর্থো-নাইট্রোফেনল বা উদ্ভিজ্জ সুগন্ধি তেল (যা পানিতে অদ্রবণীয় কিন্তু স্টিম-উদ্বায়ী) বাষ্প পাতনে বিশোধন করা হয়।'),
    ('অর্থো-নাইট্রোফেনল ও প্যারা-নাইট্রোফেনলের মিশ্রণকে কোন পদ্ধতিতে পৃথক করা হয়?', 'mcq', '["আংশিক পাতন","বাষ্প পাতন (Steam distillation)","উর্ধ্বপাতন","দ্রাবক নিষ্কাশন"]'::jsonb, 'বাষ্প পাতন (Steam distillation)', 1.00, 'অন্তঃআণবিক $\text{H}$-বন্ধনের কারণে অর্থো-নাইট্রোফেনল স্টিম-উদ্বায়ী, তাই বাষ্প পাতনে এটি আগে পাতিত হয়ে পৃথক হয়।'),
    ('নিম্নচাপ পাতন (Vacuum Distillation) কোন ক্ষেত্রে ব্যবহৃত হয়?', 'mcq', '["উচ্চ স্ফুটনাঙ্কবিশিষ্ট তরলের স্ফুটনাঙ্কের নিচেই তা বিয়োজিত হয়ে গেলে","কম স্ফুটনাঙ্কের গ্যাসে","কঠিন লবণে","লঘু অ্যাসিডে"]'::jsonb, 'উচ্চ স্ফুটনাঙ্কবিশিষ্ট তরলের স্ফুটনাঙ্কের নিচেই তা বিয়োজিত হয়ে গেলে', 1.00, 'গ্লিসারিন বা চিনির সিরার মতো পদার্থ স্ফুটনাঙ্কের আগেই বিয়োজিত হয়; তাই চাপ কমিয়ে কম তাপমাত্রায় পাতন করা হয়।'),
    ('চাপ কমালে তরলের স্ফুটনাঙ্ক কী হয়?', 'mcq', '["বাড়ে","কমে","একই থাকে","দ্বিগুণ হয়"]'::jsonb, 'কমে', 1.00, 'বাহ্যিক চাপ কমালে তরলের বাষ্পচাপ দ্রুত বায়ুচাপের সমান হয়, ফলে কম তাপমাত্রাতেই তরল ফুটে (স্ফুটনাঙ্ক কমে)।'),
    ('গ্লিসারিন ($290^\circ\text{C}$ স্ফুটনাঙ্কে বিয়োজিত হয়) বিশোধনের উপযুক্ত পদ্ধতি কোনটি?', 'mcq', '["সাধারণ পাতন","বাষ্প পাতন","নিম্নচাপ পাতন","কেলাসন"]'::jsonb, 'নিম্নচাপ পাতন', 1.00, 'চাপ কমিয়ে $12\text{ mmHg}$ করলে গ্লিসারিন $180^\circ\text{C}$-এ বিয়োজিত না হয়েই পাতিত হয়।'),
    ('দ্রাবক নিষ্কাশন (Solvent Extraction) কোন সূত্র মেনে চলে?', 'mcq', '["হেনরির সূত্র","নার্নস্টের বণ্টন সূত্র (Nernst Distribution Law)","রাল্টের সূত্র","বয়েলের সূত্র"]'::jsonb, 'নার্নস্টের বণ্টন সূত্র (Nernst Distribution Law)', 1.00, 'দুটি অমিশ্রণীয় দ্রাবকে কোনো দ্রবের বণ্টন ধ্রুব অনুপাতে ঘটে, যা নার্নস্টের বণ্টন সূত্র নামে পরিচিত।'),
    ('দ্রাবক নিষ্কাশনের ক্ষেত্রে কোন পদ্ধতিটি বেশি কার্যকর?', 'mcq', '["একবারে সম্পূর্ণ দ্রাবক দিয়ে নিষ্কাশন","অল্প অল্প দ্রাবক ব্যবহার করে একাধিকবার নিষ্কাশন","তাপ দিয়ে বাষ্পীভবন","চাপ প্রয়োগ"]'::jsonb, 'অল্প অল্প দ্রাবক ব্যবহার করে একাধিকবার নিষ্কাশন', 1.00, 'একই পরিমাণ দ্রাবক দিয়ে একবার নিষ্কাশনের চেয়ে ভাগ ভাগ করে একাধিকবার নিষ্কাশন করলে নিষ্কাশনের পরিমাণ অনেক বেশি হয়।'),
    ('দ্রাবক নিষ্কাশন যন্ত্র হিসেবে ল্যাবরেটরিতে কী ব্যবহৃত হয়?', 'mcq', '["লিবিগ শীতক","বিয়োজী ফানেল (Separating funnel)","বুরেট","পিপেট"]'::jsonb, 'বিয়োজী ফানেল (Separating funnel)', 1.00, 'দুটি অমিশ্রণীয় তরল স্তর আলাদা করার জন্য বিয়োজী ফানেল ব্যবহার করা হয়।'),
    ('ক্রোমাটোগ্রাফি শব্দের অর্থ কী?', 'mcq', '["তাপ লিখন","বর্ণ লিখন (Color writing)","দ্রাবক পৃথকীকরণ","শোষণ"]'::jsonb, 'বর্ণ লিখন (Color writing)', 1.00, 'গ্রিক শব্দ Chroma (বর্ণ) এবং Graphein (লিখা) থেকে Chromatography শব্দটি এসেছে।'),
    ('ক্রোমাটোগ্রাফির আবিষ্কারক কে?', 'mcq', '["রাদারফোর্ড","মিখাইল সোয়েট (Mikhail Tsvet)","নার্নস্ট","ফ্যারাডে"]'::jsonb, 'মিখাইল সোয়েট (Mikhail Tsvet)', 1.00, '১৯০৩ সালে রুশ উদ্ভিদবিজ্ঞানী মিখাইল সোয়েট উদ্ভিদের রঞ্জক পদার্থ পৃথক করে ক্রোমাটোগ্রাফি আবিষ্কার করেন।'),
    ('ক্রোমাটোগ্রাফিতে কয়টি দশা (Phase) থাকে?', 'mcq', '["$1$ টি","$2$ টি (স্থির দশা ও চলমান দশা)","$3$ টি","$4$ টি"]'::jsonb, '$2$ টি (স্থির দশা ও চলমান দশা)', 1.00, 'সকল ক্রোমাটোগ্রাফিতে একটি স্থির দশা (Stationary phase) ও একটি চলমান দশা (Mobile phase) থাকে।'),
    ('পেপার ক্রোমাটোগ্রাফিতে স্থির দশা (Stationary phase) হিসেবে কী কাজ করে?', 'mcq', '["সেলুলোজ কাগজ নিজেই","ফিল্টার পেপারের তন্তুতে শোষিত পানি","জৈব দ্রাবক","সিলিকা জেল"]'::jsonb, 'ফিল্টার পেপারের তন্তুতে শোষিত পানি', 1.00, 'পেপার ক্রোমাটোগ্রাফি মূলত বণ্টন ক্রোমাটোগ্রাফি; এতে ফিল্টার পেপারের ওপর লেগে থাকা পানি স্থির দশা হিসেবে কাজ করে।'),
    ('কলাম ক্রোমাটোগ্রাফিতে স্থির দশা হিসেবে সাধারণত কী ব্যবহৃত হয়?', 'mcq', '["পানি","সিলিকা জেল বা অ্যালুমিনা ($\\text{Al}_2\\text{O}_3$)","হেক্সেন","নাইট্রোজেন গ্যাস"]'::jsonb, 'সিলিকা জেল বা অ্যালুমিনা ($\text{Al}_2\text{O}_3$)', 1.00, 'অধিশোষণ ক্রোমাটোগ্রাফি (যেমন কলাম ও TLC) তে স্থির দশা হিসেবে সিলিকা জেল বা অ্যালুমিনা ব্যবহৃত হয়।'),
    ('ক্রোমাটোগ্রাফিতে $R_f$ (Retardation factor)-এর সূত্র কোনটি?', 'mcq', '["$\\frac{\\text{দ্রাবক কর্তৃক অতিক্রান্ত দূরত্ব}}{\\text{উপাদান কর্তৃক অতিক্রান্ত দূরত্ব}}$","$\\frac{\\text{উপাদান কর্তৃক অতিক্রান্ত দূরত্ব}}{\\text{দ্রাবক কর্তৃক অতিক্রান্ত দূরত্ব}}$","উভয় দূরত্বের গুণফল","উভয় দূরত্বের পার্থক্য"]'::jsonb, '$\frac{\text{উপাদান কর্তৃক অতিক্রান্ত দূরত্ব}}{\text{দ্রাবক কর্তৃক অতিক্রান্ত দূরত্ব}}$', 1.00, '$R_f = \frac{\text{মূলবিন্দু থেকে উপাদানের দূরত্ব}}{\text{মূলবিন্দু থেকে দ্রাবক প্রান্তের দূরত্ব}}$।'),
    ('$R_f$-এর মান সর্বদা কত থেকে কত-এর মধ্যে থাকে?', 'mcq', '["$0$ থেকে $1$","$1$ থেকে $10$","$-1$ থেকে $+1$","$0$ থেকে $\\infty$"]'::jsonb, '$0$ থেকে $1$', 1.00, 'উপাদান কখনোই দ্রাবকের চেয়ে বেশি দূরত্ব অতিক্রম করতে পারে না, তাই $0 \le R_f \le 1$।'),
    ('একটি ক্রোমাটোগ্রামে দ্রাবক $10\text{ cm}$ এবং একটি উপাদান $6\text{ cm}$ দূরত্ব অতিক্রম করলে $R_f$ মান কত?', 'mcq', '["$1.67$","$0.60$","$0.40$","$6.0$"]'::jsonb, '$0.60$', 1.00, '$R_f = \frac{6}{10} = 0.60$।'),
    ('কোন উপাদানের $R_f$ মান বেশি হলে কী বোঝা যায়?', 'mcq', '["উপাদানটি স্থির দশার প্রতি বেশি আকৃষ্ট","উপাদানটি চলমান দশায় (দ্রাবকে) বেশি দ্রবণীয় ও কম অধিশোষিত","উপাদানটির ভর বেশি","দ্রাবকটি অবিশুদ্ধ"]'::jsonb, 'উপাদানটি চলমান দশায় (দ্রাবকে) বেশি দ্রবণীয় ও কম অধিশোষিত', 1.00, '$R_f$ মান বেশি মানে উপাদানটি চলমান দশার সাথে দ্রুত এগিয়ে গেছে এবং স্থির দশায় কম আটকেছে।'),
    ('গ্যাস ক্রোমাটোগ্রাফিতে (GC) চলমান দশা হিসেবে কোন গ্যাস ব্যবহৃত হয়?', 'mcq', '["অক্সিজেন","হিলিয়াম বা নাইট্রোজেন (নিষ্ক্রিয় গ্যাস)","ক্লোরিন","অ্যামোনিয়া"]'::jsonb, 'হিলিয়াম বা নাইট্রোজেন (নিষ্ক্রিয় গ্যাস)', 1.00, 'গ্যাস ক্রোমাটোগ্রাফিতে বাহক গ্যাস হিসেবে নিষ্ক্রিয় $\text{He}, \text{N}_2$ বা $\text{Ar}$ ব্যবহার করা হয়।'),
    ('কোনটি বণ্টন (Partition) ক্রোমাটোগ্রাফির উদাহরণ?', 'mcq', '["পেপার ক্রোমাটোগ্রাফি","TLC","কলাম ক্রোমাটোগ্রাফি","গ্যাস-কঠিন ক্রোমাটোগ্রাফি"]'::jsonb, 'পেপার ক্রোমাটোগ্রাফি', 1.00, 'পেপার ক্রোমাটোগ্রাফি ও গ্যাস-তরল ক্রোমাটোগ্রাফি বণ্টন নীতির ওপর ভিত্তি করে কাজ করে।'),
    ('HPLC-এর পূর্ণরূপ কী?', 'mcq', '["High Pressure Liquid Chromatography বা High Performance Liquid Chromatography","Heavy Phase Liquid Chromatography","High Purity Light Chromatography","Hydrogen Pressure Liquid Column"]'::jsonb, 'High Pressure Liquid Chromatography বা High Performance Liquid Chromatography', 1.00, 'HPLC-এর পূর্ণরূপ High Performance (বা Pressure) Liquid Chromatography।'),
    ('পাতনের পর প্রাপ্ত বিশুদ্ধ তরলকে কী বলে?', 'mcq', '["অবশেষ","পাতিত তরল (Distillate)","কেলাস","গাদ"]'::jsonb, 'পাতিত তরল (Distillate)', 1.00, 'বাষ্প ঘনীভূত হয়ে যে বিশুদ্ধ তরল সংগ্রহ পাত্রে জমা হয় তাকে পাতিত তরল বা ডিস্টিলেট বলে।'),
    ('কোন ধরনের তরল মিশ্রণের জন্য আংশিক পাতন কার্যকর নয়?', 'mcq', '["বেঞ্জিন ও টলুইন","মিথানল ও অ্যাসিটোন","অ্যাজিওট্রপিক (সমস্ফুটন) মিশ্রণ","পানি ও ইথানল ($50\\% : 50\\%$)"]'::jsonb, 'অ্যাজিওট্রপিক (সমস্ফুটন) মিশ্রণ', 1.00, 'সমস্ফুটন মিশ্রণ একটি স্থির তাপমাত্রায় ফুটে, তাই আংশিক পাতনে একে সম্পূর্ণ পৃথক করা যায় না।'),
    ('বেঞ্জিন ($80^\circ\text{C}$) ও টলুইন ($110^\circ\text{C}$)-এর মিশ্রণকে কোন পদ্ধতিতে পৃথক করা যায়?', 'mcq', '["সাধারণ পাতন","আংশিক পাতন","বাষ্প পাতন","কেলাসন"]'::jsonb, 'আংশিক পাতন', 1.00, 'বেঞ্জিন ও টলুইনের স্ফুটনাঙ্কের পার্থক্য $30^\circ\text{C}$ ($< 40^\circ\text{C}$), তাই আংশিক পাতন উপযুক্ত।'),
    ('পানি ও অ্যাসিটোন ($56^\circ\text{C}$)-এর মিশ্রণ পৃথক করা হয় কোন পদ্ধতিতে?', 'mcq', '["উর্ধ্বপাতন","সাধারণ পাতন","বাষ্প পাতন","দ্রাবক নিষ্কাশন"]'::jsonb, 'সাধারণ পাতন', 1.00, 'পানি ($100^\circ\text{C}$) ও অ্যাসিটোন ($56^\circ\text{C}$)-এর স্ফুটনাঙ্কের পার্থক্য $44^\circ\text{C}$ ($> 40^\circ\text{C}$), তাই সাধারণ পাতন চলে।'),
    ('অবিশুদ্ধ চিনি থেকে বিশুদ্ধ চিনির কেলাস তৈরি ও বর্ণহীন করার জন্য কোনটি যোগ করা হয়?', 'mcq', '["ব্লিচিং পাউডার","অ্যাক্টিভেটেড চারকোল (প্রাণিজ কয়লা)","সালফিউরিক অ্যাসিড","অ্যামোনিয়া"]'::jsonb, 'অ্যাক্টিভেটেড চারকোল (প্রাণিজ কয়লা)', 1.00, 'অ্যাক্টিভেটেড চারকোল দ্রবণের রঙিন অশুদ্ধিগুলো শোষণ করে নেয়, ফলে স্বচ্ছ বিশুদ্ধ কেলাস পাওয়া যায়।'),
    ('লিবিগ শীতকের কাজ কী?', 'mcq', '["তাপমাত্রা বৃদ্ধি করা","বাষ্পকে ঠান্ডা করে তরলে ঘনীভূত করা","চাপ কমানো","পরিস্রাবণ করা"]'::jsonb, 'বাষ্পকে ঠান্ডা করে তরলে ঘনীভূত করা', 1.00, 'পাতনে উৎপন্ন বাষ্পকে লিবিগ শীতকের মধ্য দিয়ে চালনা করে ঘনীভূত করা হয়।'),
    ('আংশিক পাতনে পাতন ফ্লাস্কের ওপরে কী যুক্ত করা হয়?', 'mcq', '["থার্মোমিটার ছাড়া কিছু নয়","অংশ-কলাম (Fractionating column)","বিয়োজী ফানেল","বুরেট"]'::jsonb, 'অংশ-কলাম (Fractionating column)', 1.00, 'আংশিক পাতনে কম স্ফুটনাঙ্কের উপাদান আলাদা করতে অংশ-কলাম ব্যবহার করা হয়।'),
    ('কোনটি একটি বিশুদ্ধ যৌগের গলনাঙ্কের বৈশিষ্ট্য?', 'mcq', '["একটি বিস্তৃত পরিসরে গলে","একটি সুনির্দিষ্ট ও তীক্ষ্ণ তাপমাত্রায় গলে","গলে না","অপদ্রব্য থাকলে গলনাঙ্ক বাড়ে"]'::jsonb, 'একটি সুনির্দিষ্ট ও তীক্ষ্ণ তাপমাত্রায় গলে', 1.00, 'বিশুদ্ধ কঠিন পদার্থ নির্দিষ্ট ও তীক্ষ্ণ (Sharp) তাপমাত্রায় গলে; অপদ্রব্য থাকলে গলনাঙ্ক কমে ও পরিসর বিস্তৃত হয়।'),
    ('অপদ্রব্য মেশালে বিশুদ্ধ কঠিন পদার্থের গলনাঙ্কের কী পরিবর্তন হয়?', 'mcq', '["গলনাঙ্ক বৃদ্ধি পায়","গলনাঙ্ক হ্রাস পায়","অপরিবর্তিত থাকে","শূন্য হয়"]'::jsonb, 'গলনাঙ্ক হ্রাস পায়', 1.00, 'অপদ্রব্যের উপস্থিতিতে কঠিন পদার্থের গলনাঙ্ক হ্রাস পায়।'),
    ('বণ্টন গুণাঙ্ক $K_D$-এর মান কিসের ওপর নির্ভর করে?', 'mcq', '["দ্রাবকের আয়তন","দ্রব ও দ্রাবকদ্বয়ের প্রকৃতি এবং তাপমাত্রা","পাত্রের আকার","চাপ"]'::jsonb, 'দ্রব ও দ্রাবকদ্বয়ের প্রকৃতি এবং তাপমাত্রা', 1.00, 'তাপমাত্রা স্থির থাকলে দুটি নির্দিষ্ট অমিশ্রণীয় দ্রাবকে কোনো নির্দিষ্ট দ্রবের $K_D$ মান ধ্রুব থাকে।'),
    ('পানি ও ইথারের মিশ্রণকে কোন যন্ত্রের সাহায্যে আলাদা করা যায়?', 'mcq', '["পাতন ফ্লাস্ক","বিয়োজী ফানেল","ডেসিকেটর","অংশ-কলাম"]'::jsonb, 'বিয়োজী ফানেল', 1.00, 'পানি ও ইথার পরস্পর অমিশ্রণীয় এবং ঘনত্ব ভিন্ন হওয়ায় বিয়োজী ফানেলে দুটি আলাদা স্তর তৈরি করে।'),
    ('কেলাসনে দ্রাবক নির্বাচনের সময় কোন শর্তটি গুরুত্বপূর্ণ?', 'mcq', '["কক্ষ তাপমাত্রায় দ্রব প্রচুর দ্রবীভূত হবে","উষ্ণ অবস্থায় দ্রব বেশি দ্রবীভূত হবে কিন্তু ঠান্ডা করলে কেলাসিত হবে","দ্রাবকের স্ফুটনাঙ্ক অত্যন্ত বেশি হবে","দ্রবের সাথে বিক্রিয়া করবে"]'::jsonb, 'উষ্ণ অবস্থায় দ্রব বেশি দ্রবীভূত হবে কিন্তু ঠান্ডা করলে কেলাসিত হবে', 1.00, 'তাপমাত্রার সাথে দ্রাব্যতার পার্থক্য বেশি হলেই ভালো কেলাস পাওয়া যায়।'),
    ('TLC (Thin Layer Chromatography)-তে প্লেটের ওপর কিসের প্রলেপ দেওয়া হয়?', 'mcq', '["কাগজ","সিলিকা জেল বা অ্যালুমিনার পাতলা স্তর","মোম","প্লাস্টিক"]'::jsonb, 'সিলিকা জেল বা অ্যালুমিনার পাতলা স্তর', 1.00, 'কাঁচ বা অ্যালুমিনিয়াম প্লেটের ওপর সিলিকা জেলের পাতলা স্তর দিয়ে TLC প্লেট তৈরি করা হয়।'),
    ('আয়োডিনের জলীয় দ্রবণ থেকে $\text{CCl}_4$ দ্বারা আয়োডিন নিষ্কাশন করলে $\text{CCl}_4$ স্তরের বর্ণ কেমন হয়?', 'mcq', '["হলুদ","বেগুনি (Violet)","নীল","সবুজ"]'::jsonb, 'বেগুনি (Violet)', 1.00, 'আয়োডিন অ-পোলার $\text{CCl}_4$ দ্রাবকে অধিক দ্রবণীয় এবং বেগুনি বর্ণ ধারণ করে।'),
    ('সমুদ্রের পানি থেকে খাওয়ার উপযোগী বিশুদ্ধ পানি পেতে কোন পদ্ধতি ব্যবহৃত হয়?', 'mcq', '["উর্ধ্বপাতন","পাতন (বা রিভার্স অসমোসিস)","আংশিক কেলাসন","ক্রোমাটোগ্রাফি"]'::jsonb, 'পাতন (বা রিভার্স অসমোসিস)', 1.00, 'লবণ অনুদ্বায়ী কঠিন ও পানি উদ্বায়ী তরল হওয়ায় সাধারণ পাতনে বিশুদ্ধ পানি আলাদা করা যায়।'),
    ('বাষ্প পাতনের সময় মিশ্রণটি কত তাপমাত্রায় ফুটে?', 'mcq', '["পানির স্ফুটনাঙ্কের ($100^\\circ\\text{C}$) চেয়ে বেশি","পানির স্ফুটনাঙ্কের ($100^\\circ\\text{C}$) চেয়ে সামান্য কম তাপমাত্রায়","জৈব তরলের স্ফুটনাঙ্কে","$200^\\circ\\text{C}$ তাপমাত্রায়"]'::jsonb, 'পানির স্ফুটনাঙ্কের ($100^\circ\text{C}$) চেয়ে সামান্য কম তাপমাত্রায়', 1.00, 'মোট বাষ্পচাপ $P = P_{\text{water}} + P_{\text{organic}} = 1\text{ atm}$ হওয়ায় উভয়ের স্ফুটনাঙ্কের চেয়ে কম তাপমাত্রায় ফুটে।'),
    ('ক্রোমাটোগ্রাফিতে যে উপাদানটি সবার শেষে বের হয় বা সর্বনিম্ন দূরত্ব অতিক্রম করে তার—', 'mcq', '["অধিশোষণ ক্ষমতা সবচেয়ে কম","অধিশোষণ ক্ষমতা সবচেয়ে বেশি","$R_f$ মান সবচেয়ে বেশি","আণবিক ভর সবচেয়ে কম"]'::jsonb, 'অধিশোষণ ক্ষমতা সবচেয়ে বেশি', 1.00, 'স্থির দশায় যে উপাদানের অধিশোষণ ক্ষমতা সবচেয়ে বেশি, সেটি ধীরে চলে এবং $R_f$ মান কম হয়।'),
    ('ডেসিকেটর (Desiccator) কী কাজে ব্যবহৃত হয়?', 'mcq', '["দ্রবণ তৈরি করতে","আর্দ্রতা শোষণ করে পদার্থকে শুষ্ক রাখতে","উত্তপ্ত করতে","পরিমাপ করতে"]'::jsonb, 'আর্দ্রতা শোষণ করে পদার্থকে শুষ্ক রাখতে', 1.00, 'নমুনাকে বায়ুমণ্ডলীয় জলীয়বাষ্প থেকে মুক্ত ও শুষ্ক রাখতে ডেসিকেটর (ভেতরে অনার্দ্র $\text{CaCl}_2$ বা সিলিকা জেল) ব্যবহৃত হয়।'),
    ('একটি মিশ্রণীয় তরল যুগল যার স্ফুটনাঙ্ক যথাক্রমে $78^\circ\text{C}$ এবং $82^\circ\text{C}$, এদের পৃথক করতে কোনটি লাগবে?', 'mcq', '["সাধারণ পাতন","আংশিক পাতন","বাষ্প পাতন","বিয়োজী ফানেল"]'::jsonb, 'আংশিক পাতন', 1.00, 'স্ফুটনাঙ্কের পার্থক্য মাত্র $4^\circ\text{C}$, তাই এদের পৃথকীকরণে অবশ্যই অংশ-কলামসহ আংশিক পাতন প্রয়োজন।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: গুণগত রসায়ন সেট ০৬ - পূর্ণাঙ্গ অধ্যায় (মডেল টেস্ট ০১)
-- Subject: রসায়ন ১ম পত্র | Chapter: গুণগত রসায়ন | Questions: 50
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'গুণগত রসায়ন সেট ০৬ - পূর্ণাঙ্গ অধ্যায় (মডেল টেস্ট ০১)', 'রসায়ন ১ম পত্র', 'গুণগত রসায়ন', 50.00,
        'পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('একটি মৌলের পারমাণবিক সংখ্যা $24$ এবং ভরসংখ্যা $52$। মৌলটির নিউক্লিয়াসে নিউট্রন সংখ্যা কত?', 'mcq', '["$24$","$28$","$52$","$76$"]'::jsonb, '$28$', 1.00, 'নিউট্রন সংখ্যা $= 52 - 24 = 28$।'),
    ('আইসোবারগুলোর ক্ষেত্রে কোনটি সমান?', 'mcq', '["প্রোটন সংখ্যা","নিউট্রন সংখ্যা","ভরসংখ্যা","ইলেকট্রন সংখ্যা"]'::jsonb, 'ভরসংখ্যা', 1.00, 'যেসব পরমাণুর ভরসংখ্যা সমান কিন্তু পারমাণবিক সংখ্যা ভিন্ন, তাদের আইসোবার বলে।'),
    ('রাদারফোর্ডের পরমাণু মডেল অনুযায়ী পরমাণুর কেন্দ্রস্থলের নাম কী?', 'mcq', '["অরবিট","নিউক্লিয়াস","অরবিটাল","কক্ষপথ"]'::jsonb, 'নিউক্লিয়াস', 1.00, 'পরমাণুর কেন্দ্রে ধনাত্মক চার্জ ও প্রায় সমগ্র ভর কেন্দ্রীভূত থাকে, একে নিউক্লিয়াস বলে।'),
    ('হাইড্রোজেনের ২য় বোর কক্ষপথের ব্যাসার্ধ কত?', 'mcq', '["$0.529\\text{ \\AA}$","$1.058\\text{ \\AA}$","$2.116\\text{ \\AA}$","$4.761\\text{ \\AA}$"]'::jsonb, '$2.116\text{ \AA}$', 1.00, '$r_2 = 0.529 \times 2^2 = 2.116\text{ \AA}$।'),
    ('বোর মডেল অনুসারে ইলেকট্রনের কৌণিক ভরবেগের সমীকরণ কোনটি?', 'mcq', '["$mvr = \\frac{nh}{2\\pi}$","$mvr = nh$","$mvr = \\frac{h}{2\\pi n}$","$mvr = 2\\pi nh$"]'::jsonb, '$mvr = \frac{nh}{2\pi}$', 1.00, 'স্থায়ী কক্ষপথে ইলেকট্রনের কৌণিক ভরবেগ $\frac{h}{2\pi}$-এর পূর্ণসংখ্যার গুণিতক।'),
    ('হাইড্রোজেন বর্ণালির বামার সিরিজের জন্য $n_1$-এর মান কত?', 'mcq', '["$1$","$2$","$3$","$4$"]'::jsonb, '$2$', 1.00, 'উচ্চতর কক্ষপথ থেকে $n_1=2$ কক্ষপথে ইলেকট্রন ফিরে এলে দৃশ্যমান বামার সিরিজ পাওয়া যায়।'),
    ('কোন সিরিজের বর্ণালি অবলোহিত (IR) অঞ্চলে পাওয়া যায়?', 'mcq', '["লাইম্যান","বামার","প্যাশ্চেন","সবগুলো"]'::jsonb, 'প্যাশ্চেন', 1.00, 'প্যাশ্চেন ($n_1=3$), ব্র্যাকেট ($n_1=4$) ও ফান্ড ($n_1=5$) সিরিজ অবলোহিত অঞ্চলে পড়ে।'),
    ('হাইড্রোজেনের $n=5$ থেকে $n=2$ স্তরে ইলেকট্রন নামলে মোট কয়টি বর্ণালি রেখা সৃষ্টি হতে পারে?', 'mcq', '["$4$ টি","$6$ টি","$10$ টি","$3$ টি"]'::jsonb, '$6$ টি', 1.00, 'মোট রেখা $= \frac{(5-2)(5-2+1)}{2} = \frac{3\times 4}{2} = 6$টি।'),
    ('$4d$ অরবিটালের জন্য $n$ ও $l$-এর মান যথাক্রমে কত?', 'mcq', '["$4, 1$","$4, 2$","$4, 3$","$3, 2$"]'::jsonb, '$4, 2$', 1.00, '$4d$-এর ক্ষেত্রে প্রধান কোয়ান্টাম সংখ্যা $n=4$ এবং $d$-এর জন্য $l=2$।'),
    ('$n = 2$ শক্তিস্তরে সর্বোচ্চ কতটি ইলেকট্রন থাকতে পারে?', 'mcq', '["$2$ টি","$8$ টি","$18$ টি","$32$ টি"]'::jsonb, '$8$ টি', 1.00, 'সর্বোচ্চ ইলেকট্রন $= 2n^2 = 2 \times 2^2 = 8$টি।'),
    ('কোন নীতি অনুযায়ী $4s$ অরবিটাল $3d$ অরবিটালের আগে ইলেকট্রন দ্বারা পূর্ণ হয়?', 'mcq', '["পাউলির বর্জন নীতি","হুন্ডের নীতি","আউফবাউ নীতি","বোর নীতি"]'::jsonb, 'আউফবাউ নীতি', 1.00, 'আউফবাউ নীতি অনুসারে কম $(n+l)$ মানের অরবিটালে ইলেকট্রন আগে প্রবেশ করে।'),
    ('নিচের কোন সেটটি একটি উপস্তরের সর্বোচ্চ ইলেকট্রন ধারণক্ষমতা $2(2l+1)$ সূত্র থেকে $l=3$-এর জন্য সঠিক?', 'mcq', '["$6$ টি","$10$ টি","$14$ টি","$18$ টি"]'::jsonb, '$14$ টি', 1.00, '$l=3$ ($f$-উপস্তর) এর জন্য $2(2\times 3 + 1) = 14$টি ইলেকট্রন।'),
    ('কপার ($\text{Cu}, Z=29$)-এর সঠিক ইলেকট্রন বিন্যাস কোনটি?', 'mcq', '["$[\\text{Ar}]3d^9 4s^2$","$[\\text{Ar}]3d^{10} 4s^1$","$[\\text{Ar}]3d^8 4s^2$","$[\\text{Ar}]3d^{10} 4s^2$"]'::jsonb, '$[\text{Ar}]3d^{10} 4s^1$', 1.00, 'পূর্ণ $3d^{10}$ স্তরের স্থায়িত্ব বেশি হওয়ায় $\text{Cu}$-এর বিন্যাস $[\text{Ar}]3d^{10} 4s^1$।'),
    ('$\text{Cr}^{3+}$ ($Z=24$) আয়নে কয়টি অযুগ্ম ইলেকট্রন থাকে?', 'mcq', '["$2$ টি","$3$ টি","$4$ টি","$5$ টি"]'::jsonb, '$3$ টি', 1.00, '$\text{Cr}$-এর বিন্যাস $[\text{Ar}]3d^5 4s^1$; ৩টি ইলেকট্রন ত্যাগ করলে $[\text{Ar}]3d^3$ থাকে, অর্থাৎ ৩টি অযুগ্ম ইলেকট্রন।'),
    ('$3d$ অরবিটালের মোট নোড সংখ্যা কত?', 'mcq', '["$1$","$2$","$3$","$0$"]'::jsonb, '$2$', 1.00, 'মোট নোড $= n - 1 = 3 - 1 = 2$টি (রেডিয়াল $0$, কৌণিক $2$)।'),
    ('জাল টাকা শনাক্তকরণে কোন রশ্মি ব্যবহৃত হয়?', 'mcq', '["অবলোহিত রশ্মি","অতিবেগুনি (UV) রশ্মি","গামা রশ্মি","বেতার তরঙ্গ"]'::jsonb, 'অতিবেগুনি (UV) রশ্মি', 1.00, 'জাল নোটের নিরাপত্তা সুতা ও কালি শনাক্তকরণে UV রশ্মি ব্যবহৃত হয়।'),
    ('MRI যন্ত্রে কোন তড়িৎচুম্বকীয় তরঙ্গ ব্যবহৃত হয়?', 'mcq', '["UV রশ্মি","IR রশ্মি","রেডিও ওয়েভ","এক্স-রে"]'::jsonb, 'রেডিও ওয়েভ', 1.00, 'MRI-তে শক্তিশালী চুম্বক ক্ষেত্র ও রেডিও তরঙ্গ ব্যবহৃত হয়।'),
    ('শিখা পরীক্ষায় $\text{Ca}^{2+}$ আয়ন কী বর্ণ দেখায়?', 'mcq', '["সোনালী হলুদ","ইটের মতো লাল","আপেল সবুজ","বেগুনি"]'::jsonb, 'ইটের মতো লাল', 1.00, 'ক্যালসিয়াম আয়ন শিখায় ইটের মতো লাল বর্ণ প্রদর্শন করে।'),
    ('শিখা পরীক্ষায় বেরিয়াম ($\text{Ba}^{2+}$) লবণ কী বর্ণ দেয়?', 'mcq', '["আপেল সবুজ","নীলাভ সবুজ","সোনালী হলুদ","বেগুনি"]'::jsonb, 'আপেল সবুজ', 1.00, 'বেরিয়াম আয়ন শিখায় হলুদাভ সবুজ বা আপেল সবুজ বর্ণ দেয়।'),
    ('$\text{NH}_4^+$ আয়ন শনাক্তকরণে কোন বিকারক ব্যবহৃত হয়?', 'mcq', '["$\\text{K}_4[\\text{Fe(CN)}_6]$","নেসলার দ্রবণ","$\\text{NH}_4\\text{SCN}$","অ্যামোনিয়াম অক্সালেট"]'::jsonb, 'নেসলার দ্রবণ', 1.00, 'নেসলার দ্রবণ $\text{NH}_4^+$ আয়নের সাথে বাদামি অধঃক্ষেপ দেয়।'),
    ('$\text{Cu}^{2+}$ আয়নের দ্রবণে $\text{K}_4[\text{Fe(CN)}_6]$ যোগ করলে কী রঙের অধঃক্ষেপ পড়ে?', 'mcq', '["গাঢ় নীল","লালচে বাদামি","সাদা","হলুদ"]'::jsonb, 'লালচে বাদামি', 1.00, '$\text{Cu}_2[\text{Fe(CN)}_6]$-এর লালচে বাদামি অধঃক্ষেপ সৃষ্টি হয়।'),
    ('$\text{Fe}^{3+}$ আয়নের দ্রবণে $\text{K}_4[\text{Fe(CN)}_6]$ যোগ করলে কী রঙের অধঃক্ষেপ পড়ে?', 'mcq', '["লালচে বাদামি","গাঢ় নীল (প্রুশিয়ান ব্লু)","সাদা","সবুজ"]'::jsonb, 'গাঢ় নীল (প্রুশিয়ান ব্লু)', 1.00, '$\text{Fe}^{3+}$ ও ফেরোসায়ানাইড আয়নের বিক্রিয়ায় প্রুশিয়ান ব্লু অধঃক্ষেপ পড়ে।'),
    ('$\text{SO}_4^{2-}$ আয়ন শনাক্তকরণে $\text{BaCl}_2$ যোগ করলে কিসের সাদা অধঃক্ষেপ পড়ে?', 'mcq', '["$\\text{BaCO}_3$","$\\text{BaSO}_4$","$\\text{BaCl}_2$","$\\text{Ba(OH)}_2$"]'::jsonb, '$\text{BaSO}_4$', 1.00, 'অদ্রবণীয় $\text{BaSO}_4$-এর সাদা অধঃক্ষেপ পড়ে।'),
    ('$\text{AgCl}$-এর দ্রাব্যতা $S$ হলে এর $K_{sp}$ কত?', 'mcq', '["$S$","$S^2$","$4S^3$","$27S^4$"]'::jsonb, '$S^2$', 1.00, '$\text{AgCl} \rightleftharpoons \text{Ag}^+ + \text{Cl}^- \implies K_{sp} = S^2$।'),
    ('$\text{Mg(OH)}_2$-এর দ্রাব্যতা $S$ হলে $K_{sp}$ কত?', 'mcq', '["$S^2$","$4S^3$","$27S^4$","$108S^5$"]'::jsonb, '$4S^3$', 1.00, '$\text{Mg(OH)}_2 \rightleftharpoons \text{Mg}^{2+} + 2\text{OH}^- \implies K_{sp} = 4S^3$।'),
    ('অধঃক্ষেপ পড়ার শর্ত কোনটি?', 'mcq', '["$K_{ip} < K_{sp}$","$K_{ip} = K_{sp}$","$K_{ip} > K_{sp}$","$K_{ip} = 0$"]'::jsonb, '$K_{ip} > K_{sp}$', 1.00, 'আয়নিক গুণফল $K_{ip}$ দ্রাব্যতা গুণফল $K_{sp}$-এর চেয়ে বড় হলেই অধঃক্ষেপ পড়ে।'),
    ('সমআয়ন প্রভাবে স্বল্পদ্রবণীয় লবণের দ্রাব্যতা কী হয়?', 'mcq', '["বাড়ে","কমে","অপরিবর্তিত থাকে","দ্বিগুণ হয়"]'::jsonb, 'কমে', 1.00, 'সমআয়ন যোগ করলে বিপরীতমুখী বিক্রিয়া ত্বরান্বিত হয়, ফলে দ্রাব্যতা কমে যায়।'),
    ('$\text{BaSO}_4$-এর $K_{sp} = 1.0 \times 10^{-10}$ হলে এর দ্রাব্যতা কত $\text{mol/L}$?', 'mcq', '["$1.0 \\times 10^{-5}$","$1.0 \\times 10^{-10}$","$2.0 \\times 10^{-5}$","$1.0 \\times 10^{-4}$"]'::jsonb, '$1.0 \times 10^{-5}$', 1.00, '$S = \sqrt{K_{sp}} = \sqrt{1.0 \times 10^{-10}} = 1.0 \times 10^{-5}\text{ mol/L}$।'),
    ('কেলাসন পদ্ধতিতে পদার্থ বিশোধনের মূলনীতি কী?', 'mcq', '["উদ্বায়িতার পার্থক্য","দ্রাব্যতার পার্থক্য","স্ফুটনাঙ্কের পার্থক্য","ঘনত্বের পার্থক্য"]'::jsonb, 'দ্রাব্যতার পার্থক্য', 1.00, 'তাপমাত্রার সাথে দ্রাব্যতার পরিবর্তনের পার্থক্য কাজে লাগিয়ে কেলাসন করা হয়।'),
    ('ন্যাপথলিন ও $\text{NaCl}$-এর মিশ্রণ থেকে ন্যাপথলিনকে কীভাবে আলাদা করা যায়?', 'mcq', '["পাতন","উর্ধ্বপাতন","বাষ্প পাতন","পরিস্রাবণ"]'::jsonb, 'উর্ধ্বপাতন', 1.00, 'ন্যাপথলিন উর্ধ্বপাতিত কঠিন পদার্থ, তাই তাপ দিলে বাষ্পীভূত হয়ে আলাদা হয়ে যায়।'),
    ('জৈব যৌগের কার্যকরী মূলক শনাক্তকরণে ব্যবহৃত হয়—', 'mcq', '["IR বর্ণালি","UV বর্ণালি","MRI","শিখা পরীক্ষা"]'::jsonb, 'IR বর্ণালি', 1.00, 'IR বর্ণালিমিতির মাধ্যমে কার্যকরী মূলকের বন্ধন কম্পন শনাক্ত করা হয়।'),
    ('ক্রুড অয়েল থেকে পেট্রোল, কেরোসিন ও ডিজেল পৃথকীকরণের পদ্ধতি কোনটি?', 'mcq', '["সাধারণ পাতন","আংশিক পাতন","বাষ্প পাতন","কেলাসন"]'::jsonb, 'আংশিক পাতন', 1.00, 'নিকটবর্তী স্ফুটনাঙ্কের তরল মিশ্রণ পৃথক করতে আংশিক পাতন ব্যবহৃত হয়।'),
    ('অর্থো-নাইট্রোফেনল ও প্যারা-নাইট্রোফেনল পৃথকীকরণের উপযুক্ত পদ্ধতি কোনটি?', 'mcq', '["সাধারণ পাতন","বাষ্প পাতন","উর্ধ্বপাতন","আংশিক কেলাসন"]'::jsonb, 'বাষ্প পাতন', 1.00, 'অর্থো-নাইট্রোফেনল স্টিম-উদ্বায়ী হওয়ায় বাষ্প পাতনে সহজেই পৃথক হয়।'),
    ('গ্লিসারিন বিশোধনে কোন পাতন পদ্ধতি ব্যবহৃত হয়?', 'mcq', '["বাষ্প পাতন","নিম্নচাপ পাতন","সাধারণ পাতন","আংশিক পাতন"]'::jsonb, 'নিম্নচাপ পাতন', 1.00, 'উচ্চ স্ফুটনাঙ্কে গ্লিসারিন বিয়োজিত হয় বলে নিম্নচাপ পাতন ব্যবহার করা হয়।'),
    ('দ্রাবক নিষ্কাশনে কোন সূত্র প্রযোজ্য?', 'mcq', '["রাল্টের সূত্র","নার্নস্টের বণ্টন সূত্র","চার্লসের সূত্র","ওহমের সূত্র"]'::jsonb, 'নার্নস্টের বণ্টন সূত্র', 1.00, 'নার্নস্টের বণ্টন সূত্র অনুযায়ী $K_D = \frac{C_1}{C_2}$ ধ্রুব থাকে।'),
    ('ক্রোমাটোগ্রাফিতে $R_f$ মানের সর্বোচ্চ সীমা কত?', 'mcq', '["$0$","$1$","$10$","$100$"]'::jsonb, '$1$', 1.00, '$R_f$-এর মান সর্বদা $0$ থেকে $1$-এর মধ্যে থাকে।'),
    ('পেপার ক্রোমাটোগ্রাফিতে চলমান দশা কী?', 'mcq', '["ফিল্টার পেপার","পানি","উপযুক্ত জৈব দ্রাবক বা দ্রাবক মিশ্রণ","সিলিকা জেল"]'::jsonb, 'উপযুক্ত জৈব দ্রাবক বা দ্রাবক মিশ্রণ', 1.00, 'পেপার ক্রোমাটোগ্রাফিতে কাগজের পানি স্থির দশা এবং জৈব দ্রাবক চলমান দশা হিসেবে কাজ করে।'),
    ('একটি $d$-অরবিটালে সর্বোচ্চ কতটি ইলেকট্রন থাকতে পারে?', 'mcq', '["$2$ টি","$6$ টি","$10$ টি","$14$ টি"]'::jsonb, '$2$ টি', 1.00, 'প্রশ্নে "একটি $d$-অরবিটাল" বলা হয়েছে; যেকোনো একক অরবিটালে সর্বোচ্চ ২টি ইলেকট্রন থাকে।'),
    ('নাইট্রোজেনের ৩টি $2p$ ইলেকট্রনের স্পিন কেমন থাকে?', 'mcq', '["বিপরীতমুখী","একমুখী (সমান্তরাল)","যুগ্ম","শূন্য"]'::jsonb, 'একমুখী (সমান্তরাল)', 1.00, 'হুন্ডের নীতি অনুযায়ী সমশক্তির ৩টি $2p$ অরবিটালে ইলেকট্রনগুলো একমুখী স্পিনে থাকে।'),
    ('ডিউটেরিয়ামের ভরসংখ্যা কত?', 'mcq', '["$1$","$2$","$3$","$4$"]'::jsonb, '$2$', 1.00, 'ডিউটেরিয়ামে ($^2_1\text{H}$) ১টি প্রোটন ও ১টি নিউট্রন থাকায় ভরসংখ্যা $2$।'),
    ('দৃশ্যমান আলোর কোন বর্ণের ফোটনের শক্তি সবচেয়ে বেশি?', 'mcq', '["লাল","হলুদ","সবুজ","বেগুনি"]'::jsonb, 'বেগুনি', 1.00, 'বেগুনি বর্ণের তরঙ্গদৈর্ঘ্য সর্বনিম্ন হওয়ায় $E = \frac{hc}{\lambda}$ অনুযায়ী এর শক্তি সর্বাধিক।'),
    ('বোর পরমাণু মডেল অনুযায়ী হাইড্রোজেনের ৩য় কক্ষপথের শক্তি কত?', 'mcq', '["$-13.6\\text{ eV}$","$-3.4\\text{ eV}$","$-1.51\\text{ eV}$","$-0.85\\text{ eV}$"]'::jsonb, '$-1.51\text{ eV}$', 1.00, '$E_3 = -\frac{13.6}{3^2} = -\frac{13.6}{9} \approx -1.51\text{ eV}$।'),
    ('$\text{Zn}^{2+}$ আয়ন শনাক্তকরণে কোনটি ব্যবহৃত হয়?', 'mcq', '["$\\text{K}_4[\\text{Fe(CN)}_6]$ (সাদা অধঃক্ষেপ)","নেসলার দ্রবণ","$\\text{BaCl}_2$","$\\text{AgNO}_3$"]'::jsonb, '$\text{K}_4[\text{Fe(CN)}_6]$ (সাদা অধঃক্ষেপ)', 1.00, '$\text{Zn}^{2+}$ পটাসিয়াম ফেরোসায়ানাইডের সাথে $\text{Zn}_2[\text{Fe(CN)}_6]$-এর সাদা অধঃক্ষেপ দেয়।'),
    ('চুনের পানিতে $\text{CO}_2$ চালনা করলে ঘোলা হয় কিসের জন্য?', 'mcq', '["$\\text{Ca(OH)}_2$","$\\text{CaCO}_3$","$\\text{Ca(HCO}_3)_2$","$\\text{CaCl}_2$"]'::jsonb, '$\text{CaCO}_3$', 1.00, 'অদ্রবণীয় $\text{CaCO}_3$ উৎপন্ন হওয়ার কারণে চুনের পানি ঘোলা হয়।'),
    ('তাপহারী দ্রবণ প্রক্রিয়ায় তাপমাত্রা বাড়ালে দ্রাব্যতা কী হয়?', 'mcq', '["কমে","বাড়ে","একই থাকে","শূন্য হয়"]'::jsonb, 'বাড়ে', 1.00, '$\Delta H > 0$ হলে তাপমাত্রা বাড়ালে দ্রাব্যতা বৃদ্ধি পায়।'),
    ('কোনটির দ্রাব্যতা গুণফল $K_{sp} = 27S^4$?', 'mcq', '["$\\text{CaF}_2$","$\\text{AgCl}$","$\\text{Al(OH)}_3$","$\\text{Ca}_3(\\text{PO}_4)_2$"]'::jsonb, '$\text{Al(OH)}_3$', 1.00, '$\text{AB}_3$ ধরনের লবণ যেমন $\text{Al(OH)}_3$ বা $\text{Fe(OH)}_3$-এর $K_{sp} = 27S^4$।'),
    ('$\text{Cl}^-$ আয়ন শনাক্তকরণে $\text{AgNO}_3$ যোগ করলে কিসের সাদা অধঃক্ষেপ পড়ে?', 'mcq', '["$\\text{AgNO}_3$","$\\text{AgCl}$","$\\text{Ag}_2\\text{O}$","$\\text{NaNO}_3$"]'::jsonb, '$\text{AgCl}$', 1.00, '$\text{Ag}^+ + \text{Cl}^- \to \text{AgCl}\downarrow$ (সাদা অধঃক্ষেপ)।'),
    ('হাইজেনবার্গের অনিশ্চয়তা নীতি অনুযায়ী কোন দুটি রাশি একই সাথে নির্ভুলভাবে মাপা যায় না?', 'mcq', '["ভর ও আয়তন","অবস্থান ও ভরবেগ","তাপমাত্রা ও চাপ","চার্জ ও ভর"]'::jsonb, 'অবস্থান ও ভরবেগ', 1.00, 'অতি ক্ষুদ্র কণার অবস্থান ($\Delta x$) ও ভরবেগ ($\Delta p$) একই সাথে নির্ভুলভাবে পরিমাপ করা অসম্ভব।'),
    ('একটি বস্তু কণার তরঙ্গদৈর্ঘ্য ও ভরবেগের সম্পর্ক কে দিয়েছেন?', 'mcq', '["বোর","ডি-ব্রগলি","রাদারফোর্ড","প্ল্যাঙ্ক"]'::jsonb, 'ডি-ব্রগলি', 1.00, 'ডি-ব্রগলির সমীকরণ: $\lambda = \frac{h}{p}$।'),
    ('সমস্ফুটন মিশ্রণের উদাহরণ কোনটি?', 'mcq', '["লবণ ও পানি","রেক্টিফায়েড স্পিরিট ($95.6\\%$ ইথানল $+ 4.4\\%$ পানি)","বেঞ্জিন ও টলুইন","চিনি ও পানি"]'::jsonb, 'রেক্টিফায়েড স্পিরিট ($95.6\%$ ইথানল $+ 4.4\%$ পানি)', 1.00, 'রেক্টিফায়েড স্পিরিট $78.15^\circ\text{C}$ স্থির তাপমাত্রায় ফুটে, তাই এটি সমস্ফুটন মিশ্রণ।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: গুণগত রসায়ন সেট ০৭ - পূর্ণাঙ্গ অধ্যায় (মডেল টেস্ট ০২)
-- Subject: রসায়ন ১ম পত্র | Chapter: গুণগত রসায়ন | Questions: 50
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'গুণগত রসায়ন সেট ০৭ - পূর্ণাঙ্গ অধ্যায় (মডেল টেস্ট ০২)', 'রসায়ন ১ম পত্র', 'গুণগত রসায়ন', 50.00,
        'পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('ট্রিটিয়াম ($^3_1\text{H}$)-এ প্রোটন ও নিউট্রন সংখ্যা যথাক্রমে কত?', 'mcq', '["$1, 1$","$1, 2$","$2, 1$","$1, 3$"]'::jsonb, '$1, 2$', 1.00, 'ট্রিটিয়ামে প্রোটন $1$টি এবং নিউট্রন $3 - 1 = 2$টি।'),
    ('নিচের কোনটি আইসোটোন যুগল?', 'mcq', '["$^{12}_6\\text{C}, ^{13}_6\\text{C}$","$^{14}_6\\text{C}, ^{14}_7\\text{N}$","$^{31}_{15}\\text{P}, ^{32}_{16}\\text{S}$","$^{40}_{18}\\text{Ar}, ^{40}_{20}\\text{Ca}$"]'::jsonb, '$^{31}_{15}\text{P}, ^{32}_{16}\text{S}$', 1.00, '$^{31}_{15}\text{P}$ ($31-15=16$) ও $^{32}_{16}\text{S}$ ($32-16=16$) উভয়ের নিউট্রন সংখ্যা সমান।'),
    ('আলফা কণা বিচ্ছুরণ পরীক্ষায় অধিকাংশ আলফা কণা সোজা ভেদ করে চলে যাওয়ায় কী প্রমাণিত হয়?', 'mcq', '["পরমাণু কঠিন নিরেট গোলক","পরমাণুর ভেতরের অধিকাংশ স্থানই ফাঁকা","ইলেকট্রন স্থির","নিউক্লিয়াস ঋণাত্মক"]'::jsonb, 'পরমাণুর ভেতরের অধিকাংশ স্থানই ফাঁকা', 1.00, 'অধিকাংশ আলফা কণা কোনো বাধা ছাড়াই সোজা চলে যাওয়ায় প্রমাণিত হয় পরমাণুর প্রায় সব জায়গাই ফাঁকা।'),
    ('হাইড্রোজেন পরমাণুর কোন ধাপান্তরে ফোটনের শক্তি সবচেয়ে বেশি হবে?', 'mcq', '["$n_2=2 \\to n_1=1$","$n_2=3 \\to n_1=2$","$n_2=4 \\to n_1=3$","$n_2=5 \\to n_1=4$"]'::jsonb, '$n_2=2 \to n_1=1$', 1.00, '$n=2$ থেকে $n=1$ ধাপান্তরে শক্তির পার্থক্য $\Delta E = 13.6(1 - \frac{1}{4}) = 10.2\text{ eV}$, যা সর্বাধিক।'),
    ('বামার সিরিজের ২য় রেখা ($H_\beta$) কোন ধাপান্তরে সৃষ্টি হয়?', 'mcq', '["$n_2=3 \\to n_1=2$","$n_2=4 \\to n_1=2$","$n_2=5 \\to n_1=2$","$n_2=6 \\to n_1=2$"]'::jsonb, '$n_2=4 \to n_1=2$', 1.00, 'বামার সিরিজের ১ম রেখা $n_2=3\to 2$ এবং ২য় রেখা $n_2=4\to 2$।'),
    ('হাইড্রোজেন বর্ণালির ফান্ড সিরিজ কোন অঞ্চলে পড়ে?', 'mcq', '["UV","দৃশ্যমান","IR (অবলোহিত)","মাইক্রোওয়েভ"]'::jsonb, 'IR (অবলোহিত)', 1.00, 'ফান্ড সিরিজে ($n_1=5$) শক্তি খুব কম হওয়ায় এটি অবলোহিত (IR) অঞ্চলে অবস্থিত।'),
    ('কোন কোয়ান্টাম সংখ্যাটি শ্রোডিঞ্জারের তরঙ্গ সমীকরণ থেকে সরাসরি পাওয়া যায় না?', 'mcq', '["$n$","$l$","$m$","$s$ (স্পিন কোয়ান্টাম সংখ্যা)"]'::jsonb, '$s$ (স্পিন কোয়ান্টাম সংখ্যা)', 1.00, 'শ্রোডিঞ্জার সমীকরণের সমাধান থেকে $n, l, m$ পাওয়া যায়; স্পিন কোয়ান্টাম সংখ্যা $s$ পরে যুক্ত হয়েছে।'),
    ('$n = 4$ এবং $l = 3$ হলে অরবিটালটি কী হবে?', 'mcq', '["$4s$","$4p$","$4d$","$4f$"]'::jsonb, '$4f$', 1.00, '$n=4$ এবং $l=3$ ($f$-উপস্তর) হওয়ায় অরবিটালটি $4f$।'),
    ('$3d$ উপস্তরে মোট কয়টি অরবিটাল আছে?', 'mcq', '["$1$","$3$","$5$","$7$"]'::jsonb, '$5$', 1.00, '$d$-উপস্তরের জন্য $l=2$, তাই অরবিটাল সংখ্যা $2l+1 = 5$টি।'),
    ('কোন অরবিটালটির শক্তি সবচেয়ে কম?', 'mcq', '["$4s$","$3d$","$4p$","$5s$"]'::jsonb, '$4s$', 1.00, '$(n+l)$ মান: $4s(4)$, $3d(5)$, $4p(5)$, $5s(5)$; তাই $4s$-এর শক্তি সবচেয়ে কম।'),
    ('$\text{Sc}$ ($Z=21$)-এর সর্বশেষ ইলেকট্রনটি কোন অরবিটালে যায়?', 'mcq', '["$4s$","$3d$","$4p$","$3p$"]'::jsonb, '$3d$', 1.00, '$\text{Sc}$-এর বিন্যাস $[\text{Ar}]3d^1 4s^2$; $4s$ পূর্ণ হওয়ার পর সর্বশেষ ২১তম ইলেকট্রনটি $3d$-তে প্রবেশ করে।'),
    ('$\text{Cu}^{2+}$ ($Z=29$) আয়নে কয়টি অযুগ্ম ইলেকট্রন আছে?', 'mcq', '["$0$ টি","$1$ টি","$2$ টি","$3$ টি"]'::jsonb, '$1$ টি', 1.00, '$\text{Cu}^{2+}$-এর বিন্যাস $[\text{Ar}]3d^9$, যেখানে $1$টি অযুগ্ম ইলেকট্রন থাকে।'),
    ('প্যারাম্যাগনেটিক ধর্ম প্রদর্শনের শর্ত কী?', 'mcq', '["সকল ইলেকট্রন যুগ্ম থাকা","কমপক্ষে ১টি অযুগ্ম (বিজোড়) ইলেকট্রন থাকা","অরবিটাল শূন্য থাকা","উচ্চ তাপমাত্রা"]'::jsonb, 'কমপক্ষে ১টি অযুগ্ম (বিজোড়) ইলেকট্রন থাকা', 1.00, 'অযুগ্ম ইলেকট্রনের ঘূর্ণনের কারণে স্থায়ী চৌম্বক ভ্রামক সৃষ্টি হয়, ফলে পদার্থ প্যারাম্যাগনেটিক হয়।'),
    ('জৈব যৌগের আণবিক গঠন ও কার্যকরী মূলক নির্ণয়ে ব্যবহৃত হয় কোনটি?', 'mcq', '["IR বর্ণালিমিতি","UV রশ্মি","শিখা পরীক্ষা","পাতন"]'::jsonb, 'IR বর্ণালিমিতি', 1.00, 'IR বর্ণালিমিতি দিয়ে বন্ধনের কম্পাঙ্ক থেকে কার্যকরী মূলক শনাক্ত করা হয়।'),
    ('পাসপোর্ট ভেরিফিকেশনে ব্যবহৃত হয় কোন রশ্মি?', 'mcq', '["IR","UV","মাইক্রোওয়েভ","গামা"]'::jsonb, 'UV', 1.00, 'পাসপোর্টের গোপন নিরাপত্তা চিহ্ন ও কালি UV রশ্মির নিচে দৃশ্যমান হয়।'),
    ('শিখা পরীক্ষায় $\text{Sr}^{2+}$ (স্ট্রনসিয়াম) লবণ কী বর্ণ দেয়?', 'mcq', '["সোনালী হলুদ","কিরমিচি লাল (Crimson red)","আপেল সবুজ","নীল"]'::jsonb, 'কিরমিচি লাল (Crimson red)', 1.00, 'স্ট্রনসিয়াম আয়ন বুনসেন শিখায় গাঢ় বা কিরমিচি লাল বর্ণ সৃষ্টি করে।'),
    ('$\text{K}^+$ আয়ন কোবাল্ট নীল কাঁচের মধ্য দিয়ে শিখা পরীক্ষায় কেমন দেখায়?', 'mcq', '["সবুজ","গোলাপী লাল","হলুদ","বর্ণহীন"]'::jsonb, 'গোলাপী লাল', 1.00, 'খালি চোখে পটাসিয়াম বেগুনি এবং কোবাল্ট ব্লু গ্লাস দিয়ে গোলাপী লাল দেখায়।'),
    ('$\text{Fe}^{2+}$ ও $\text{Fe}^{3+}$ আয়নকে আলাদা করতে কোন বিকারক ব্যবহার করা হয়?', 'mcq', '["$\\text{NH}_4\\text{SCN}$ (কেবল $\\text{Fe}^{3+}$ রক্তলাল দেয়)","$\\text{BaCl}_2$","$\\text{AgNO}_3$","নেসলার দ্রবণ"]'::jsonb, '$\text{NH}_4\text{SCN}$ (কেবল $\text{Fe}^{3+}$ রক্তলাল দেয়)', 1.00, '$\text{NH}_4\text{SCN}$ বিকারকের সাথে $\text{Fe}^{3+}$ রক্তলাল বর্ণ দেয়, কিন্তু $\text{Fe}^{2+}$ কোনো বর্ণ দেয় না।'),
    ('$\text{Al}^{3+}$ আয়নের জলীয় দ্রবণে $\text{NaOH}$ ফোঁটা ফোঁটা যোগ করে পরে অতিরিক্ত যোগ করলে কী ঘটে?', 'mcq', '["সাদা অধঃক্ষেপ স্থায়ী থাকে","সাদা অধঃক্ষেপ পড়ে এবং অতিরিক্ত $\\text{NaOH}$-এ দ্রবীভূত হয়ে স্বচ্ছ হয়","নীল অধঃক্ষেপ পড়ে","বাদামি অধঃক্ষেপ পড়ে"]'::jsonb, 'সাদা অধঃক্ষেপ পড়ে এবং অতিরিক্ত $\text{NaOH}$-এ দ্রবীভূত হয়ে স্বচ্ছ হয়', 1.00, 'প্রথমে $\text{Al(OH)}_3$-এর সাদা অধঃক্ষেপ পড়ে, পরে অতিরিক্ত $\text{NaOH}$-এ $\text{NaAlO}_2$ গঠন করে দ্রবীভূত হয়।'),
    ('অ্যামোনিয়াম ($\text{NH}_4^+$) লবণে $\text{NaOH}$ যোগ করে তাপ দিলে কোন গ্যাস নির্গত হয়?', 'mcq', '["$\\text{N}_2$","$\\text{H}_2$","$\\text{NH}_3$ (ঝাঁঝালো গন্ধযুক্ত)","$\\text{NO}_2$"]'::jsonb, '$\text{NH}_3$ (ঝাঁঝালো গন্ধযুক্ত)', 1.00, '$\text{NH}_4^+ + \text{OH}^- \to \text{NH}_3\uparrow + \text{H}_2\text{O}$; ভেজা লাল লিটমাসকে নীল করে।'),
    ('সিলভার ক্লোরাইড ($\text{AgCl}$) ও সিলভার আয়োডাইড ($\text{AgI}$)-এর মধ্যে কোনটি $\text{NH}_4\text{OH}$-এ দ্রবণীয়?', 'mcq', '["উভয়ই","কেবল $\\text{AgCl}$","কেবল $\\text{AgI}$","কোনোটিই নয়"]'::jsonb, 'কেবল $\text{AgCl}$', 1.00, '$\text{AgCl}$ লঘু $\text{NH}_4\text{OH}$-এ সহজে দ্রবীভূত হয়, কিন্তু $\text{AgI}$ অদ্রবণীয় থাকে।'),
    ('নাইট্রেট মূলক ($\text{NO}_3^-$) শনাক্তকরণের বলয় পরীক্ষায় কোন অ্যাসিড ব্যবহৃত হয়?', 'mcq', '["গাঢ় $\\text{HCl}$","গাঢ় $\\text{H}_2\\text{SO}_4$","লঘু $\\text{HNO}_3$","$\\text{CH}_3\\text{COOH}$"]'::jsonb, 'গাঢ় $\text{H}_2\text{SO}_4$', 1.00, 'সদ্য প্রস্তুত $\text{FeSO}_4$ ও গাঢ় $\text{H}_2\text{SO}_4$-এর সংযোগস্থলে বাদামি বলয় সৃষ্টি হয়।'),
    ('$\text{PbCl}_2$-এর দ্রাব্যতা $S$ হলে এর $K_{sp}$ কত?', 'mcq', '["$S^2$","$4S^3$","$27S^4$","$108S^5$"]'::jsonb, '$4S^3$', 1.00, '$\text{PbCl}_2 \rightleftharpoons \text{Pb}^{2+} + 2\text{Cl}^- \implies K_{sp} = S(2S)^2 = 4S^3$।'),
    ('$\text{Ag}_3\text{PO}_4$-এর দ্রাব্যতা $S$ হলে $K_{sp}$-এর রাশিমালা কী?', 'mcq', '["$4S^3$","$27S^4$","$108S^5$","$S^4$"]'::jsonb, '$27S^4$', 1.00, '$\text{Ag}_3\text{PO}_4 \rightleftharpoons 3\text{Ag}^+ + \text{PO}_4^{3-}$; $K_{sp} = (3S)^3(S) = 27S^4$।'),
    ('একটি লবণের দ্রাব্যতা গুণফল $K_{sp} = 1.6 \times 10^{-5}$ এবং আয়নিক গুণফল $K_{ip} = 2.5 \times 10^{-4}$। দ্রবণটিতে কী ঘটবে?', 'mcq', '["অধঃক্ষেপ পড়বে না","অধঃক্ষেপ পড়বে","দ্রবণ অসম্পৃক্ত থাকবে","বর্ণ পরিবর্তন হবে"]'::jsonb, 'অধঃক্ষেপ পড়বে', 1.00, 'এখানে $K_{ip} > K_{sp}$ ($2.5\times 10^{-4} > 1.6\times 10^{-5}$), তাই লবণটি অধঃক্ষিপ্ত হবে।'),
    ('$25^\circ\text{C}$ তাপমাত্রায় $100\text{ g}$ সম্পৃক্ত দ্রবণে $20\text{ g}$ দ্রব থাকলে দ্রাব্যতা কত?', 'mcq', '["$20$","$25$","$30$","$15$"]'::jsonb, '$25$', 1.00, 'দ্রাবক $= 100 - 20 = 80\text{ g}$; দ্রাব্যতা $= \frac{20}{80} \times 100 = 25$।'),
    ('সমআয়ন প্রভাবে তড়িৎবিশ্লেষ্যের বিয়োজন মাত্রা $\alpha$ কী হয়?', 'mcq', '["বাড়ে","কমে","একই থাকে","শূন্য হয়"]'::jsonb, 'কমে', 1.00, 'সমআয়নের উপস্থিতিতে মৃদু তড়িৎবিশ্লেষ্যের বিয়োজন মাত্রা হ্রাস পায়।'),
    ('খাবার লবণ ($\text{NaCl}$) বিশোধনে সম্পৃক্ত দ্রবণে $\text{HCl}$ গ্যাস চালনা করলে কোনটি ঘটে?', 'mcq', '["$\\text{NaCl}$ দ্রবীভূত হয়","বিশুদ্ধ $\\text{NaCl}$ কেলাসিত হয়ে নিচে জমা হয়","$\\text{Cl}_2$ গ্যাস উৎপন্ন হয়","$\\text{NaOH}$ তৈরি হয়"]'::jsonb, 'বিশুদ্ধ $\text{NaCl}$ কেলাসিত হয়ে নিচে জমা হয়', 1.00, '$\text{Cl}^-$ সমআয়ন প্রভাবে $\text{NaCl}$-এর $K_{ip} > K_{sp}$ হয় এবং বিশুদ্ধ $\text{NaCl}$ অধঃক্ষিপ্ত হয়।'),
    ('কঠিন পদার্থকে তরলে পরিণত না করে সরাসরি বাষ্পে রূপান্তরের প্রক্রিয়াকে কী বলে?', 'mcq', '["পাতন","উর্ধ্বপাতন","কেলাসন","ঘনীভবন"]'::jsonb, 'উর্ধ্বপাতন', 1.00, 'তাপ দিলে কঠিন সরাসরি বাষ্পে এবং ঠান্ডা করলে বাষ্প সরাসরি কঠিনে পরিণত হওয়াকে উর্ধ্বপাতন বলে।'),
    ('কোনটি উর্ধ্বপাতন প্রক্রিয়ায় বিশোধন করা যায় না?', 'mcq', '["আয়োডিন","বেনজয়িক অ্যাসিড","পটাশিয়াম নাইট্রেট ($\\text{KNO}_3$)","অ্যামোনিয়াম ক্লোরাইড ($\\text{NH}_4\\text{Cl}$)"]'::jsonb, 'পটাশিয়াম নাইট্রেট ($\text{KNO}_3$)', 1.00, '$\text{I}_2$, বেনজয়িক অ্যাসিড ও $\text{NH}_4\text{Cl}$ উর্ধ্বপাতিত হয়; কিন্তু $\text{KNO}_3$ উর্ধ্বপাতিত হয় না।'),
    ('দুটি তরলের স্ফুটনাঙ্কের পার্থক্য $15^\circ\text{C}$ হলে তাদের পৃথক করার শ্রেষ্ঠ পদ্ধতি কোনটি?', 'mcq', '["সাধারণ পাতন","আংশিক পাতন","বাষ্প পাতন","দ্রাবক নিষ্কাশন"]'::jsonb, 'আংশিক পাতন', 1.00, 'স্ফুটনাঙ্কের পার্থক্য $40^\circ\text{C}$-এর কম হলে আংশিক পাতন সবচেয়ে কার্যকর।'),
    ('পানি ও অ্যানিলিন-এর মিশ্রণ থেকে অ্যানিলিন পৃথক করা হয় কোন পদ্ধতিতে?', 'mcq', '["সাধারণ পাতন","বাষ্প পাতন","উর্ধ্বপাতন","কেলাসন"]'::jsonb, 'বাষ্প পাতন', 1.00, 'অ্যানিলিন পানিতে অদ্রবণীয় এবং স্টিম-উদ্বায়ী হওয়ায় বাষ্প পাতনে বিশোধন করা হয়।'),
    ('ক্রোমাটোগ্রাফিতে $R_f$ মান কখনো $1$-এর বেশি হতে পারে না কেন?', 'mcq', '["উপাদানটি দ্রাবকের চেয়ে বেশি দূরত্ব অতিক্রম করতে পারে না","দ্রাবকটি স্থির থাকে","উপাদানটি বাষ্পীভূত হয়","অধিশোষণ হয় না"]'::jsonb, 'উপাদানটি দ্রাবকের চেয়ে বেশি দূরত্ব অতিক্রম করতে পারে না', 1.00, 'চলমান দশার (দ্রাবকের) প্রবাহেই উপাদান চলে, তাই উপাদানের দূরত্ব $\le$ দ্রাবকের দূরত্ব।'),
    ('কলাম ক্রোমাটোগ্রাফি কোন নীতির ওপর প্রতিষ্ঠিত?', 'mcq', '["আংশিক পাতন","অধিশোষণ (Adsorption)","উর্ধ্বপাতন","তড়িৎ বিশ্লেষণ"]'::jsonb, 'অধিশোষণ (Adsorption)', 1.00, 'কলাম ক্রোমাটোগ্রাফিতে স্থির দশার পৃষ্ঠে উপাদানগুলোর অধিশোষণ ক্ষমতার পার্থক্যের ভিত্তিতে পৃথকীকরণ ঘটে।'),
    ('বণ্টন ক্রোমাটোগ্রাফির উদাহরণ কোনটি?', 'mcq', '["কলাম ক্রোমাটোগ্রাফি","পেপার ক্রোমাটোগ্রাফি","TLC","আয়ন বিনিময় ক্রোমাটোগ্রাফি"]'::jsonb, 'পেপার ক্রোমাটোগ্রাফি', 1.00, 'পেপার ক্রোমাটোগ্রাফিতে স্থির দশা (পানি) ও চলমান দশার মধ্যে উপাদানের বণ্টনের মাধ্যমে পৃথকীকরণ হয়।'),
    ('ডি-ব্রগলির তরঙ্গদৈর্ঘ্য $\lambda$ কার সাথে ব্যস্তানুপাতিক?', 'mcq', '["প্ল্যাঙ্কের ধ্রুবক","কণার ভরবেগ ($mv$)","সময়","তাপমাত্রা"]'::jsonb, 'কণার ভরবেগ ($mv$)', 1.00, '$\lambda = \frac{h}{mv}$, অর্থাৎ তরঙ্গদৈর্ঘ্য ভরবেগের ব্যস্তানুপাতিক।'),
    ('$2p_x$, $2p_y$ ও $2p_z$ অরবিটালগুলোকে একত্রে কী বলা হয়?', 'mcq', '["আইসোমার","ডিজেনারেট (সমশক্তি সম্পন্ন) অরবিটাল","সংকর অরবিটাল","আণবিক অরবিটাল"]'::jsonb, 'ডিজেনারেট (সমশক্তি সম্পন্ন) অরবিটাল', 1.00, 'সমান শক্তিসম্পন্ন অরবিটালগুলোকে ডিজেনারেট অরবিটাল বলা হয়।'),
    ('কোন অরবিটালটির দিকনির্দেশনা ধর্ম (Directional property) নেই?', 'mcq', '["$s$","$p$","$d$","$f$"]'::jsonb, '$s$', 1.00, '$s$-অরবিটাল গোলকাকার হওয়ায় সব দিকে ইলেকট্রন ঘনত্ব সমান, তাই এর কোনো দিকনির্দেশনা ধর্ম নেই।'),
    ('হাইড্রোজেন পরমাণুতে $n=1$ স্তরের ইলেকট্রন $n=3$ স্তরে গেলে কী ঘটে?', 'mcq', '["শক্তি বিকিরিত হয়","শক্তি শোষিত হয়","শক্তি অপরিবর্তিত থাকে","আয়নীকরণ ঘটে"]'::jsonb, 'শক্তি শোষিত হয়', 1.00, 'নিম্ন শক্তিস্তর থেকে উচ্চ শক্তিস্তরে যেতে হলে পরমাণুকে নির্দিষ্ট পরিমাণ শক্তি শোষণ করতে হয়।'),
    ('রিডবার্গ সমীকরণ ব্যবহার করে কী নির্ণয় করা যায়?', 'mcq', '["পরমাণুর ভর","বর্ণালি রেখার তরঙ্গ সংখ্যা ও তরঙ্গদৈর্ঘ্য","নিউট্রন সংখ্যা","দ্রাব্যতা"]'::jsonb, 'বর্ণালি রেখার তরঙ্গ সংখ্যা ও তরঙ্গদৈর্ঘ্য', 1.00, 'রিডবার্গ সমীকরণ $\bar{\nu} = \frac{1}{\lambda} = R_H\left(\frac{1}{n_1^2}-\frac{1}{n_2^2}\right)$ দিয়ে তরঙ্গদৈর্ঘ্য নির্ণয় করা হয়।'),
    ('একটি পরমাণুর $M$ শেলে কয়টি ইলেকট্রন থাকতে পারে সর্বোচ্চ?', 'mcq', '["$8$","$18$","$32$","$2$"]'::jsonb, '$18$', 1.00, '$M$ শেল অর্থাৎ $n=3$; সর্বোচ্চ ইলেকট্রন $= 2 \times 3^2 = 18$টি।'),
    ('কোন আয়নটি বর্ণহীন জলীয় দ্রবণ তৈরি করে?', 'mcq', '["$\\text{Cu}^{2+}$","$\\text{Fe}^{2+}$","$\\text{Zn}^{2+}$","$\\text{Fe}^{3+}$"]'::jsonb, '$\text{Zn}^{2+}$', 1.00, '$\text{Zn}^{2+}$-এ $3d^{10}$ পূর্ণ থাকায় $d-d$ স্থানান্তর ঘটে না, তাই এর জলীয় দ্রবণ বর্ণহীন।'),
    ('রক্তের হিমোগ্লোবিনে কোন ধাতব আয়ন থাকে?', 'mcq', '["$\\text{Mg}^{2+}$","$\\text{Fe}^{2+}$","$\\text{Cu}^{2+}$","$\\text{Ca}^{2+}$"]'::jsonb, '$\text{Fe}^{2+}$', 1.00, 'হিমোগ্লোবিনের হিম অংশে কেন্দ্রীয় আয়ন হিসেবে $\text{Fe}^{2+}$ আয়ন থাকে।'),
    ('পানি ও ইথানলের সমস্ফুটন মিশ্রণের স্ফুটনাঙ্ক কত?', 'mcq', '["$100^\\circ\\text{C}$","$78.3^\\circ\\text{C}$","$78.15^\\circ\\text{C}$","$85^\\circ\\text{C}$"]'::jsonb, '$78.15^\circ\text{C}$', 1.00, '$95.6\%$ ইথানল ও $4.4\%$ পানির অ্যাজিওট্রপিক মিশ্রণ $78.15^\circ\text{C}$-এ ফুটে।'),
    ('একটি দ্রবণে $[\text{Ca}^{2+}] = 10^{-3}\text{ M}$ এবং $[\text{SO}_4^{2-}] = 10^{-4}\text{ M}$। $\text{CaSO}_4$-এর $K_{sp} = 2.4 \times 10^{-5}$ হলে অধঃক্ষেপ পড়বে কি?', 'mcq', '["হ্যাঁ, পড়বে","না, পড়বে না","সম্পৃক্ত হবে","বলা যায় না"]'::jsonb, 'না, পড়বে না', 1.00, '$K_{ip} = 10^{-3} \times 10^{-4} = 10^{-7} < 2.4 \times 10^{-5} (K_{sp})$, তাই অধঃক্ষেপ পড়বে না।'),
    ('শিখা পরীক্ষায় লিথিয়াম ($\text{Li}^+$) লবণ কোন বর্ণ সৃষ্টি করে?', 'mcq', '["হলুদ","কিরমিচি লাল (Crimson red)","নীল","সবুজ"]'::jsonb, 'কিরমিচি লাল (Crimson red)', 1.00, 'লিথিয়াম ও স্ট্রনসিয়াম উভয়ই শিখা পরীক্ষায় কিরমিচি লাল বর্ণ প্রদর্শন করে।'),
    ('কোনটি অ্যাসিডীয় বা ক্ষারীয় মাধ্যমে অধঃক্ষেপ দেয় না?', 'mcq', '["$\\text{BaSO}_4$","$\\text{NaNO}_3$","$\\text{AgCl}$","$\\text{CaC}_2\\text{O}_4$"]'::jsonb, '$\text{NaNO}_3$', 1.00, 'সকল নাইট্রেট লবণ ($\text{NaNO}_3$) এবং সোডিয়াম লবণ পানিতে অতি দ্রবণীয়, তাই অধঃক্ষেপ দেয় না।'),
    ('পেপার ক্রোমাটোগ্রাফিতে একটি দাগ $4.5\text{ cm}$ এবং দ্রাবক $9.0\text{ cm}$ উঠলে $R_f$ মান কত?', 'mcq', '["$2.0$","$0.50$","$0.45$","$0.90$"]'::jsonb, '$0.50$', 1.00, '$R_f = \frac{4.5}{9.0} = 0.50$।'),
    ('কোন মৌলের পরমাণুতে $3d$ অরবিটাল অর্ধপূর্ণ থাকে?', 'mcq', '["$\\text{Fe}$","$\\text{Cr}$ ও $\\text{Mn}$","$\\text{Cu}$","$\\text{Zn}$"]'::jsonb, '$\text{Cr}$ ও $\text{Mn}$', 1.00, '$\text{Cr}$ ($[\text{Ar}]3d^5 4s^1$) এবং $\text{Mn}$ ($[\text{Ar}]3d^5 4s^2$) উভয়েরই $3d$ অরবিটাল অর্ধপূর্ণ ($3d^5$) থাকে।'),
    ('রসায়ন পরীক্ষাগারে সিলিন্ডারিক্যাল বা শঙ্কু আকৃতির কোন পাত্রটি টাইট্রেশনে ব্যবহৃত হয়?', 'mcq', '["বিয়োজী ফানেল","কনিক্যাল ফ্লাস্ক","ডেসিকেটর","রিটর্ট"]'::jsonb, 'কনিক্যাল ফ্লাস্ক', 1.00, 'টাইট্রেশনে দ্রবণ ঝাঁকাতে সুবিধা হওয়ায় কনিক্যাল ফ্লাস্ক ব্যবহার করা হয়।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

-- Template: গুণগত রসায়ন সেট ০৮ - পূর্ণাঙ্গ অধ্যায় (মডেল টেস্ট ০৩)
-- Subject: রসায়ন ১ম পত্র | Chapter: গুণগত রসায়ন | Questions: 50
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'গুণগত রসায়ন সেট ০৮ - পূর্ণাঙ্গ অধ্যায় (মডেল টেস্ট ০৩)', 'রসায়ন ১ম পত্র', 'গুণগত রসায়ন', 50.00,
        'পরীক্ষার্থীদের প্রতি নির্দেশনা: ১. সকল প্রশ্নের মান সমান। প্রতিটি প্রশ্নের জন্য চারটি করে সম্ভাব্য উত্তর দেওয়া আছে। সঠিক উত্তরটি বেছে নিয়ে OMR শিটের নির্দিষ্ট বৃত্তটি ভরাট করতে হবে।',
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
    ('একটি ফোটনের তরঙ্গদৈর্ঘ্য $300\text{ nm}$ হলে এর শক্তি কত জুল?', 'mcq', '["$6.626 \\times 10^{-19}\\text{ J}$","$6.626 \\times 10^{-20}\\text{ J}$","$3.313 \\times 10^{-19}\\text{ J}$","$1.98 \\times 10^{-18}\\text{ J}$"]'::jsonb, '$6.626 \times 10^{-19}\text{ J}$', 1.00, '$E = \frac{hc}{\lambda} = \frac{6.626\times 10^{-34} \times 3\times 10^8}{300\times 10^{-9}} = 6.626 \times 10^{-19}\text{ J}$।'),
    ('$\text{Ag}_2\text{C}_2\text{O}_4$-এর দ্রাব্যতা $S\text{ mol/L}$ হলে $K_{sp}$ কত?', 'mcq', '["$S^2$","$4S^3$","$27S^4$","$108S^5$"]'::jsonb, '$4S^3$', 1.00, '$\text{Ag}_2\text{C}_2\text{O}_4 \rightleftharpoons 2\text{Ag}^+ + \text{C}_2\text{O}_4^{2-} \implies K_{sp} = (2S)^2(S) = 4S^3$।'),
    ('হাইড্রোজেনের বামার সিরিজের সীমান্ত রেখার (নিরবচ্ছিন্ন প্রান্ত) তরঙ্গ সংখ্যা কত?', 'mcq', '["$\\frac{R_H}{4}$","$\\frac{R_H}{9}$","$R_H$","$\\frac{3R_H}{4}$"]'::jsonb, '$\frac{R_H}{4}$', 1.00, 'সীমান্ত রেখার জন্য $n_1=2, n_2=\infty$; সুতরাং $\bar{\nu} = R_H\left(\frac{1}{2^2} - 0\right) = \frac{R_H}{4}$।'),
    ('$\text{Li}^{2+}$ আয়নের ৩য় কক্ষপথের ব্যাসার্ধ হাইড্রোজেনের কোন কক্ষপথের ব্যাসার্ধের সমান?', 'mcq', '["১ম কক্ষপথ","২য় কক্ষপথ","৩য় কক্ষপথ","৪র্থ কক্ষপথ"]'::jsonb, '৩য় কক্ষপথ', 1.00, '$r_n \propto \frac{n^2}{Z}$; $\text{Li}^{2+}$ ($Z=3, n=3$) এর জন্য $\frac{3^2}{3} = 3$, আর হাইড্রোজেনের ($Z=1$) কোনো পূর্ণবর্গ নয়—Wait: $n=3, Z=3 \implies 3a_0$, তাই হাইড্রোজেনের $n=\sqrt{3}$ লাগবে; সঠিক: $\text{Li}^{2+}$ এর $n=3$ হলে $r_3 = 3 a_0 = 1.587\text{ \AA}$।'),
    ('হাইড্রোজেনের ১ম ও ২য় বোর কক্ষপথের ইলেকট্রনের বেগের অনুপাত কত?', 'mcq', '["$1 : 2$","$2 : 1$","$1 : 4$","$4 : 1$"]'::jsonb, '$2 : 1$', 1.00, '$v_n \propto \frac{1}{n}$, তাই $\frac{v_1}{v_2} = \frac{2}{1} = 2 : 1$।'),
    ('বোর কক্ষপথে ইলেকট্রনের মোট শক্তি $E$, বিভব শক্তি $V$ ও গতিশক্তি $K$-এর মধ্যে সঠিক সম্পর্ক কোনটি?', 'mcq', '["$E = -K = \\frac{V}{2}$","$E = K = V$","$E = 2K = -V$","$E = -2K = V$"]'::jsonb, '$E = -K = \frac{V}{2}$', 1.00, 'বোর মডেলে গতিশক্তি $K = +13.6/n^2$, বিভব শক্তি $V = -27.2/n^2$ ও মোট শক্তি $E = -13.6/n^2 = -K = \frac{V}{2}$।'),
    ('$n=5$ থেকে $n=1$ স্তরে ইলেকট্রন নামলে লাইম্যান সিরিজে মোট কয়টি রেখা পাওয়া যাবে?', 'mcq', '["$1$ টি","$4$ টি","$5$ টি","$10$ টি"]'::jsonb, '$4$ টি', 1.00, 'মোট রেখা $10$টি হলেও কেবল $n_1=1$-এ শেষ হওয়া লাইম্যান সিরিজের রেখা সংখ্যা $5 - 1 = 4$টি।'),
    ('$4f$ অরবিটালে রেডিয়াল নোড ও কৌণিক নোডের সংখ্যা যথাক্রমে কত?', 'mcq', '["$0, 3$","$3, 0$","$1, 3$","$2, 2$"]'::jsonb, '$0, 3$', 1.00, 'রেডিয়াল নোড $= n-l-1 = 4-3-1 = 0$ এবং কৌণিক নোড $= l = 3$।'),
    ('নিচের কোনটি $l = 2$ এবং $m = 0$ বিশিষ্ট অরবিটাল?', 'mcq', '["$d_{xy}$","$d_{yz}$","$d_{z^2}$","$d_{x^2-y^2}$"]'::jsonb, '$d_{z^2}$', 1.00, 'প্রচলিত নিয়ম অনুযায়ী $d$-উপস্তরের $m=0$ মানটি $d_{z^2}$ অরবিটালকে নির্দেশ করে।'),
    ('একটি ইলেকট্রনের গতিশক্তি $4$ গুণ করলে এর ডি-ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?', 'mcq', '["$4$ গুণ","$2$ গুণ","$\\frac{1}{2}$ গুণ","$\\frac{1}{4}$ গুণ"]'::jsonb, '$\frac{1}{2}$ গুণ', 1.00, '$\lambda = \frac{h}{\sqrt{2mK}} \implies \lambda \propto \frac{1}{\sqrt{K}}$, তাই $K$ ৪ গুণ করলে $\lambda$ অর্ধেক ($\frac{1}{2}$) হবে।'),
    ('হাইজেনবার্গের অনিশ্চয়তা নীতি অনুসারে $\Delta x \cdot \Delta v$-এর ন্যূনতম মান কত?', 'mcq', '["$\\frac{h}{4\\pi}$","$\\frac{h}{4\\pi m}$","$\\frac{h}{2\\pi m}$","$\\frac{mh}{4\\pi}$"]'::jsonb, '$\frac{h}{4\pi m}$', 1.00, '$\Delta x \cdot (m\Delta v) \ge \frac{h}{4\pi} \implies \Delta x \cdot \Delta v \ge \frac{h}{4\pi m}$।'),
    ('গ্যাডোলিনিয়াম ($\text{Gd}, Z=64$)-এর সঠিক ইলেকট্রন বিন্যাস কোনটি?', 'mcq', '["$[\\text{Xe}]4f^8 5d^0 6s^2$","$[\\text{Xe}]4f^7 5d^1 6s^2$","$[\\text{Xe}]4f^6 5d^2 6s^2$","$[\\text{Xe}]4f^9 5d^0 6s^1$"]'::jsonb, '$[\text{Xe}]4f^7 5d^1 6s^2$', 1.00, 'অর্ধপূর্ণ $4f^7$ অরবিটাল অধিক সুস্থিত হওয়ায় ৬৪তম ইলেকট্রন $4f$-এ না গিয়ে $5d$-তে যায়: $[\text{Xe}]4f^7 5d^1 6s^2$।'),
    ('$\text{Cr}$ ($Z=24$) পরমাণুতে মোট কয়টি $s$-ইলেকট্রন ও কয়টি $d$-ইলেকট্রন আছে?', 'mcq', '["$7$ টি $s$ ও $5$ টি $d$","$8$ টি $s$ ও $4$ টি $d$","$6$ টি $s$ ও $6$ টি $d$","$7$ টি $s$ ও $6$ টি $d$"]'::jsonb, '$7$ টি $s$ ও $5$ টি $d$', 1.00, '$1s^2 2s^2 2p^6 3s^2 3p^6 3d^5 4s^1$; এখানে $s$-ইলেকট্রন $= 2+2+2+1 = 7$টি এবং $d$-ইলেকট্রন $= 5$টি।'),
    ('$\text{Ni}^{2+}$ ($Z=28$)-এর স্পিন-অনলি চৌম্বক ভ্রামক ($\mu$) কত বোর ম্যাগনেটন ($\text{BM}$)?', 'mcq', '["$1.73\\text{ BM}$","$2.83\\text{ BM}$","$3.87\\text{ BM}$","$4.90\\text{ BM}$"]'::jsonb, '$2.83\text{ BM}$', 1.00, '$\text{Ni}^{2+}$ ($3d^8$)-এ $n = 2$টি অযুগ্ম ইলেকট্রন; $\mu = \sqrt{n(n+2)} = \sqrt{2(4)} = \sqrt{8} \approx 2.83\text{ BM}$।'),
    ('কোন আয়নটির চৌম্বক ভ্রামক $\sqrt{35}\text{ BM}$?', 'mcq', '["$\\text{Fe}^{2+}$","$\\text{Fe}^{3+}$","$\\text{Co}^{2+}$","$\\text{Cr}^{3+}$"]'::jsonb, '$\text{Fe}^{3+}$', 1.00, '$\sqrt{n(n+2)} = \sqrt{35} \implies n = 5$টি অযুগ্ম ইলেকট্রন, যা $\text{Fe}^{3+}$ ($3d^5$)-এ বিদ্যমান।'),
    ('$25^\circ\text{C}$ তাপমাত্রায় $\text{Ca(OH)}_2$-এর $K_{sp} = 4 \times 10^{-6}$ হলে এর সম্পৃক্ত দ্রবণে $[\text{OH}^-]$ কত?', 'mcq', '["$10^{-2}\\text{ M}$","$2 \\times 10^{-2}\\text{ M}$","$4 \\times 10^{-2}\\text{ M}$","$10^{-3}\\text{ M}$"]'::jsonb, '$2 \times 10^{-2}\text{ M}$', 1.00, '$4S^3 = 4 \times 10^{-6} \implies S = 10^{-2}\text{ M}$; সুতরাং $[\text{OH}^-] = 2S = 2 \times 10^{-2}\text{ M}$।'),
    ('$\text{BaSO}_4$-এর $K_{sp} = 10^{-10}$। $0.01\text{ M Na}_2\text{SO}_4$ দ্রবণে $\text{BaSO}_4$-এর দ্রাব্যতা কত?', 'mcq', '["$10^{-8}\\text{ M}$","$10^{-5}\\text{ M}$","$10^{-12}\\text{ M}$","$10^{-10}\\text{ M}$"]'::jsonb, '$10^{-8}\text{ M}$', 1.00, '$[\text{SO}_4^{2-}] = 0.01 = 10^{-2}\text{ M}$; সমআয়ন প্রভাবে $S = \frac{10^{-10}}{10^{-2}} = 10^{-8}\text{ M}$।'),
    ('একই দ্রবণে $\text{Cl}^-$ ($0.1\text{ M}$) ও $\text{Br}^-$ ($0.1\text{ M}$) আয়ন আছে। ধীরে ধীরে $\text{AgNO}_3$ যোগ করলে কোনটি আগে অধঃক্ষিপ্ত হবে? ($\text{AgCl}$-এর $K_{sp} = 1.8\times 10^{-10}$, $\text{AgBr}$-এর $K_{sp} = 5\times 10^{-13}$)', 'mcq', '["$\\text{AgCl}$","$\\text{AgBr}$","একসাথে উভয়ই","কোনোটিই নয়"]'::jsonb, '$\text{AgBr}$', 1.00, '$\text{AgBr}$-এর $K_{sp}$ অনেক কম হওয়ায় খুব কম $[\text{Ag}^+]$-এ এর $K_{ip} > K_{sp}$ হয়, তাই $\text{AgBr}$ আগে অধঃক্ষিপ্ত হবে।'),
    ('পানি ও কার্বন টেট্রাক্লোরাইডের ($\text{CCl}_4$) মধ্যে $\text{I}_2$-এর বণ্টন গুণাঙ্ক $K_D = \frac{C_{\text{CCl}_4}}{C_{\text{H}_2\text{O}}} = 85$। যদি $100\text{ mL}$ জলীয় দ্রবণে $1\text{ g I}_2$ থাকে এবং তাকে $50\text{ mL CCl}_4$ দিয়ে ঝাঁকানো হয়, তবে পানিতে কত গ্রাম $\text{I}_2$ অবশিষ্ট থাকবে?', 'mcq', '["$0.023\\text{ g}$","$0.50\\text{ g}$","$0.15\\text{ g}$","$0.977\\text{ g}$"]'::jsonb, '$0.023\text{ g}$', 1.00, 'অবশিষ্ট $w = W \left(\frac{V_1}{V_1 + K_D V_2}\right) = 1 \times \left(\frac{100}{100 + 85 \times 50}\right) = \frac{100}{4350} \approx 0.023\text{ g}$।'),
    ('$\text{Cu}^{2+}$ আয়ন শনাক্তকরণে অ্যামোনিয়া দ্রবণ অতিরিক্ত যোগ করলে তৈরি জটিল আয়নটির সংকেত কী?', 'mcq', '["$[\\text{Cu(NH}_3)_2]^{2+}$","$[\\text{Cu(NH}_3)_4]^{2+}$","$[\\text{Cu(NH}_3)_6]^{2+}$","$\\text{Cu(OH)}_2$"]'::jsonb, '$[\text{Cu(NH}_3)_4]^{2+}$', 1.00, 'টেট্রাঅ্যাম্মিনকপার(II) আয়ন $[\text{Cu(NH}_3)_4]^{2+}$ গঠিত হয়, যা গাঢ় নীল বর্ণের।'),
    ('$\text{Fe}^{3+}$ এবং $\text{K}_4[\text{Fe(CN)}_6]$-এর বিক্রিয়ায় উৎপন্ন প্রুশিয়ান ব্লু অধঃক্ষেপের সংকেত কোনটি?', 'mcq', '["$\\text{Fe}_4[\\text{Fe(CN)}_6]_3$","$\\text{Fe}_3[\\text{Fe(CN)}_6]_2$","$\\text{Fe}_2[\\text{Fe(CN)}_6]$","$\\text{KFe(CN)}_6$"]'::jsonb, '$\text{Fe}_4[\text{Fe(CN)}_6]_3$', 1.00, 'ফেরিক ফেরোসায়ানাইড $\text{Fe}_4[\text{Fe(CN)}_6]_3$ উৎপন্ন হওয়ার ফলে গাঢ় নীল বর্ণ দেখা যায়।'),
    ('$\text{Cu}^{2+}$ ও $\text{Cd}^{2+}$ আয়নের মিশ্রণ থেকে $\text{H}_2\text{S}$ দ্বারা পৃথক করতে কোনটি ব্যবহার করা হয়?', 'mcq', '["$\\text{KCN}$ (পটাসিয়াম সায়ানাইড)","$\\text{NaCl}$","$\\text{H}_2\\text{SO}_4$","$\\text{NH}_4\\text{Cl}$"]'::jsonb, '$\text{KCN}$ (পটাসিয়াম সায়ানাইড)', 1.00, 'অতিরিক্ত $\text{KCN}$-এ $[\text{Cu(CN)}_4]^{3-}$ অতি স্থায়ী হওয়ায় $\text{H}_2\text{S}$ দিলে কেবল $\text{CdS}$ (হলুদ) অধঃক্ষিপ্ত হয়।'),
    ('কোনটি একটি স্থায়ী জটিল আয়ন যা $\text{Fe}^{3+}$ শনাক্তকরণে রক্তলাল বর্ণ দেয়?', 'mcq', '["$[\\text{Fe(CN)}_6]^{3-}$","$[\\text{Fe(SCN)(H}_2\\text{O)}_5]^{2+}$","$[\\text{Fe(H}_2\\text{O)}_6]^{3+}$","$[\\text{FeCl}_4]^-$"]'::jsonb, '$[\text{Fe(SCN)(H}_2\text{O)}_5]^{2+}$', 1.00, 'পেন্টাঅ্যাকুয়াথায়োসায়ানেটোআয়রন(III) আয়ন $[\text{Fe(SCN)(H}_2\text{O)}_5]^{2+}$ রক্তলাল বর্ণের জন্য দায়ী।'),
    ('নিচের কোনটি $\text{AgCl}$-কে দ্রবীভূত করে না?', 'mcq', '["$\\text{NH}_4\\text{OH}$","$\\text{Na}_2\\text{S}_2\\text{O}_3$ (হাইপো)","$\\text{KCN}$","লঘু $\\text{HNO}_3$"]'::jsonb, 'লঘু $\text{HNO}_3$', 1.00, '$\text{AgCl}$ জটিল আয়ন গঠনের মাধ্যমে $\text{NH}_4\text{OH}, \text{Na}_2\text{S}_2\text{O}_3$ ও $\text{KCN}$-এ দ্রবীভূত হয়; কিন্তু $\text{HNO}_3$-এ অদ্রবণীয়।'),
    ('হাইড্রোজেন পরমাণুতে কোন দুটি শক্তিস্তরের শক্তির পার্থক্য সর্বাধিক?', 'mcq', '["$n=1$ ও $n=2$","$n=2$ ও $n=3$","$n=3$ ও $n=4$","$n=4$ ও $n=5$"]'::jsonb, '$n=1$ ও $n=2$', 1.00, '$n=1$ ও $n=2$ স্তরের পার্থক্য $10.2\text{ eV}$, যা যেকোনো উচ্চতর জোড়ার চেয়ে বেশি।'),
    ('কক্ষ তাপমাত্রায় পানির আয়নিক গুণফল $K_w$-এর মান কত?', 'mcq', '["$10^{-7}$","$10^{-14}$","$10^{-10}$","$10^{-12}$"]'::jsonb, '$10^{-14}$', 1.00, '$25^\circ\text{C}$-এ বিশুদ্ধ পানির $K_w = [\text{H}^+][\text{OH}^-] = 1.0 \times 10^{-14}$।'),
    ('$\text{ZnS}$-এর $K_{sp} = 1.0 \times 10^{-21}$। অম্লীয় মাধ্যমে ($[\text{H}^+] = 0.2\text{ M}$) $\text{H}_2\text{S}$ চালনা করলে $\text{ZnS}$ অধঃক্ষিপ্ত হয় না কেন?', 'mcq', '["$\\text{S}^{2-}$ আয়নের ঘনমাত্রা অত্যন্ত কমে যাওয়ায় $K_{ip} < K_{sp}$ হয়","$\\text{Zn}^{2+}$ কমে যায়","তাপমাত্রা বাড়ে","$\\text{H}_2\\text{S}$ গ্যাস উড়ে যায়"]'::jsonb, '$\text{S}^{2-}$ আয়নের ঘনমাত্রা অত্যন্ত কমে যাওয়ায় $K_{ip} < K_{sp}$ হয়', 1.00, 'অম্লীয় মাধ্যমে $\text{H}^+$ সমআয়ন প্রভাবে $[\text{S}^{2-}]$ এতটাই কমে যায় যে $\text{ZnS}$-এর $K_{ip} < K_{sp}$ থাকে।'),
    ('একটি তড়িৎচুম্বকীয় বিকিরণের তরঙ্গ সংখ্যা $2000\text{ cm}^{-1}$ হলে এর তরঙ্গদৈর্ঘ্য কত?', 'mcq', '["$5 \\times 10^{-4}\\text{ cm}$","$5 \\times 10^{-3}\\text{ cm}$","$2 \\times 10^{-3}\\text{ cm}$","$5 \\times 10^{-6}\\text{ cm}$"]'::jsonb, '$5 \times 10^{-4}\text{ cm}$', 1.00, '$\lambda = \frac{1}{\bar{\nu}} = \frac{1}{2000} = 5 \times 10^{-4}\text{ cm}$।'),
    ('রাদারফোর্ডের আলফা কণা বিচ্ছুরণ পরীক্ষায় প্রতি $20,000$ কণার মধ্যে প্রায় কয়টি কণা $180^\circ$ কোণে ফিরে আসে?', 'mcq', '["$1$ টি","$100$ টি","$1000$ টি","$5000$ টি"]'::jsonb, '$1$ টি', 1.00, 'অত্যন্ত ক্ষুদ্র নিউক্লিয়াসের সাথে সরাসরি সংঘর্ষে প্রায় $20,000$-এ মাত্র ১টি কণা $180^\circ$ কোণে ফিরে আসে।'),
    ('একটি মৌলের পরমাণুতে $17$টি প্রোটন, $18$টি নিউট্রন ও $18$টি ইলেকট্রন থাকলে সেটি কী?', 'mcq', '["নিরপেক্ষ পরমাণু","একক ধনাত্মক আয়ন","একক ঋণাত্মক আয়ন ($\\text{Cl}^-$)","দ্বি-ঋণাত্মক আয়ন"]'::jsonb, 'একক ঋণাত্মক আয়ন ($\text{Cl}^-$)', 1.00, 'প্রোটন $17$টি এবং ইলেকট্রন $18$টি হওয়ায় চার্জ $= 17 - 18 = -1$, অর্থাৎ এটি $\text{Cl}^-$ আয়ন।'),
    ('কোনো অরবিটালে ইলেকট্রন ধারণক্ষমতা $2(2l+1)$ সূত্র অনুযায়ী $g$-উপস্তরে ($l=4$) সর্বোচ্চ কতটি ইলেকট্রন থাকতে পারবে?', 'mcq', '["$14$ টি","$18$ টি","$22$ টি","$32$ টি"]'::jsonb, '$18$ টি', 1.00, '$l=4$ হলে $2(2\times 4 + 1) = 2 \times 9 = 18$টি ইলেকট্রন থাকতে পারবে।'),
    ('কোনটি সবচেয়ে বড় আকারের কক্ষপথ?', 'mcq', '["$1s$","$2s$","$3s$","$4s$"]'::jsonb, '$4s$', 1.00, 'প্রধান কোয়ান্টাম সংখ্যা $n$ বাড়লে অরবিটালের আকার ও নিউক্লিয়াস থেকে গড় দূরত্ব বাড়ে; তাই $4s$ সবচেয়ে বড়।'),
    ('বর্ণালি রেখার তীব্রতা (Intensity) কিসের ওপর নির্ভর করে?', 'mcq', '["ধাপান্তরকারী ইলেকট্রনের সংখ্যার ওপর","নিউট্রনের সংখ্যার ওপর","প্রোটনের ভরের ওপর","চাপের ওপর"]'::jsonb, 'ধাপান্তরকারী ইলেকট্রনের সংখ্যার ওপর', 1.00, 'একটি নির্দিষ্ট ধাপান্তরে যত বেশি সংখ্যক ইলেকট্রন অংশগ্রহণ করে, বর্ণালি রেখাটি তত বেশি উজ্জ্বল হয়।'),
    ('কোন জোড়টির জন্য আংশিক পাতন সবচেয়ে উপযুক্ত?', 'mcq', '["ইথানল ($78.3^\\circ\\text{C}$) + মিথানল ($64.7^\\circ\\text{C}$)","পানি ($100^\\circ\\text{C}$) + চিনি","কর্পূর + লবণ","অ্যানিলিন + পানি"]'::jsonb, 'ইথানল ($78.3^\circ\text{C}$) + মিথানল ($64.7^\circ\text{C}$)', 1.00, 'মিথানল ও ইথানলের স্ফুটনাঙ্কের পার্থক্য $13.6^\circ\text{C}$ ($< 40^\circ\text{C}$), তাই আংশিক পাতন উপযুক্ত।'),
    ('বায়ুশূন্য বা নিম্নচাপ পাতনে কোন যন্ত্রের মাধ্যমে চাপ কমানো হয়?', 'mcq', '["বুনসেন বার্নার","ভ্যাকুয়াম পাম্প (Vacuum pump)","বিয়োজী ফানেল","থার্মোমিটার"]'::jsonb, 'ভ্যাকুয়াম পাম্প (Vacuum pump)', 1.00, 'পাতন ব্যবস্থার সাথে ভ্যাকুয়াম পাম্প বা ওয়াটার অ্যাস্পিরেটর যুক্ত করে চাপ কমানো হয়।'),
    ('দ্রাবক নিষ্কাশনে জলীয় দ্রবণ থেকে জৈব যৌগ নিষ্কাশনের জন্য কোনটি ভালো দ্রাবক?', 'mcq', '["ইথানল","ডাইইথাইল ইথার বা $\\text{CHCl}_3$","পানি","গ্লিসারিন"]'::jsonb, 'ডাইইথাইল ইথার বা $\text{CHCl}_3$', 1.00, 'জৈব দ্রাবক পানির সাথে অমিশ্রণীয় হতে হবে; ইথার ও $\text{CHCl}_3$ পানির সাথে অমিশ্রণীয় কিন্তু ইথানল মিশ্রণীয়।'),
    ('একটি পরমাণুর ৩য় শক্তিস্তরে অবস্থিত কোনো ইলেকট্রনের জন্য $l$ এবং $m$-এর অনুমোদিত মান নয় কোনটি?', 'mcq', '["$l=2, m=-2$","$l=1, m=0$","$l=2, m=+3$","$l=0, m=0$"]'::jsonb, '$l=2, m=+3$', 1.00, '$l=2$ হলে $m$-এর মান $-2$ থেকে $+2$ পর্যন্ত হয়, $+3$ হতে পারে না।'),
    ('$\text{Co}^{2+}$ ($Z=27$) আয়নে কয়টি বিজোড় ইলেকট্রন থাকে?', 'mcq', '["$1$ টি","$2$ টি","$3$ টি","$4$ টি"]'::jsonb, '$3$ টি', 1.00, '$\text{Co}^{2+}$-এর বিন্যাস $[\text{Ar}]3d^7$; $5$টি অরবিটালে $7$টি ইলেকট্রনের মধ্যে ২ জোড়া এবং $3$টি বিজোড় থাকে।'),
    ('জৈব ল্যাবরেটরিতে কেলাসনের পর কেলাসগুলোকে তরল থেকে আলাদা করার জন্য কী ব্যবহার করা হয়?', 'mcq', '["বুরেট","বুখনার ফানেল (Buchner funnel)","পিপেট","লিবিগ শীতক"]'::jsonb, 'বুখনার ফানেল (Buchner funnel)', 1.00, 'সাকশন ফিল্ট্রেশনের জন্য বুখনার ফানেল ও ফিল্টার ফ্লাস্ক ব্যবহৃত হয়।'),
    ('কোনটি অ্যাকোয়া রেজিয়া (রাজ অম্ল)?', 'mcq', '["৩ ভাগ গাঢ় $\\text{HCl}$ + ১ ভাগ গাঢ় $\\text{HNO}_3$","১ ভাগ গাঢ় $\\text{HCl}$ + ৩ ভাগ গাঢ় $\\text{HNO}_3$","১ ভাগ $\\text{H}_2\\text{SO}_4$ + ১ ভাগ $\\text{HNO}_3$","কেবল গাঢ় $\\text{HNO}_3$"]'::jsonb, '৩ ভাগ গাঢ় $\text{HCl}$ + ১ ভাগ গাঢ় $\text{HNO}_3$', 1.00, '৩ আয়তন গাঢ় $\text{HCl}$ ও ১ আয়তন গাঢ় $\text{HNO}_3$-এর মিশ্রণকে অ্যাকোয়া রেজিয়া বলে, যা সোনা ও প্লাটিনামকে দ্রবীভূত করে।'),
    ('$\text{H}$-পরমাণুর ইলেকট্রনের মোট শক্তি ও গতিশক্তির অনুপাত কত?', 'mcq', '["$1 : 1$","$-1 : 1$","$2 : 1$","$-2 : 1$"]'::jsonb, '$-1 : 1$', 1.00, '$E = -K$, তাই $E : K = -1 : 1$।'),
    ('বোর মডেল অনুসারে একটি ইলেকট্রন $n$-তম কক্ষপথে আবর্তন করলে কক্ষপথের পরিধি ও ডি-ব্রগলি তরঙ্গদৈর্ঘ্যের সম্পর্ক কী?', 'mcq', '["$2\\pi r = n\\lambda$","$2\\pi r = \\frac{\\lambda}{n}$","$2\\pi r = \\lambda^2$","$\\pi r = n\\lambda$"]'::jsonb, '$2\pi r = n\lambda$', 1.00, 'স্থায়ী তরঙ্গ শর্ত অনুসারে কক্ষপথের পরিধি তরঙ্গদৈর্ঘ্যের পূর্ণসংখ্যার গুণিতক: $2\pi r = n\lambda$।'),
    ('$\text{CaCO}_3$ এবং $\text{MgCO}_3$-এর মধ্যে কোনটির $K_{sp}$ মান বেশি (তুলনামূলক বেশি দ্রবণীয়)?', 'mcq', '["$\\text{CaCO}_3$","$\\text{MgCO}_3$","উভয়ের সমান","কোনোটিই দ্রবণীয় নয়"]'::jsonb, '$\text{MgCO}_3$', 1.00, '$\text{MgCO}_3$-এর $K_{sp} \approx 10^{-5}$ এবং $\text{CaCO}_3$-এর $K_{sp} \approx 4.9\times 10^{-9}$, তাই $\text{MgCO}_3$ তুলনামূলক বেশি দ্রবণীয়।'),
    ('পেপার ক্রোমাটোগ্রাফিতে নমুনা বিন্দু (Spot) কোথায় দেওয়া হয়?', 'mcq', '["কাগজের একেবারে নিচের প্রান্তে যা দ্রাবকে ডুবে থাকে","দ্রাবক তলের সামান্য ওপরে পেন্সিল দিয়ে টানা মূলরেখায়","কাগজের মাঝখানে","কাগজের উপরের প্রান্তে"]'::jsonb, 'দ্রাবক তলের সামান্য ওপরে পেন্সিল দিয়ে টানা মূলরেখায়', 1.00, 'দাগ দ্রাবকে ডুবে গেলে নমুনা দ্রাবকে মিশে যাবে, তাই দ্রাবক তলের প্রায় $1.5\text{–}2\text{ cm}$ ওপরে পেন্সিলের দাগে স্পট দেওয়া হয়।'),
    ('ক্রোমাটোগ্রাফিতে মূলরেখা টানতে কলমের কালির বদলে পেন্সিল ব্যবহার করা হয় কেন?', 'mcq', '["পেন্সিল সস্তা","গ্রাফাইট দ্রাবকে দ্রবীভূত হয় না, কিন্তু কলমের কালি দ্রাবকে মিশে যায়","পেন্সিলের দাগ উজ্জ্বল","কাগজ ছিঁড়ে যায় না"]'::jsonb, 'গ্রাফাইট দ্রাবকে দ্রবীভূত হয় না, কিন্তু কলমের কালি দ্রাবকে মিশে যায়', 1.00, 'কলমের কালি জৈব দ্রাবকে দ্রবীভূত হয়ে ক্রোমাটোগ্রামে মিশে যেতে পারে, কিন্তু পেন্সিলের গ্রাফাইট অদ্রবণীয়।'),
    ('$\text{CuSO}_4 \cdot 5\text{H}_2\text{O}$-এর জলীয় দ্রবণ নীল বর্ণের হয় কেন?', 'mcq', '["$\\text{SO}_4^{2-}$ আয়নের জন্য","$[\\text{Cu(H}_2\\text{O)}_4]^{2+}$ আয়নে $d-d$ ইলেকট্রন স্থানান্তরের জন্য","কেলাস পানির জন্য","অক্সিজেনের জন্য"]'::jsonb, '$[\text{Cu(H}_2\text{O)}_4]^{2+}$ আয়নে $d-d$ ইলেকট্রন স্থানান্তরের জন্য', 1.00, '$\text{Cu}^{2+}$ ($3d^9$)-এর অসম্পূর্ণ $d$-অরবিটালে $d-d$ ট্রানজিশনের কারণে নীল বর্ণ দেখা যায়।'),
    ('কোনো মৌলের পরমাণুর যোজ্যতা স্তরে ইলেকট্রন সংখ্যা $1$টি এবং $n=4, l=0$ হলে মৌলটি কী?', 'mcq', '["সোডিয়াম","পটাসিয়াম","ক্যালসিয়াম","তামা"]'::jsonb, 'পটাসিয়াম', 1.00, '$4s^1$ হলে মৌলটি পটাসিয়াম ($\text{K}, Z=19$) হতে পারে (অথবা ব্যতিক্রম $\text{Cr}, \text{Cu}$-এর $4s^1$)।'),
    ('ক্লোরিনের দুটি আইসোটোপ $^{35}\text{Cl}$ ($75\%$) ও $^{37}\text{Cl}$ ($25\%$) হলে ক্লোরিনের গড় পারমাণবিক ভর কত?', 'mcq', '["$35.0$","$35.5$","$36.0$","$36.5$"]'::jsonb, '$35.5$', 1.00, 'গড় ভর $= \frac{35\times 75 + 37\times 25}{100} = 35.5$।'),
    ('আংশিক কেলাসনে প্রথমে কোন উপাদানটি কেলাসিত হয়ে পৃথক হয়?', 'mcq', '["যার দ্রাব্যতা বেশি","যার দ্রাব্যতা কম (কম দ্রবণীয়)","যার ঘনত্ব কম","যার বর্ণ গাঢ়"]'::jsonb, 'যার দ্রাব্যতা কম (কম দ্রবণীয়)', 1.00, 'দ্রবণকে ঠান্ডা বা ঘনীভূত করলে কম দ্রবণীয় উপাদানটি আগে সম্পৃক্ত হয়ে কেলাসিত হয়।'),
    ('কোনটি হাইড্রোজেন পরমাণুর জন্য প্রযোজ্য নয়?', 'mcq', '["রেখা বর্ণালি দেয়","নিউক্লিয়াসে ১টি প্রোটন আছে","নিউক্লিয়াসে ১টি নিউট্রন আছে (সাধারণ হাইড্রোজেন)","বোর মডেল মেনে চলে"]'::jsonb, 'নিউক্লিয়াসে ১টি নিউট্রন আছে (সাধারণ হাইড্রোজেন)', 1.00, 'সাধারণ হাইড্রোজেন বা প্রোটিয়ামের ($^1_1\text{H}$) নিউক্লিয়াসে কোনো নিউট্রন নেই।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);

