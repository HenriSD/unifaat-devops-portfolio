# Análise do Uso de IA — Aula 02 TF

## Prompt Utilizado

"Crie um docker-compose.yml para uma aplicação Node.js 20 com Express que usa PostgreSQL 15 como banco de dados e Redis 7 como cache. A API roda na porta 3000. O PostgreSQL precisa de volume nomeado para persistência. Todos os serviços devem estar na mesma rede bridge customizada. Use variáveis de ambiente com interpolação de arquivo .env. Adicione healthchecks, depends_on com condition, e restart policy unless-stopped."

## Output Original do Kiro

# docker-compose.yml

services:
  api:
    image: node:20-alpine
    working_dir: /app
    volumes:
      - ./:/app
      - /app/node_modules
    command: npm start
    ports:
      - "${API_PORT:-3000}:3000"
    environment:
      NODE_ENV: ${NODE_ENV:-production}
      PORT: 3000
      DATABASE_URL: postgresql://${POSTGRES_USER}:${POSTGRES_PASSWORD}@postgres:5432/${POSTGRES_DB}
      REDIS_URL: redis://redis:6379
    depends_on:
      postgres:
        condition: service_healthy
      redis:
        condition: service_healthy
    networks:
      - app-network
    restart: unless-stopped
    healthcheck:
      test: ["CMD-SHELL", "wget --no-verbose --tries=1 --spider http://localhost:3000/health || exit 1"]
      interval: 10s
      timeout: 5s
      retries: 5
      start_period: 15s

  postgres:
    image: postgres:15-alpine
    environment:
      POSTGRES_DB: ${POSTGRES_DB}
      POSTGRES_USER: ${POSTGRES_USER}
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD}
    volumes:
      - postgres_data:/var/lib/postgresql/data
    networks:
      - app-network
    restart: unless-stopped
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U ${POSTGRES_USER} -d ${POSTGRES_DB}"]
      interval: 10s
      timeout: 5s
      retries: 5
      start_period: 10s

  redis:
    image: redis:7-alpine
    networks:
      - app-network
    restart: unless-stopped
    healthcheck:
      test: ["CMD", "redis-cli", "ping"]
      interval: 10s
      timeout: 5s
      retries: 5
      start_period: 5s

volumes:
  postgres_data:

networks:
  app-network:
    driver: bridge


## Alterações que Fiz Manualmente

| O que mudei | Por quê |
|------------|---------|
| Substituí `image: node:20-alpine` por `build: context: .` | O requisito era construir a API a partir do `Dockerfile` local, e não puxar uma imagem pronta do Node. |
| Adicionei comentários explicativos em todas as seções | Para documentar o código e facilitar a manutenção e leitura da equipe. |
| Adicionei `container_name` para os serviços | Facilita a identificação dos containers rodando no terminal (`docker ps`). |

## O que o Kiro Acertou

- Entendeu perfeitamente a complexidade de encadeamento com depends_on e condition: service_healthy.

- Configurou corretamente os comandos de healthcheck específicos para cada tecnologia (pg_isready para o Postgres e redis-cli ping para o Redis).

- Usou a interpolação de variáveis de ambiente (.env) de forma limpa e sem expor dados sensíveis.

## O que o Kiro Errou ou Omitiu

- Utilizou a diretiva image: node:20-alpine no serviço da API em vez de estruturar o bloco build para apontar para o Dockerfile local.

- Omitiu comentários explicativos no código gerado.

## Minha Avaliação

- **Tempo economizado usando IA:** 25 Minutos. 
- **Tempo gasto validando/corrigindo:** 15 minutos. 
- **Nota para o output da IA (1-10):** 9
- **Usaria novamente para este tipo de tarefa?** Sim, porque a IA estruturou rapidamente a base complexa , exigindo apenas ajustes finos de contexto.