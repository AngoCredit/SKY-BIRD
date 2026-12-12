-- Busy production databases can build this same index concurrently before applying
-- the migration. IF NOT EXISTS records the change without rebuilding that index.
set local lock_timeout = '2s';

create index if not exists game_rounds_engine_created_at_idx
 on public.game_rounds (created_at desc)
 where server_seed is not null
   and server_seed_hash is not null
   and client_seed is not null
   and nonce is not null
   and status in ('WAITING','COUNTDOWN','RUNNING','CRASHED','SETTLED');
