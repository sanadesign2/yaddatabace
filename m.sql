create table daily_logs (
  id bigint generated always as identity primary key,
  created_at timestamptz default now(),
  note text,
  fastpay numeric not null default 0,
  quickpay numeric not null default 0,
  cash numeric not null default 0,
  fastpay_debt numeric not null default 0,
  quickpay_debt numeric not null default 0,
  total_assets numeric not null default 0,
  total_debts numeric not null default 0,
  net_balance numeric not null default 0
);

alter table daily_logs enable row level security;

create policy "Allow read write delete" on daily_logs
  for all using (true) with check (true);
