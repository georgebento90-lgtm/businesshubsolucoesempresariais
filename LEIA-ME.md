# Site BusinessHub: como colocar no ar (grátis)

Pacote: `index.html` (site) + pasta `assets/` (logo e foto) + `supabase.sql` (banco de contatos).

## 1. Criar o banco no Supabase (5 min)
1. Entre em supabase.com > **New project** (plano Free). Guarde a senha do banco.
2. Menu **SQL Editor** > New query > cole o conteúdo de `supabase.sql` > **Run**.
3. Menu **Project Settings > API**: copie a **Project URL** e a chave **anon / publishable**.
   (A chave anon é pública por design. A segurança está na regra do banco: o público só consegue *inserir*, nunca *ler*.)
4. Seus contatos aparecem em **Table Editor > leads**.

## 2. Preencher o site
O WhatsApp e o e-mail já estão preenchidos. Falta só o Supabase: abra `index.html` em um editor de texto, procure por `CONFIGURAÇÃO` e preencha:
- `SUPABASE_URL` e `SUPABASE_ANON_KEY`: do passo 1

Enquanto o WhatsApp estiver vazio, o botão flutuante some. Se o Supabase estiver vazio e o WhatsApp preenchido, o formulário abre o WhatsApp.

## 3. Hospedar o site (grátis)
O Supabase Free não hospeda site, então use um destes (todos gratuitos):
- **Cloudflare Pages** ou **Netlify**: arraste a pasta inteira na tela "Deploy".
- **GitHub Pages**: suba os arquivos em um repositório e ative Pages.
Depois, se tiver domínio próprio (ex.: businesshub.com.br), aponte nas configurações de domínio da hospedagem.

## Cuidados
- Os contatos têm nome, telefone e e-mail. Como são dados pessoais, mantenha o acesso ao painel do Supabase só com você (ative verificação em duas etapas) e adicione uma política de privacidade simples no site assim que puder (LGPD).
- O Supabase Free pausa projetos sem uso por cerca de 1 semana: se isso acontecer, o formulário falha. Entre no painel e clique em "Restore". Se isso incomodar, o WhatsApp flutuante continua funcionando como alternativa.
