create table snf_private.head_admin_allowlist (email text primary key check (email=lower(email)));
revoke all on snf_private.head_admin_allowlist from public,anon,authenticated;
create function snf_private.bootstrap_head_admin() returns trigger language plpgsql security definer set search_path='' as $$
begin
 if new.user_id is distinct from (select auth.uid()) then return new; end if;
 if exists(select 1 from auth.users u join snf_private.head_admin_allowlist a on a.email=lower(u.email) where u.id=new.user_id and u.email_confirmed_at is not null and lower(new.email)=a.email) then
 insert into public.staff_members(user_id,display_name,role) values(new.user_id,new.display_name,'admin') on conflict(user_id) do nothing;
 update public.staff_access_requests set decision='approved' where user_id=new.user_id;
 end if;
 return new;
end $$;
revoke all on function snf_private.bootstrap_head_admin() from public,anon,authenticated;
create trigger bootstrap_head_admin after insert on public.staff_access_requests for each row execute function snf_private.bootstrap_head_admin();