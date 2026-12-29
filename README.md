# planner

Planner semanal (segunda a domingo) em uma página, com Supabase e GitHub Pages.

## 1. Supabase
1. **SQL Editor**: cole o conteúdo de `supabase.sql` e clique em **Run**.
2. **Authentication > Users > Add user > Create new user**: informe seu e-mail e uma senha, com **Auto Confirm User** marcado.
3. **Authentication > Sign In / Providers**: desligue **Allow new users to sign up**.

## 2. GitHub
1. Crie um repositório chamado `planner`.
2. **Add file > Upload files**: envie `index.html`, `README.md` e `supabase.sql`.
3. **Settings > Pages**: em *Source*, escolha **Deploy from a branch**, branch `main`, pasta `/ (root)`, e salve.
4. Em alguns minutos o site fica em `https://SEU-USUARIO.github.io/planner/`.

## Uso
- Digite e aperte **Enter** para adicionar.
- Marque a caixinha quando fizer; **×** apaga.
- Para mudar uma tarefa de dia, toque em **⇄** ou, no computador, arraste até o outro dia.

A publishable key pode ficar no código. Quem protege os dados é o RLS do `supabase.sql`.
Nunca coloque a secret key (`sb_secret_...`) no repositório.
