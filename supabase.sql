-- Rode este script UMA vez em: Supabase > SQL Editor > New query > Run
-- Cria a tabela de contatos (leads) do site, com segurança ativada.

create table if not exists public.leads (
  id            uuid primary key default gen_random_uuid(),
  created_at    timestamptz not null default now(),
  nome          text not null check (char_length(nome) between 2 and 120),
  corretora     text check (corretora is null or char_length(corretora) <= 120),
  whatsapp      text not null check (char_length(whatsapp) between 10 and 20),
  email         text check (email is null or char_length(email) <= 160),
  interesse     text check (interesse in (
                  'Combo Parcelas + Emissão','Parcelas',
                  'Acompanhamento de emissão','Ainda não sei')),
  mensagem      text check (mensagem is null or char_length(mensagem) <= 1000),
  consentimento boolean not null check (consentimento = true),
  status        text not null default 'novo'  -- novo | contatado | proposta | fechado | perdido
);

-- Segurança: o público (anon) só pode INSERIR. Ninguém de fora consegue ler a lista.
alter table public.leads enable row level security;

drop policy if exists "anon pode inserir leads" on public.leads;
create policy "anon pode inserir leads"
  on public.leads for insert
  to anon
  with check (consentimento = true and status = 'novo');

revoke all on public.leads from anon;
grant insert on public.leads to anon;

-- Você vê os contatos em: Supabase > Table Editor > leads (logado no painel).
