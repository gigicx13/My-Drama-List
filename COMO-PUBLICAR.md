# Publicação e sincronização

O app usa Supabase para guardar a lista online. Entre com a mesma conta no computador e no celular. A conta só sincroniza os dados depois da configuração abaixo.

## 1. Criar o projeto Supabase

1. Crie um projeto no Supabase.
2. No SQL Editor, execute o conteúdo de `supabase-schema.sql`.
3. Em Project Settings → API, copie a Project URL e a chave publicável (Publishable key; em projetos antigos, a chave `anon`).
4. Cole os valores em `supabase-config.js`, substituindo os campos vazios.

A chave publicável pode ficar no navegador: o acesso às listas é protegido pela política de segurança do banco, que restringe cada conta aos próprios dados. Nunca coloque a chave `service_role` no arquivo do app.

## 2. Publicar no Vercel

Importe o repositório `My-Drama-List` no Vercel e mantenha a raiz do projeto como raiz do repositório. O `index.html` é a página inicial. Deixe `index.html`, `supabase-config.js` e `supabase-schema.sql` juntos na raiz.

Se editar `supabase-config.js` depois de conectar o repositório, faça commit e envie a atualização ao GitHub para que o Vercel publique os novos valores.

## 3. Usar

Abra o site, toque no ícone de nuvem, crie uma conta com e-mail e senha e confirme o e-mail se o Supabase solicitar. Depois entre com essa mesma conta no PC e no celular. A lista deste primeiro navegador será enviada na primeira conexão; nos próximos aparelhos, a lista da nuvem será carregada.

Capas são reduzidas no navegador antes de serem guardadas. Alterações sincronizam em tempo real quando os dois aparelhos estão conectados.

