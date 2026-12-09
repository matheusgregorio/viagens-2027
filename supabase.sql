-- Votação das viagens 2027: um voto por aparelho (id secreto), sem login.
create table if not exists public.votes (
  voter uuid primary key,
  name text not null default '',
  picks text[] not null default '{}',
  updated_at timestamptz not null default now()
);
alter table public.votes enable row level security;
-- Ninguém acessa a tabela direto; só pelas funções abaixo.
revoke all on public.votes from anon, authenticated;

create or replace function public.cast_vote(p_voter uuid, p_name text, p_picks text[])
returns void language plpgsql security definer set search_path = public as $$
declare
  ok text[] := array['lapaz','atacama','cusco','bariloche','ushuaia','guatemala','espanha'];
  clean text[];
begin
  select coalesce(array_agg(distinct x), '{}') into clean
    from unnest(coalesce(p_picks,'{}')) x where x = any(ok);
  if array_length(clean,1) > 3 then raise exception 'max 3'; end if;
  insert into votes(voter, name, picks, updated_at)
  values (p_voter, left(trim(coalesce(p_name,'')),30), clean, now())
  on conflict (voter) do update
    set name = excluded.name, picks = excluded.picks, updated_at = now();
end $$;

create or replace function public.get_votes(p_voter uuid)
returns table(name text, picks text[], mine boolean)
language sql security definer set search_path = public stable as $$
  select v.name, v.picks, v.voter = p_voter
  from votes v where cardinality(v.picks) > 0
  order by v.updated_at;
$$;

revoke all on function public.cast_vote(uuid,text,text[]) from public;
revoke all on function public.get_votes(uuid) from public;
grant execute on function public.cast_vote(uuid,text,text[]) to anon;
grant execute on function public.get_votes(uuid) to anon;
