# Infraestrutura TechNova — Aula 04

Projeto desenvolvido para o TF da Aula 04.

O projeto utiliza Terraform para criar uma infraestrutura AWS com VPC, subnets públicas e privadas, múltiplas Availability Zones, Internet Gateway, Route Tables, Security Groups, IAM e uma instância EC2 executando uma API Node.js.

## Arquitetura

```text
                         INTERNET
                             |
                             v
                    +------------------+
                    | Internet Gateway |
                    +--------+---------+
                             |
                             v
              +-----------------------------+
              |       VPC 10.0.0.0/16       |
              |                             |
              |   AZ-A             AZ-B     |
              |                             |
              | +----------+   +----------+ |
              | | Public A |   | Public B | |
              | |10.0.1/24 |   |10.0.3/24 | |
              | +----+-----+   +----------+ |
              |      |                        |
              |      v                        |
              |   +------+                    |
              |   | EC2  |                    |
              |   | :3000|                    |
              |   +------+                    |
              |                             |
              | +----------+   +----------+ |
              | |Private A |   |Private B | |
              | |10.0.2/24 |   |10.0.4/24 | |
              | +----------+   +----------+ |
              |                             |
              +-----------------------------+
