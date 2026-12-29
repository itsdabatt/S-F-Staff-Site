-- User approved tightening; no access grants to tables are added.
create schema if not exists snf_private;
revoke all on schema snf_private from public;
grant usage on schema snf_private to anon, authenticated;
alter function public.is_snf_staff() set schema snf_private;
alter function snf_private.is_snf_staff() security invoker;
revoke execute on function snf_private.is_snf_staff() from public;
grant execute on function snf_private.is_snf_staff() to anon,authenticated;
alter function public.enforce_signup_capacity() set schema snf_private;
revoke execute on function snf_private.enforce_signup_capacity() from public,anon,authenticated;
-- Retain only privileges actually needed by existing policies and operations.
revoke insert,update,delete,truncate,references,trigger on public.staff_members from anon,authenticated;
revoke insert,update,delete,truncate,references,trigger on public.events,public.roles from anon;
revoke delete,truncate,references,trigger on public.events,public.roles from authenticated;
revoke select,update,delete,truncate,references,trigger on public.signups from anon;
revoke update,delete,truncate,references,trigger on public.signups from authenticated;
revoke select,insert,update,delete,truncate,references,trigger on public.event_logs from anon;
revoke delete,truncate,references,trigger on public.event_logs from authenticated;