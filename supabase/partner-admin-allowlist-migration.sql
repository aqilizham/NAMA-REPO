begin;

create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  normalized_email text := lower(coalesce(new.email, ''));
  initial_role text := 'Sukarelawan';
  initial_status text := 'Menunggu Kelulusan';
begin
  if normalized_email in (
    'aqilizham2808@gmail.com',
    'adib.yusof@upm.edu.my'
  ) then
    initial_role := 'Admin Induk';
    initial_status := 'Aktif';
  end if;

  insert into public.profiles (id, email, full_name, phone, role, status)
  values (
    new.id,
    new.email,
    coalesce(new.raw_user_meta_data->>'full_name', new.email),
    nullif(regexp_replace(coalesce(new.raw_user_meta_data->>'phone', ''), '[[:space:]-]', '', 'g'), ''),
    initial_role,
    initial_status
  )
  on conflict (id) do update
  set email = excluded.email,
      full_name = coalesce(public.profiles.full_name, excluded.full_name),
      phone = coalesce(public.profiles.phone, excluded.phone),
      role = case
        when normalized_email in ('aqilizham2808@gmail.com', 'adib.yusof@upm.edu.my') then 'Admin Induk'
        else public.profiles.role
      end,
      status = case
        when normalized_email in ('aqilizham2808@gmail.com', 'adib.yusof@upm.edu.my') then 'Aktif'
        else public.profiles.status
      end,
      updated_at = now();

  return new;
end;
$$;

commit;
