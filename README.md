
# SmartCariri – Nuvem Urbana

Projeto desenvolvido para a disciplina de Sistemas Operacionais, com foco em virtualização e computação em nuvem aplicadas ao monitoramento urbano da região do Cariri.

## Objetivo

Propor uma infraestrutura de nuvem urbana capaz de receber, armazenar e processar informações de sensores relacionados ao trânsito, à iluminação pública e às condições ambientais.

## Tecnologias utilizadas

- Python
- PostgreSQL 16
- Ubuntu
- GitHub Actions
- Psycopg2

## Estrutura do projeto

| Pasta | Conteúdo |
|---|---|
| 01-Requisitos | Requisitos do sistema |
| 02-Arquitetura | Arquitetura da infraestrutura |
| 03-Virtualizacao | Proposta de virtualização |
| 04-Sensores | Simulação dos sensores urbanos |
| 05-Banco-de-Dados | Banco de dados e integração |
| 06-Seguranca | Proposta de segurança |
| 07-Testes | Testes e evidências de execução |
| 08-Documentacao | Documentação do projeto |

## Resultados

- Simulação de três tipos de sensores.
- Geração de 15 registros em cinco ciclos.
- Integração com PostgreSQL.
- Criação de quatro tabelas e três índices.
- Desenvolvimento de nove consultas SQL.
- Seis testes de integridade aprovados.
- Testes automatizados pelo GitHub Actions.

## Infraestrutura proposta

A arquitetura prevê o uso de Proxmox VE, MQTT, Grafana, firewall e comunicação protegida por TLS. Essas tecnologias fazem parte da proposta de infraestrutura e não foram implantadas no protótipo.

## Finalidade

Projeto acadêmico de Sistemas Operacionais, desenvolvido em 2026 para aplicar os conhecimentos adquiridos sobre virtualização, computação em nuvem, segurança e gerenciamento de recursos computacionais.
