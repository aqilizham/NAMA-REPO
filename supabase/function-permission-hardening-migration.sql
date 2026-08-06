begin;

create or replace function public.set_updated_at()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  new.updated_at := now();
  return new;
end;
$$;

revoke all on function public.set_updated_at() from public, anon, authenticated;
revoke all on function public.handle_new_user() from public, anon, authenticated;
revoke all on function public.audit_table_changes() from public, anon, authenticated;
revoke all on function public.prevent_profile_privilege_escalation() from public, anon, authenticated;
revoke all on function public.protect_volunteer_sensitive_fields() from public, anon, authenticated;
revoke all on function public.rls_auto_enable() from public, anon, authenticated;

revoke execute on function public.current_role() from public, anon;
revoke execute on function public.current_status() from public, anon;
revoke execute on function public.current_cluster() from public, anon;
revoke execute on function public.current_venue() from public, anon;
revoke execute on function public.current_unit() from public, anon;
revoke execute on function public.is_admin_induk() from public, anon;
revoke execute on function public.is_active_account() from public, anon;
revoke execute on function public.can_access_volunteer(text, text, text, uuid) from public, anon;

grant execute on function public.current_role() to authenticated;
grant execute on function public.current_status() to authenticated;
grant execute on function public.current_cluster() to authenticated;
grant execute on function public.current_venue() to authenticated;
grant execute on function public.current_unit() to authenticated;
grant execute on function public.is_admin_induk() to authenticated;
grant execute on function public.is_active_account() to authenticated;
grant execute on function public.can_access_volunteer(text, text, text, uuid) to authenticated;

commit;
