DROP POLICY IF EXISTS "Anyone can insert leads" ON public.leads;

CREATE POLICY "Anyone can insert valid leads"
ON public.leads
FOR INSERT
TO public
WITH CHECK (
  char_length(btrim(full_name)) BETWEEN 1 AND 120
  AND char_length(btrim(phone)) BETWEEN 7 AND 25
  AND phone ~ '^[0-9+(). -]{7,25}$'
  AND (email IS NULL OR char_length(email) <= 320)
  AND (address IS NULL OR char_length(address) <= 300)
  AND (message IS NULL OR char_length(message) <= 5000)
  AND action IN (
    'buy'::public.lead_action,
    'rent'::public.lead_action,
    'contact'::public.lead_action,
    'service'::public.lead_action
  )
  AND source IN ('contact_page', 'product_detail')
);