# Aula 01 — Fundamentos de Git e Docker

## O que aprendi

- Git

Aprendi a utilizar branches e trabalhar nelas.
Aprendi a fazer commits menores e manter organizado. 
Aprendi a trabalhar em feature branches em vez da main.

- Docker

Aprendi a diferença entre imagem e container.
Aprendi a utilizar .gitignore pro git não enviar para o github.
Aprendi a utilizar o dockerfile para gerar uma imagem.

## Comandos Git praticados

- git add 
- git commit 
- git branch
- git init

## Comandos Docker praticados

- docker build
- docker run
- docker ps

## Como executar este container

```bash
cd aula-01/app
docker build -t portfolio-aula01:1.0 .
docker run -d -p 3000:3000 portfolio-aula01:1.0
curl http://localhost:3000