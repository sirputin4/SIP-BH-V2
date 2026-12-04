-- SIP-BH V2: PBH accreditation grade and validity period
-- Run this once in Supabase SQL Editor before deploying the updated frontend.
-- Existing accreditation_year is preserved as the starting year.

alter table public.obhs
  add column if not exists accreditation_grade text,
  add column if not exists accreditation_valid_until_year integer;

-- Restrict new grade values to A, B, or C (NULL remains valid for
-- organizations that are not accredited or whose data has not been entered).
do $$
begin
  if not exists (
    select 1 from pg_constraint
    where conname = 'obhs_accreditation_grade_check'
      and conrelid = 'public.obhs'::regclass
  ) then
    alter table public.obhs
      add constraint obhs_accreditation_grade_check
      check (accreditation_grade is null or accreditation_grade in ('A','B','C'));
  end if;
end $$;

-- Intentionally do not invent or backfill grades / expiry years.
-- Admin Kanwil should enter these values from each PBH's official accreditation document.
