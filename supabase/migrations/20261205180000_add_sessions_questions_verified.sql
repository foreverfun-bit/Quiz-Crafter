-- Lets a host mark a session's question content as manually spot-checked --
-- several of the Drive-backfilled imports (Canva/Crowdpurr/TrivNow) had
-- low-confidence or guessed answers flagged during import, and this gives
-- the host a durable way to record "yes, I reviewed this one" per session
-- instead of just remembering which ones still need a look.
alter table public.sessions add column if not exists questions_verified boolean not null default false;
