create table public.staff_access_requests (
 user_id uuid primary key references auth.users(id) on delete cascade,
 display_name text not null check (length(trim(display_name)) between 1 and 120),
 email text check (email is null or length(email)<=200),
 phone text check (phone is null or length(phone)<=40),
 decision text not null default 'pending' check (decision in ('pending','declined','approved','revoked')),
 created_at timestamptz not null default now()
);
alter table public.staff_access_requests enable row level security;
revoke all on public.staff_access_requests from public,anon,authenticated;
grant select,insert on public.staff_access_requests to authenticated;
grant update(decision) on public.staff_access_requests to authenticated;
create function snf_private.is_snf_admin() returns boolean language sql stable security definer set search_path = '' as $$ select exists(select 1 from public.staff_members where user_id=(select auth.uid()) and role='admin') $$;
revoke all on function snf_private.is_snf_admin() from public,anon;
grant execute on function snf_private.is_snf_admin() to authenticated;
create policy "Read own request or admin" on public.staff_access_requests for select to authenticated using (user_id=(select auth.uid()) or (select snf_private.is_snf_admin()));
create policy "Request own pending account" on public.staff_access_requests for insert to authenticated with check (user_id=(select auth.uid()) and decision='pending' and (email is not null or phone is not null));
create policy "Admin decides access requests" on public.staff_access_requests for update to authenticated using ((select snf_private.is_snf_admin())) with check ((select snf_private.is_snf_admin()));
create policy "Admins read staff roster" on public.staff_members for select to authenticated using ((select snf_private.is_snf_admin()));
grant insert,delete on public.staff_members to authenticated;
create policy "Admins approve requested staff only" on public.staff_members for insert to authenticated with check ((select snf_private.is_snf_admin()) and role='staff' and exists(select 1 from public.staff_access_requests r where r.user_id=staff_members.user_id));
create policy "Admins revoke staff only" on public.staff_members for delete to authenticated using ((select snf_private.is_snf_admin()) and role='staff');

create function snf_private.bind_staff_request_identity() returns trigger language plpgsql security definer set search_path='' as $$
declare u auth.users%rowtype;
begin
 if new.user_id is distinct from (select auth.uid()) then raise exception 'Account mismatch'; end if;
 select * into u from auth.users where id=new.user_id;
 if not found then raise exception 'Account not found'; end if;
 if u.email_confirmed_at is null and u.phone_confirmed_at is null then raise exception 'Verify your email or phone first'; end if;
 new.email:=case when u.email_confirmed_at is not null then u.email else null end;
 new.phone:=case when u.phone_confirmed_at is not null then u.phone else new.phone end;
 new.decision:='pending';
 new.created_at:=now();
 return new;
end $$;
revoke all on function snf_private.bind_staff_request_identity() from public,anon,authenticated;
create trigger bind_staff_request_identity before insert on public.staff_access_requests for each row execute function snf_private.bind_staff_request_identity();