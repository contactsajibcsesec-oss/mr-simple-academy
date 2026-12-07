-- Template: বিপরীত ত্রিকোণমিতি সেট ০১ - টপিকভিত্তিক (১ম অংশ)
-- Subject: উচ্চতর গণিত ২য় পত্র | Chapter: বিপরীত ত্রিকোণমিতিক ফাংশন ও ত্রিকোণমিতিক সমীকরণ | Questions: 50
WITH new_set AS (
    INSERT INTO public.exam_templates (
        title, subject, chapter_name, total_marks, description, is_archived
    )
    VALUES (
        'বিপরীত ত্রিকোণমিতি সেট ০১ - টপিকভিত্তিক (১ম অংশ)', 'উচ্চতর গণিত ২য় পত্র', 'বিপরীত ত্রিকোণমিতিক ফাংশন ও ত্রিকোণমিতিক সমীকরণ', 50.00,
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
    ('$\cos\left(\tan^{-1}\frac{3}{4} + \cot^{-1}\frac{3}{4}\right)$-এর মান কত?', 'mcq', '["$1$","$0$","$\\frac{3}{4}$","$-1$"]'::jsonb, '$0$', 1.00, '$\tan^{-1}\frac{3}{4} + \cot^{-1}\frac{3}{4} = \frac{\pi}{2}$, তাই $\cos\left(\frac{\pi}{2}\right) = 0$।'),
    ('$\sin^{-1}(2x-1)$ ফাংশনের ডোমেইন কোনটি?', 'mcq', '["$[-1, 1]$","$[0, 1]$","$[0, 2]$","$[-1, 0]$"]'::jsonb, '$[0, 1]$', 1.00, '$-1 \le 2x-1 \le 1 \implies 0 \le 2x \le 2 \implies 0 \le x \le 1$।'),
    ('$\cos^{-1}\left(\cos\frac{4\pi}{3}\right)$-এর মান কত?', 'mcq', '["$\\frac{4\\pi}{3}$","$\\frac{2\\pi}{3}$","$\\frac{\\pi}{3}$","$-\\frac{\\pi}{3}$"]'::jsonb, '$\frac{2\pi}{3}$', 1.00, '$\cos\frac{4\pi}{3} = \cos\left(2\pi - \frac{2\pi}{3}\right) = \cos\frac{2\pi}{3}$, এবং $\frac{2\pi}{3} \in [0, \pi]$।'),
    ('$\sin^{-1}x + \cos^{-1}x$ ($|x| \le 1$)-এর মান কত?', 'mcq', '["$0$","$\\frac{\\pi}{2}$","$\\pi$","$2\\pi$"]'::jsonb, '$\frac{\pi}{2}$', 1.00, 'সকল $x \in [-1, 1]$-এর জন্য $\sin^{-1}x + \cos^{-1}x = \frac{\pi}{2}$।'),
    ('$\tan^{-1}\left(\tan\frac{3\pi}{4}\right)$-এর মান কত?', 'mcq', '["$\\frac{3\\pi}{4}$","$-\\frac{\\pi}{4}$","$\\frac{\\pi}{4}$","$-\\frac{3\\pi}{4}$"]'::jsonb, '$-\frac{\pi}{4}$', 1.00, '$\tan\frac{3\pi}{4} = -1$, এবং $\tan^{-1}(-1) = -\frac{\pi}{4} \in (-\frac{\pi}{2}, \frac{\pi}{2})$।'),
    ('$\sin\left(\frac{\pi}{3} - \sin^{-1}\left(-\frac{1}{2}\right)\right)$-এর মান কত?', 'mcq', '["$\\frac{1}{2}$","$1$","$-1$","$0$"]'::jsonb, '$1$', 1.00, '$\sin\left(\frac{\pi}{3} - (-\frac{\pi}{6})\right) = \sin\left(\frac{\pi}{2}\right) = 1$।'),
    ('$\cos\left(\sin^{-1}\frac{1}{2} + \cos^{-1}\frac{1}{2}\right) + \tan^{-1}(1)$-এর মান কত?', 'mcq', '["$\\frac{\\pi}{4}$","$1 + \\frac{\\pi}{4}$","$\\frac{\\pi}{2}$","$0$"]'::jsonb, '$\frac{\pi}{4}$', 1.00, '$\cos\left(\frac{\pi}{2}\right) + \frac{\pi}{4} = 0 + \frac{\pi}{4} = \frac{\pi}{4}$।'),
    ('$\tan^{-1}(-1)$-এর মুখ্যমান কত?', 'mcq', '["$\\frac{\\pi}{4}$","$-\\frac{\\pi}{4}$","$\\frac{3\\pi}{4}$","$\\frac{7\\pi}{4}$"]'::jsonb, '$-\frac{\pi}{4}$', 1.00, '$\tan^{-1}(-1) = -\tan^{-1}(1) = -\frac{\pi}{4}$।'),
    ('$f(x) = \sin^{-1}x$ ফাংশনের মুখ্যমানের রেঞ্জ কোনটি?', 'mcq', '["$[0, \\pi]$","$[-\\frac{\\pi}{2}, \\frac{\\pi}{2}]$","$(-\\frac{\\pi}{2}, \\frac{\\pi}{2})$","$[-1, 1]$"]'::jsonb, '$[-\frac{\pi}{2}, \frac{\pi}{2}]$', 1.00, '$\sin^{-1}x$-এর মুখ্যমান শাখার রেঞ্জ হলো $[-\frac{\pi}{2}, \frac{\pi}{2}]$।'),
    ('$\sin^{-1}\left(-\frac{\sqrt{3}}{2}\right)$-এর মুখ্যমান কত?', 'mcq', '["$\\frac{\\pi}{3}$","$-\\frac{\\pi}{3}$","$\\frac{2\\pi}{3}$","$-\\frac{\\pi}{6}$"]'::jsonb, '$-\frac{\pi}{3}$', 1.00, '$\sin^{-1}(-x) = -\sin^{-1}x = -\frac{\pi}{3}$।'),
    ('$\tan(\sin^{-1}x)$-এর মান কোনটি ($|x| < 1$)?', 'mcq', '["$\\frac{x}{\\sqrt{1-x^2}}$","$\\frac{\\sqrt{1-x^2}}{x}$","$\\frac{x}{\\sqrt{1+x^2}}$","$\\sqrt{1-x^2}$"]'::jsonb, '$\frac{x}{\sqrt{1-x^2}}$', 1.00, '$\sin\theta = x \implies \cos\theta = \sqrt{1-x^2}$, সুতরাং $\tan\theta = \frac{x}{\sqrt{1-x^2}}$।'),
    ('$\sin\left(\cot^{-1}\frac{4}{3}\right)$-এর মান কত?', 'mcq', '["$\\frac{3}{5}$","$\\frac{4}{5}$","$\\frac{3}{4}$","$\\frac{5}{3}$"]'::jsonb, '$\frac{3}{5}$', 1.00, '$\cot\theta = \frac{4}{3} \implies$ ভূমি $4$, লম্ব $3$, অতিভুজ $5$; সুতরাং $\sin\theta = \frac{3}{5}$।'),
    ('$\tan^2(\sec^{-1}2) + \cot^2(\csc^{-1}3)$-এর মান কত?', 'mcq', '["$11$","$12$","$13$","$10$"]'::jsonb, '$11$', 1.00, '$(2^2 - 1) + (3^2 - 1) = 3 + 8 = 11$।'),
    ('$\cos^{-1}\left(-\frac{1}{2}\right)$-এর মুখ্যমান কত?', 'mcq', '["$-\\frac{\\pi}{3}$","$\\frac{\\pi}{3}$","$\\frac{2\\pi}{3}$","$\\frac{5\\pi}{6}$"]'::jsonb, '$\frac{2\pi}{3}$', 1.00, '$\cos^{-1}(-x) = \pi - \cos^{-1}x = \pi - \frac{\pi}{3} = \frac{2\pi}{3}$।'),
    ('$\tan^{-1}x + \cot^{-1}x$ ($x \in \mathbb{R}$)-এর মান কত?', 'mcq', '["$0$","$\\frac{\\pi}{2}$","$\\pi$","$\\frac{\\pi}{4}$"]'::jsonb, '$\frac{\pi}{2}$', 1.00, 'সকল $x \in \mathbb{R}$-এর জন্য $\tan^{-1}x + \cot^{-1}x = \frac{\pi}{2}$।'),
    ('$f(x) = \tan^{-1}x$ ফাংশনের রেঞ্জ কোনটি?', 'mcq', '["$[-\\frac{\\pi}{2}, \\frac{\\pi}{2}]$","$(-\\frac{\\pi}{2}, \\frac{\\pi}{2})$","$(0, \\pi)$","$[0, \\pi]$"]'::jsonb, '$(-\frac{\pi}{2}, \frac{\pi}{2})$', 1.00, '$\tan\frac{\pi}{2}$ অসংজ্ঞায়িত হওয়ায় $\tan^{-1}x$-এর রেঞ্জ খোলা ব্যবধি $(-\frac{\pi}{2}, \frac{\pi}{2})$।'),
    ('$\sin^{-1}(1) - \sin^{-1}(-1)$-এর মান কত?', 'mcq', '["$0$","$\\frac{\\pi}{2}$","$\\pi$","$2\\pi$"]'::jsonb, '$\pi$', 1.00, '$\frac{\pi}{2} - (-\frac{\pi}{2}) = \pi$।'),
    ('$\cos^{-1}\left(\frac{x}{2}\right)$ ফাংশনের ডোমেইন কোনটি?', 'mcq', '["$[-1, 1]$","$[-2, 2]$","$[0, 2]$","$(-2, 2)$"]'::jsonb, '$[-2, 2]$', 1.00, '$-1 \le \frac{x}{2} \le 1 \implies -2 \le x \le 2$।'),
    ('$\sin\left(\sin^{-1}\frac{1}{3} + \cos^{-1}\frac{1}{3}\right)$-এর মান কত?', 'mcq', '["$0$","$1$","$\\frac{1}{3}$","$\\frac{2}{3}$"]'::jsonb, '$1$', 1.00, '$\sin^{-1}\frac{1}{3} + \cos^{-1}\frac{1}{3} = \frac{\pi}{2}$, তাই $\sin\left(\frac{\pi}{2}\right) = 1$।'),
    ('যদি $\sin^{-1}x = \frac{\pi}{5}$ হয়, তবে $\cos^{-1}x$-এর মান কত?', 'mcq', '["$\\frac{3\\pi}{10}$","$\\frac{2\\pi}{5}$","$\\frac{4\\pi}{5}$","$\\frac{\\pi}{10}$"]'::jsonb, '$\frac{3\pi}{10}$', 1.00, '$\cos^{-1}x = \frac{\pi}{2} - \frac{\pi}{5} = \frac{3\pi}{10}$।'),
    ('$f(x) = \sec^{-1}x$ ফাংশনের ডোমেইন কোনটি?', 'mcq', '["$[-1, 1]$","$\\mathbb{R} - (-1, 1)$","$\\mathbb{R}$","$(0, \\pi)$"]'::jsonb, '$\mathbb{R} - (-1, 1)$', 1.00, '$|\sec\theta| \ge 1$ হওয়ায় $\sec^{-1}x$-এর ডোমেইন $(-\infty, -1] \cup [1, \infty)$ বা $\mathbb{R} - (-1, 1)$।'),
    ('$\sin^{-1}x > \cos^{-1}x$ হলে $x$-এর সীমা কোনটি?', 'mcq', '["$(\\frac{1}{\\sqrt{2}}, 1]$","$[-1, \\frac{1}{\\sqrt{2}})$","$(0, 1]$","$(\\frac{1}{2}, 1]$"]'::jsonb, '$(\frac{1}{\sqrt{2}}, 1]$', 1.00, '$\sin^{-1}x > \frac{\pi}{2} - \sin^{-1}x \implies \sin^{-1}x > \frac{\pi}{4} \implies x \in (\frac{1}{\sqrt{2}}, 1]$।'),
    ('$\sin^{-1}\left(\frac{3}{5}\right)$-কে $\tan^{-1}$-এ প্রকাশ করলে কী হবে?', 'mcq', '["$\\tan^{-1}\\left(\\frac{3}{4}\\right)$","$\\tan^{-1}\\left(\\frac{4}{3}\\right)$","$\\tan^{-1}\\left(\\frac{4}{5}\\right)$","$\\tan^{-1}\\left(\\frac{5}{3}\\right)$"]'::jsonb, '$\tan^{-1}\left(\frac{3}{4}\right)$', 1.00, 'লম্ব $3$, অতিভুজ $5 \implies$ ভূমি $4$; তাই $\tan\theta = \frac{3}{4}$।'),
    ('$f(x) = \cot^{-1}x$ ফাংশনের রেঞ্জ কোনটি?', 'mcq', '["$(-\\frac{\\pi}{2}, \\frac{\\pi}{2})$","$(0, \\pi)$","$[0, \\pi]$","$[-\\frac{\\pi}{2}, \\frac{\\pi}{2}]$"]'::jsonb, '$(0, \pi)$', 1.00, '$\cot^{-1}x$-এর মুখ্য রেঞ্জ হলো খোলা ব্যবধি $(0, \pi)$।'),
    ('$f(x) = \tan^{-1}x$ ফাংশনের ডোমেইন কোনটি?', 'mcq', '["$[-1, 1]$","$(-\\infty, \\infty)$ বা $\\mathbb{R}$","$[0, \\infty)$","$(-\\frac{\\pi}{2}, \\frac{\\pi}{2})$"]'::jsonb, '$(-\infty, \infty)$ বা $\mathbb{R}$', 1.00, '$\tan\theta$-এর মান $(-\infty, \infty)$ হওয়ায় $\tan^{-1}x$-এর ডোমেইন সকল বাস্তব সংখ্যা $\mathbb{R}$।'),
    ('$\cos^{-1}(1) + \cos^{-1}(-1)$-এর মান কত?', 'mcq', '["$0$","$\\frac{\\pi}{2}$","$\\pi$","$2\\pi$"]'::jsonb, '$\pi$', 1.00, '$0 + \pi = \pi$।'),
    ('$\sec^{-1}(-2)$-এর মুখ্যমান কত?', 'mcq', '["$-\\frac{\\pi}{3}$","$\\frac{\\pi}{3}$","$\\frac{2\\pi}{3}$","$\\frac{5\\pi}{6}$"]'::jsonb, '$\frac{2\pi}{3}$', 1.00, '$\sec^{-1}(-2) = \cos^{-1}\left(-\frac{1}{2}\right) = \pi - \frac{\pi}{3} = \frac{2\pi}{3}$।'),
    ('$\sin\left(\cos^{-1}\frac{3}{5}\right)$-এর মান কত?', 'mcq', '["$\\frac{3}{5}$","$\\frac{4}{5}$","$\\frac{3}{4}$","$\\frac{5}{4}$"]'::jsonb, '$\frac{4}{5}$', 1.00, '$\sqrt{1 - \left(\frac{3}{5}\right)^2} = \sqrt{\frac{16}{25}} = \frac{4}{5}$।'),
    ('$\sec^2(\tan^{-1}2) + \csc^2(\cot^{-1}3)$-এর মান কত?', 'mcq', '["$10$","$15$","$13$","$12$"]'::jsonb, '$15$', 1.00, '$(1 + 2^2) + (1 + 3^2) = 5 + 10 = 15$।'),
    ('যদি $\sin^{-1}x + \sin^{-1}y = \pi$ হয়, তবে $x$ ও $y$-এর মান কত?', 'mcq', '["$x=1, y=1$","$x=0, y=0$","$x=\\frac{1}{2}, y=\\frac{1}{2}$","$x=-1, y=1$"]'::jsonb, '$x=1, y=1$', 1.00, '$\sin^{-1}$-এর সর্বোচ্চ মুখ্যমান $\frac{\pi}{2}$, তাই সমষ্টি $\pi$ হতে হলে $x=1$ ও $y=1$ হতে হবে।'),
    ('$\csc^{-1}(-\sqrt{2})$-এর মুখ্যমান কত?', 'mcq', '["$-\\frac{\\pi}{4}$","$\\frac{\\pi}{4}$","$\\frac{3\\pi}{4}$","$-\\frac{\\pi}{2}$"]'::jsonb, '$-\frac{\pi}{4}$', 1.00, '$\csc^{-1}(-x) = -\csc^{-1}x = -\frac{\pi}{4}$।'),
    ('যদি $\cos^{-1}x + \cos^{-1}y + \cos^{-1}z = 3\pi$ হয়, তবে $x + y + z$-এর মান কত?', 'mcq', '["$3$","$-3$","$0$","$1$"]'::jsonb, '$-3$', 1.00, '$\cos^{-1}$-এর সর্বোচ্চ মান $\pi$, তাই প্রত্যেকে $\pi$ হতে হলে $x=y=z=-1 \implies x+y+z = -3$।'),
    ('$\sec^{-1}x + \csc^{-1}x$ ($|x| \ge 1$)-এর মান কত?', 'mcq', '["$\\frac{\\pi}{4}$","$\\frac{\\pi}{2}$","$\\pi$","$0$"]'::jsonb, '$\frac{\pi}{2}$', 1.00, 'সকল $|x| \ge 1$-এর জন্য $\sec^{-1}x + \csc^{-1}x = \frac{\pi}{2}$।'),
    ('$\sin^{-1}\left(\frac{1}{\sqrt{2}}\right) + \cos^{-1}\left(-\frac{1}{\sqrt{2}}\right)$-এর মান কত?', 'mcq', '["$\\frac{\\pi}{2}$","$\\pi$","$\\frac{3\\pi}{4}$","$0$"]'::jsonb, '$\pi$', 1.00, '$\frac{\pi}{4} + \frac{3\pi}{4} = \pi$।'),
    ('$\cot^{-1}(-\sqrt{3})$-এর মুখ্যমান কত?', 'mcq', '["$-\\frac{\\pi}{6}$","$\\frac{\\pi}{6}$","$\\frac{5\\pi}{6}$","$\\frac{2\\pi}{3}$"]'::jsonb, '$\frac{5\pi}{6}$', 1.00, '$\cot^{-1}(-x) = \pi - \cot^{-1}x = \pi - \frac{\pi}{6} = \frac{5\pi}{6}$।'),
    ('$\cos^{-1}\left(\cos\left(-\frac{\pi}{3}\right)\right)$-এর মান কত?', 'mcq', '["$-\\frac{\\pi}{3}$","$\\frac{\\pi}{3}$","$\\frac{2\\pi}{3}$","$\\frac{5\\pi}{3}$"]'::jsonb, '$\frac{\pi}{3}$', 1.00, '$\cos(-\frac{\pi}{3}) = \cos(\frac{\pi}{3})$, তাই মান $\frac{\pi}{3}$।'),
    ('$\tan^{-1}(\sqrt{3}) - \sec^{-1}(-2)$-এর মান কত?', 'mcq', '["$\\frac{\\pi}{3}$","$-\\frac{\\pi}{3}$","$0$","$\\frac{2\\pi}{3}$"]'::jsonb, '$-\frac{\pi}{3}$', 1.00, '$\frac{\pi}{3} - \frac{2\pi}{3} = -\frac{\pi}{3}$।'),
    ('$\cos^{-1}x = \alpha$ ($x > 0$) হলে $\tan^{-1}$-এ এর মান কত?', 'mcq', '["$\\tan^{-1}\\frac{\\sqrt{1-x^2}}{x}$","$\\tan^{-1}\\frac{x}{\\sqrt{1-x^2}}$","$\\tan^{-1}\\sqrt{1-x^2}$","$\\tan^{-1}\\frac{1}{x}$"]'::jsonb, '$\tan^{-1}\frac{\sqrt{1-x^2}}{x}$', 1.00, 'ভূমি $x$, অতিভুজ $1 \implies$ লম্ব $\sqrt{1-x^2}$; তাই $\tan\alpha = \frac{\sqrt{1-x^2}}{x}$।'),
    ('$(\sin^{-1}x)^2$ সর্বনিম্ন কত হতে পারে?', 'mcq', '["$0$","$-\\frac{\\pi^2}{4}$","$\\frac{\\pi^2}{4}$","$-1$"]'::jsonb, '$0$', 1.00, 'যেকোনো বাস্তব রাশির বর্গের সর্বনিম্ন মান $0$ (যখন $x=0$)।'),
    ('$\sin^{-1}\left(\frac{1}{2}\right)$-এর মুখ্যমান কত?', 'mcq', '["$\\frac{\\pi}{6}$","$\\frac{\\pi}{3}$","$\\frac{\\pi}{4}$","$\\frac{\\pi}{2}$"]'::jsonb, '$\frac{\pi}{6}$', 1.00, '$\sin\left(\frac{\pi}{6}\right) = \frac{1}{2}$ এবং $\frac{\pi}{6} \in [-\frac{\pi}{2}, \frac{\pi}{2}]$।'),
    ('যদি $\sin^{-1}x = y$ হয়, তবে নিচের কোনটি সর্বদা সত্য?', 'mcq', '["$0 \\le y \\le \\pi$","$-\\frac{\\pi}{2} \\le y \\le \\frac{\\pi}{2}$","$-\\frac{\\pi}{2} < y < \\frac{\\pi}{2}$","$0 < y < \\pi$"]'::jsonb, '$-\frac{\pi}{2} \le y \le \frac{\pi}{2}$', 1.00, 'মুখ্যমান শাখা অনুযায়ী $y \in [-\frac{\pi}{2}, \frac{\pi}{2}]$।'),
    ('$f(x) = \cos^{-1}x$ ফাংশনের ডোমেইন ও রেঞ্জ যথাক্রমে কী?', 'mcq', '["$[-1, 1]$ ও $[0, \\pi]$","$[-1, 1]$ ও $[-\\frac{\\pi}{2}, \\frac{\\pi}{2}]$","$\\mathbb{R}$ ও $[0, \\pi]$","$[0, 1]$ ও $[0, \\frac{\\pi}{2}]$"]'::jsonb, '$[-1, 1]$ ও $[0, \pi]$', 1.00, '$\cos^{-1}x$-এর ডোমেইন $[-1, 1]$ এবং মুখ্য রেঞ্জ $[0, \pi]$।'),
    ('$f(x) = \tan^{-1}x$ ফাংশনের লেখচিত্রের অসীমতট (Asymptote) কী কী?', 'mcq', '["$y = \\pm \\frac{\\pi}{2}$","$x = \\pm \\frac{\\pi}{2}$","$y = 0, \\pi$","$x = \\pm 1$"]'::jsonb, '$y = \pm \frac{\pi}{2}$', 1.00, '$x \to \pm\infty$ হলে $\tan^{-1}x \to \pm\frac{\pi}{2}$, তাই $y = \pm\frac{\pi}{2}$ অনুভূমিক অসীমতট।'),
    ('$\cot^{-1}(0)$-এর মান কত?', 'mcq', '["$0$","$\\frac{\\pi}{2}$","$\\pi$","অসংজ্ঞায়িত"]'::jsonb, '$\frac{\pi}{2}$', 1.00, '$\cot\left(\frac{\pi}{2}\right) = 0$ এবং $\frac{\pi}{2} \in (0, \pi)$, তাই $\cot^{-1}(0) = \frac{\pi}{2}$।'),
    ('$\tan^{-1}(1) + \cos^{-1}\left(-\frac{1}{2}\right) + \sin^{-1}\left(-\frac{1}{2}\right)$-এর মান কত?', 'mcq', '["$\\frac{3\\pi}{4}$","$\\frac{\\pi}{2}$","$\\frac{5\\pi}{4}$","$\\pi$"]'::jsonb, '$\frac{3\pi}{4}$', 1.00, '$\frac{\pi}{4} + \frac{2\pi}{3} - \frac{\pi}{6} = \frac{\pi}{4} + \frac{\pi}{2} = \frac{3\pi}{4}$।'),
    ('$\sin(\cos^{-1}x)$-এর মান নিচের কোনটি ($|x| \le 1$)?', 'mcq', '["$\\sqrt{1+x^2}$","$\\sqrt{1-x^2}$","$\\frac{1}{\\sqrt{1-x^2}}$","$1-x^2$"]'::jsonb, '$\sqrt{1-x^2}$', 1.00, '$\cos^{-1}x = \theta \implies \cos\theta = x$, তাই $\sin\theta = \sqrt{1-x^2}$।'),
    ('$f(x) = \sin^{-1}x$ ফাংশনের ডোমেইন কোনটি?', 'mcq', '["$(-\\infty, \\infty)$","$[-1, 1]$","$[0, 1]$","$[- \\frac{\\pi}{2}, \\frac{\\pi}{2}]$"]'::jsonb, '$[-1, 1]$', 1.00, '$\sin\theta$-এর মান সর্বদা $-1$ থেকে $1$-এর মধ্যে থাকে, তাই $\sin^{-1}x$-এর ডোমেইন $[-1, 1]$।'),
    ('$\sin^{-1}\left(\sin\frac{2\pi}{3}\right)$-এর মান কত?', 'mcq', '["$\\frac{2\\pi}{3}$","$\\frac{\\pi}{3}$","$-\\frac{\\pi}{3}$","$\\frac{\\pi}{6}$"]'::jsonb, '$\frac{\pi}{3}$', 1.00, '$\sin\frac{2\pi}{3} = \sin\frac{\pi}{3}$ এবং $\frac{\pi}{3} \in [-\frac{\pi}{2}, \frac{\pi}{2}]$, তাই মান $\frac{\pi}{3}$।'),
    ('$\cos\left(\tan^{-1}\frac{5}{12}\right)$-এর মান কত?', 'mcq', '["$\\frac{5}{13}$","$\\frac{12}{13}$","$\\frac{12}{5}$","$\\frac{13}{12}$"]'::jsonb, '$\frac{12}{13}$', 1.00, 'সমকোণী ত্রিভুজের লম্ব $5$, ভূমি $12$ হলে অতিভুজ $13$, তাই $\cos\theta = \frac{12}{13}$।'),
    ('$\sec(\tan^{-1}x)$-এর মান কোনটি?', 'mcq', '["$\\sqrt{1-x^2}$","$\\sqrt{1+x^2}$","$\\frac{1}{\\sqrt{1+x^2}}$","$1+x^2$"]'::jsonb, '$\sqrt{1+x^2}$', 1.00, '$\tan\theta = x \implies \sec\theta = \sqrt{1+\tan^2\theta} = \sqrt{1+x^2}$।')
) AS q(question_text, question_type, options, correct_answer, marks, explanation);
