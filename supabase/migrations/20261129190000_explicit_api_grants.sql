/*
# Explicit Data API grants

Supabase is moving to a default where new tables in `public` are not reachable through the
Data API unless privileges are granted explicitly. The earlier migrations relied on the old
automatic grants, so on a new project every request could fail with
"permission denied for table ...".

1. Security
- Starts from no table access for `anon` and `authenticated`, so the result is the same whether
  or not the project applies automatic grants.
- Visitors (`anon`) can read published content and submit an enquiry, nothing else.
- Signed-in users get the table privileges the admin screens use. Row level security still
  limits every write to admins through `is_admin()`.
- `admins` can only be changed by `claim_first_admin()`; signed-in users may read their own row.
*/

GRANT USAGE ON SCHEMA public TO anon, authenticated, service_role;

REVOKE ALL ON
  public.admins,
  public.site_content,
  public.categories,
  public.projects,
  public.project_images,
  public.service_tiers,
  public.equipment,
  public.enquiries
FROM anon, authenticated;

-- Public site
GRANT SELECT ON
  public.site_content,
  public.categories,
  public.projects,
  public.project_images,
  public.service_tiers,
  public.equipment
TO anon, authenticated;

GRANT INSERT ON public.enquiries TO anon, authenticated;

-- Admin screens
GRANT INSERT, UPDATE, DELETE ON
  public.site_content,
  public.categories,
  public.projects,
  public.project_images,
  public.service_tiers,
  public.equipment
TO authenticated;

GRANT SELECT, DELETE ON public.enquiries TO authenticated;
GRANT SELECT ON public.admins TO authenticated;

-- Server-side access
GRANT SELECT, INSERT, UPDATE, DELETE ON
  public.admins,
  public.site_content,
  public.categories,
  public.projects,
  public.project_images,
  public.service_tiers,
  public.equipment,
  public.enquiries
TO service_role;
