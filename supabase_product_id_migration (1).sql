-- Run this once in Supabase SQL Editor before deploying the updated Python file.
-- Adds a separate user-facing Product ID without changing the numeric primary key.
ALTER TABLE public.products
ADD COLUMN IF NOT EXISTS product_code TEXT;

CREATE UNIQUE INDEX IF NOT EXISTS products_product_code_unique
ON public.products (product_code)
WHERE product_code IS NOT NULL;
