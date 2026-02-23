# Chatwoot - Docker Compose

Instância de Chatwoot rodando localmente via Docker Compose.

## Iniciando

```bash
docker compose -f ~/personal/docker-composes/chatwoot/docker-compose.yml up
```

A aplicação estará disponível em: **http://localhost:3000**

## Primeira vez

Na primeira vez que acessar, você verá a tela de boas-vindas. Para criar sua conta:

1. Clique em **"Create a new account"** ou similar
2. Preencha com seus dados:
   - **Email**: seu_email@example.com
   - **Password**: sua_senha
   - **Name**: seu nome
3. Clique em **Sign up**

## Confirmando email do usuário

Se você não receber o email de confirmação, execute o script para confirmar manualmente:

```bash
./confirm-email.sh seu_email@example.com
```

Ou manualmente via comando:

```bash
docker compose -f ~/personal/docker-composes/chatwoot/docker-compose.yml exec -T chatwoot bundle exec rails runner "User.find_by(email: 'seu_email@example.com').update(confirmed_at: Time.current)"
```

## Tornando primeiro usuário admin

Se o primeiro usuário não foi criado como admin automaticamente, use o script:

```bash
./make-first-user-admin.sh
```

Ou manualmente:

```bash
docker compose -f ~/personal/docker-composes/chatwoot/docker-compose.yml exec -T chatwoot bundle exec rails runner "au = AccountUser.where(user_id: User.first.id).first; au.update(role: :administrator) if au"
```

## Criando usuário admin via CLI

Se precisar criar um usuário admin via comando:

```bash
docker compose -f ~/personal/docker-composes/chatwoot/docker-compose.yml exec chatwoot bundle exec rake 'chatwoot:create_account[account_name]' 'chatwoot:create_user[email@example.com,Name,password,account_name]'
```

## Parando

```bash
docker compose -f ~/personal/docker-composes/chatwoot/docker-compose.yml down
```

## Limpando dados (remover tudo)

```bash
docker compose -f ~/personal/docker-composes/chatwoot/docker-compose.yml down -v
```

## Configurações

As variáveis de ambiente estão em `.env`. Principais:

- `POSTGRES_HOST`, `POSTGRES_DATABASE`, `POSTGRES_USERNAME`, `POSTGRES_PASSWORD` - Conexão PostgreSQL
- `REDIS_URL` - URL do Redis
- `FRONTEND_URL` - URL para acessar a aplicação
- `DEFAULT_LOCALE` - Idioma padrão (pt_BR = português)
- `SECRET_KEY_BASE` - Chave de segurança da aplicação

## Serviços

- **Chatwoot**: http://localhost:3000
- **PostgreSQL**: localhost:5432 (usuário: chatwoot, senha: chatwoot)
- **Redis**: localhost:6379
