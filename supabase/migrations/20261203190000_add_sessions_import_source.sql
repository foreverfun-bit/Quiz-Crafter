-- Lets Past Sessions tell apart the different ways a "built" session's
-- content actually got here: drafted by hand in Quiz Crafter (null),
-- backfilled from the host's TrivNow history, or brought in some other
-- manual way (pasted in, duplicated from an old file, etc). source_type
-- already separates CSV-imported from built-in-app, but both of the
-- latter two are "built" -- this is a finer-grained provenance tag on
-- top of that, not a replacement for it.
alter table public.sessions add column if not exists import_source text;
