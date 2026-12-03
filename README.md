# SmartCariri 2026

![Sensores](https://github.com/pedro2016eli-max/SmartCariri-2026/actions/workflows/teste-sensores.yml/badge.svg)
![PostgreSQL](https://github.com/pedro2016eli-max/SmartCariri-2026/actions/workflows/teste-banco.yml/badge.svg)

## Sobre o projeto

O SmartCariri é um projeto acadêmico desenvolvido na disciplina de Sistemas Operacionais, em articulação com Projeto Integrador.

A proposta consiste na criação de uma arquitetura de virtualização e computação em nuvem para o monitoramento de sensores urbanos em Juazeiro do Norte - CE.

O projeto aborda três áreas:

- Monitoramento do trânsito;
- Iluminação pública;
- Monitoramento ambiental.

## Objetivo

Propor uma infraestrutura capaz de receber, processar e armazenar dados urbanos, considerando a escalabilidade, a distribuição do processamento e a segurança das informações.

## Tecnologias

### Utilizadas no protótipo

- Python
- PostgreSQL 16
- Psycopg2
- GitHub Actions
- Draw.io
- Git e GitHub

### Previstas na arquitetura

- Proxmox VE
- Ubuntu Server
- MQTT
- Grafana
- Firewall
- TLS

## Arquitetura

A infraestrutura proposta utiliza uma nuvem privada com três servidores físicos e seis máquinas virtuais.

| Máquina virtual | Serviço |
|---|---|
| VM01 | Servidor MQTT |
| VM02 | Processamento de trânsito |
| VM03 | Processamento de iluminação |
| VM04 | Processamento ambiental |
| VM05 | Banco de dados PostgreSQL |
| VM06 | Painel Grafana |

A divisão dos serviços permite distribuir o processamento e ampliar os recursos conforme a demanda.

## Estrutura do repositório

| Pasta | Conteúdo |
|---|---|
| 01-Requisitos | Levantamento de requisitos |
| 02-Arquitetura | Diagrama da infraestrutura |
| 03-Virtualizacao | Planejamento dos servidores |
| 04-Sensores | Simulação em Python |
| 05-Banco-de-Dados | Scripts SQL e integração |
| 06-Seguranca | Política de segurança |
| 07-Testes | Testes, relatórios e evidências |
| 08-Documentacao | Documentação final |
| .github/workflows | Automações de testes |

## Funcionamento do protótipo

O simulador Python gera dados fictícios dos três tipos de sensores. Essas informações são armazenadas no PostgreSQL, permitindo a realização de consultas e testes de integridade.

## Resultados

Os testes foram realizados utilizando o GitHub Actions.

| Indicador | Resultado |
|---|---:|
| Sensores cadastrados | 3 |
| Tabelas criadas | 4 |
| Registros inseridos pelo SQL | 15 |
| Registros inseridos pelo Python | 15 |
| Total de registros | 30 |
| Consultas SQL executadas | 9 |
| Testes de integridade aprovados | 6/6 |

## Segurança

A proposta considera:

- Controle de acesso;
- Autenticação de usuários e dispositivos;
- Criptografia;
- Isolamento das redes virtuais;
- Backups periódicos;
- Monitoramento da infraestrutura.

## Evidências e documentação

- [Arquitetura](02-Arquitetura/)
- [Relatório de testes](07-Testes/relatorio-testes.md)
- [Evidências dos testes](07-Testes/Evidencias/)
- [Documentação final](08-Documentacao/)

## Situação do projeto

O protótipo de geração e armazenamento de dados foi desenvolvido e testado com sucesso.

A infraestrutura virtualizada, a comunicação MQTT e o painel Grafana fazem parte da proposta de arquitetura e poderão ser implementados futuramente.

## Informações acadêmicas

Disciplina: Sistemas Operacionais

Projeto: SmartCariri 2026

Ano: 2026
