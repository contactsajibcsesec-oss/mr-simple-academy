# Mr. Simple Academy — Question Bank Backup & AI Guide

This directory contains a **complete, restore-ready backup** of all Question Bank sets (`public.exam_templates`) and their questions (`public.template_questions`) from Supabase.

## 1. Repository Backup Structure

- `all-question-bank.json` — Full JSON export of all exam templates and their questions.
- `restore-all.sql` — Single SQL script to restore **all** question sets into a fresh Supabase database at once.
- `sets/` — Individual, self-contained `.sql` files for each exam set (using `WITH new_set AS (...) INSERT INTO public.template_questions ...`).

## 2. How to Restore into a New Supabase Project

1. First, run the schema migrations in `supabase/` in order (`v1.3-migration.sql` through `v2.0-migration.sql`) in the Supabase **SQL Editor**.
2. Next, run `restore-all.sql` (or any individual file inside `sets/`) in the Supabase **SQL Editor**.
   - Every `.sql` file is self-contained and automatically creates its `exam_templates` row and inserts all linked `template_questions` rows.

## 3. Instructions for Future AI Assistants

If the user gives you this GitHub repository and asks you to generate new HSC MCQ question sets:

1. **Database Tables:**
   - `public.exam_templates` (`title`, `subject`, `chapter_name`, `total_marks`, `description`, `is_archived`)
   - `public.template_questions` (`template_id`, `question_text`, `question_type` = `'mcq'`, `options` as `jsonb` array of 4 strings, `correct_answer` as full text of correct option, `marks` = `1.00`, `explanation`)
2. **Question & LaTeX Rules:**
   - Each full MCQ set must contain **50 complete questions** (no skipping).
   - Write all questions, options, and 1–2 line explanations in clean Bengali (HSC Board / Admission standard), without board/year tags like `[ঢা. বো. ১৯]`.
   - Use inline LaTeX `$formula$` for math, physics, and chemistry expressions.
   - **Never** use `&` inside LaTeX (use `\quad` instead, e.g. `$\begin{bmatrix} 1 \quad 2 \\ 3 \quad 4 \end{bmatrix}$`).
   - **Never** use unescaped `'` inside SQL strings (use `\prime` in LaTeX like `$f^\prime(x)$`).
3. **Always Back Up New Sets to GitHub:**
   - Whenever you generate a new question set and run it in Supabase, **also save its `.sql` file** in `supabase/question-bank-backup/sets/` and **push to GitHub (`main`)** so the repository backup always stays 100% in sync with Supabase.
