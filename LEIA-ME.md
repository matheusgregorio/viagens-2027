# Viagens 2027 com a galera

Site de uma página só (`index.html`) com os 7 destinos e a votação sem login.

## Publicar no GitHub Pages
1. Crie o repositório público `viagens-2027` no GitHub.
2. Suba o arquivo `index.html` na raiz do repositório.
3. Em **Settings → Pages**, escolha **Deploy from a branch**, branch `main`, pasta `/ (root)`, e salve.
4. Em 1 ou 2 minutos o site fica em `https://matheusgregorio.github.io/viagens-2027/`.

## Votação
- Os votos ficam no projeto Supabase **viagens-2027** (já criado e configurado).
- Cada aparelho tem um voto: nome + até 3 destinos. Dá pra trocar o voto do mesmo celular.
- O resultado atualiza sozinho a cada 8 segundos.
- A tabela `votes` não é acessível direto pelo site; o site só usa as funções `cast_vote` e `get_votes` (veja `supabase.sql`).
- Para zerar a votação: no Supabase, SQL Editor → `delete from votes;`
- Para apagar o voto de alguém: `delete from votes where name = 'Nome';`

## Editar preços e textos
Tudo fica dentro do `index.html`:
- `const S={...}`: emoji, cor, datas e duração de cada destino.
- `const P={...}`: passagem, hospedagem e passeios.
- `const V={...}`: voos achados por site.
- `const H={...}`: Airbnb escolhido.
- O bloco `<script type="application/json" id="data">` tem nome, país e frase de cada destino.

Obs.: o projeto Supabase gratuito pausa depois de 7 dias sem uso; se a votação parar, entre no painel do Supabase e clique em "Restore".
