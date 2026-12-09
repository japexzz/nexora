# NEXORA
Loja estática com checkout externo Kiwify. Sem dependências de build.
1. Envie todos os arquivos deste diretório para um repositório novo no GitHub.
2. Cloudflare Workers: conecte o repositório; comando de build vazio; deploy `npx wrangler deploy`. Alternativamente Pages: sem build, saída `public`.
3. Crie um projeto Supabase separado. Execute setup.sql no SQL Editor uma vez. Crie seu usuário em Authentication > Users e execute a instrução comentada no final do SQL com seu email. Saia e entre novamente após atribuir a função.
4. Edite public/config.js com a URL do projeto e chave publishable (ou anon legada). Nunca use service_role ou secret key.
5. Publique novamente. Clique Painel e entre com o usuário criado. Cadastre produtos com links reais https://pay.kiwify.com.br/... obtidos na Kiwify. Capas são URLs HTTPS públicas; não há upload de arquivos nesta versão.
6. Configure a entrega do produto na própria Kiwify. Teste o checkout antes de divulgar. Sem webhook ou sincronização de vendas nesta versão.
Sem configuração, o catálogo é demonstrativo e não permite compras. Favoritos são locais ao navegador. O painel usa sessão em memória. Não há rastreamento nem contadores fictícios.
