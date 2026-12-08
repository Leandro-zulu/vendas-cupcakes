# Vendas Cupcakes 🧁

Loja virtual responsiva de cupcakes com catálogo em JSON, filtros, carrinho, checkout e painel administrativo.

## Arquivos
- `index.html`: vitrine, carrinho e formulário de pedidos.
- `products.json`: catálogo editável (nome, categoria, descrição, preço e foto).
- `config.js`: URL do projeto Supabase e chave pública anon/publishable.
- `admin.html`: painel protegido por autenticação Supabase.
- `supabase.sql`: estrutura da tabela de pedidos e políticas iniciais de RLS.

## Configuração do Supabase
1. Abra o projeto Supabase e entre em **SQL Editor**.
2. Execute todo o conteúdo de `supabase.sql`.
3. Em **Project Settings → API**, copie a Project URL e a chave **anon/public** (ou publishable).
4. Coloque esses dois valores em `config.js`.
5. Em **Authentication → Users**, crie o usuário que usará o painel administrativo.
6. Confira as políticas RLS antes de aceitar pedidos reais. A política de leitura do SQL inicial permite leitura a qualquer usuário autenticado; mantenha contas autenticadas somente para equipe ou restrinja por função/claims.

**Nunca coloque a chave `service_role` ou qualquer segredo privado no navegador, em `config.js), no GitHub ou no código HTML.** A chave pública anon é a apropriada para o frontend, junto com RLS.

## Publicar no GitHub Pages
No GitHub, abra **Settings → Pages**, escolha **Deploy from a branch**, selecione `main` e a pasta `/ (root)), e salve. Depois aguarde a URL do Pages aparecer nessa tela.

## Produtos
Edite `products.json` para alterar o cardápio. Preço deve ser numérico (ex.: `12.50`) e cada produto precisa ter `id`, `name`, `cat`, `desc`, `price`, `img` e `tag`.

## Pagamentos
O checkout atual salva a preferência Pix/cartão no pedido; ele **não captura nem confirma pagamentos**. Para cobrança real, integre um gateway (por exemplo, Mercado Pago) por backend seguro ou Supabase Edge Function. Não confie em valores enviados pelo navegador: recalcule preço e total no servidor antes de criar uma cobrança.
