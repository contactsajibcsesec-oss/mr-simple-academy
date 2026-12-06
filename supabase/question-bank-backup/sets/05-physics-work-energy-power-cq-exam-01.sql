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
