-- Fix: admin could not delete an application that had a follow-up draft
-- (Book Appointment) created from it -> 409 / Postgres error 23503.
-- Deleting the source application now just clears the link on the follow-up draft.
alter table applications drop constraint if exists applications_source_application_id_fkey;
alter table applications
  add constraint applications_source_application_id_fkey
  foreign key (source_application_id) references applications(id) on delete set null;

-- Diagnostic: any other table still blocking deletes (no cascade / set null)?
-- select conrelid::regclass as table_name, conname, confdeltype
-- from pg_constraint
-- where confrelid = 'applications'::regclass and contype = 'f';
-- confdeltype: a = no action (blocks), c = cascade, n = set null
