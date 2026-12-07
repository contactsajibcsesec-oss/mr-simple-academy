-- v2.2-migration.sql: Tuition Fee / Payment Tracker for Admin Panel

CREATE TABLE IF NOT EXISTS public.tuition_payments (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id uuid NOT NULL REFERENCES public.students(id) ON DELETE CASCADE,
  amount numeric(10, 2) NOT NULL CHECK (amount > 0),
  payment_month text NOT NULL,
  paid_date date NOT NULL DEFAULT CURRENT_DATE,
  payment_method text NOT NULL DEFAULT 'Cash',
  note text,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_tuition_payments_student_month
  ON public.tuition_payments(student_id, payment_month);

ALTER TABLE public.tuition_payments ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Admin full access on tuition_payments" ON public.tuition_payments;
CREATE POLICY "Admin full access on tuition_payments"
  ON public.tuition_payments
  FOR ALL
  TO authenticated
  USING (public.is_academy_admin())
  WITH CHECK (public.is_academy_admin());

-- 1. List all tuition payments (Admin)
CREATE OR REPLACE FUNCTION public.admin_list_tuition_payments()
RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = ''
AS $$
BEGIN
  IF NOT public.is_academy_admin() THEN RAISE EXCEPTION 'Not authorized'; END IF;
  RETURN coalesce((
    SELECT jsonb_agg(jsonb_build_object(
      'id', tp.id,
      'student_id', tp.student_id,
      'student_name', s.name,
      'class_name', s.class_name,
      'amount', tp.amount,
      'payment_month', tp.payment_month,
      'paid_date', tp.paid_date,
      'payment_method', tp.payment_method,
      'note', tp.note,
      'created_at', tp.created_at
    ) ORDER BY tp.paid_date DESC, tp.created_at DESC)
    FROM public.tuition_payments tp
    JOIN public.students s ON s.id = tp.student_id
  ), '[]'::jsonb);
END $$;

-- 2. Add a tuition payment (Admin)
CREATE OR REPLACE FUNCTION public.admin_add_tuition_payment(
  p_student_id uuid,
  p_amount numeric,
  p_payment_month text,
  p_paid_date date DEFAULT CURRENT_DATE,
  p_payment_method text DEFAULT 'Cash',
  p_note text DEFAULT NULL
)
RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = ''
AS $$
DECLARE pid uuid;
BEGIN
  IF NOT public.is_academy_admin() THEN RAISE EXCEPTION 'Not authorized'; END IF;
  IF p_student_id IS NULL OR p_amount IS NULL OR p_amount <= 0 OR trim(coalesce(p_payment_month, '')) = '' THEN
    RAISE EXCEPTION 'Student, valid amount, and month are required';
  END IF;

  INSERT INTO public.tuition_payments(student_id, amount, payment_month, paid_date, payment_method, note)
  VALUES (
    p_student_id,
    p_amount,
    trim(p_payment_month),
    coalesce(p_paid_date, CURRENT_DATE),
    coalesce(nullif(trim(p_payment_method), ''), 'Cash'),
    nullif(trim(coalesce(p_note, '')), '')
  )
  RETURNING id INTO pid;

  RETURN jsonb_build_object('success', true, 'id', pid);
END $$;

-- 3. Delete a tuition payment (Admin)
CREATE OR REPLACE FUNCTION public.admin_delete_tuition_payment(p_payment_id uuid)
RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = ''
AS $$
BEGIN
  IF NOT public.is_academy_admin() THEN RAISE EXCEPTION 'Not authorized'; END IF;
  DELETE FROM public.tuition_payments WHERE id = p_payment_id;
  RETURN jsonb_build_object('success', true);
END $$;

GRANT EXECUTE ON FUNCTION public.admin_list_tuition_payments() TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_add_tuition_payment(uuid, numeric, text, date, text, text) TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_delete_tuition_payment(uuid) TO authenticated;

NOTIFY pgrst, 'reload schema';
