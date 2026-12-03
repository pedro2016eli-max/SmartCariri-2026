# Relatório de Testes – SmartCariri 2026

## 1. Objetivo

Verificar o funcionamento do protótipo SmartCariri, considerando a geração de dados dos sensores urbanos, o armazenamento das informações e a integridade do banco de dados.

## 2. Ambiente de testes

Os testes foram realizados utilizando o GitHub Actions, permitindo a execução dos códigos em um ambiente computacional na nuvem.

- Sistema operacional: Ubuntu;
- Linguagem de programação: Python;
- Banco de dados: PostgreSQL 16;
- Biblioteca de integração: Psycopg2;
- Data dos testes: 03/12/2026.

## 3. Testes funcionais

| Teste | Descrição | Resultado |
|---|---|---|
| TF01 | Geração de dados de trânsito | Aprovado |
| TF02 | Geração de dados de iluminação | Aprovado |
| TF03 | Geração de dados ambientais | Aprovado |
| TF04 | Execução dos cinco ciclos de coleta | Aprovado |
| TF05 | Criação das tabelas | Aprovado |
| TF06 | Criação dos índices | Aprovado |
| TF07 | Inserção dos dados iniciais | Aprovado |
| TF08 | Execução das nove consultas SQL | Aprovado |
| TF09 | Integração entre Python e PostgreSQL | Aprovado |
| TF10 | Validação da quantidade de registros | Aprovado |

## 4. Testes de integridade

| Teste | Descrição | Resultado |
|---|---|---|
| T01 | Impedir sensores duplicados | Aprovado |
| T02 | Impedir quantidade negativa de veículos | Aprovado |
| T03 | Impedir registros de sensores inexistentes | Aprovado |
| T04 | Impedir status inválido de iluminação | Aprovado |
| T05 | Impedir consumo negativo | Aprovado |
| T06 | Impedir umidade acima de 100% | Aprovado |

## 5. Resultados obtidos

A simulação realizou cinco ciclos de coleta, gerando informações de trânsito, iluminação pública e monitoramento ambiental.

Após a integração com o PostgreSQL, foram contabilizados:

- 3 sensores cadastrados;
- 15 registros inseridos pelo DML;
- 15 registros inseridos automaticamente pelo Python;
- 30 registros de monitoramento armazenados;
- 9 consultas SQL executadas;
- 6 testes de integridade aprovados.

## 6. Evidências das execuções

- [Teste dos sensores urbanos](https://github.com/pedro2016eli-max/SmartCariri-2026/actions/runs/47030479886)
- [Teste do banco de dados](https://github.com/pedro2016eli-max/SmartCariri-2026/actions/runs/47032969628)
- [Teste de integração](https://github.com/pedro2016eli-max/SmartCariri-2026/actions/runs/47033952933)
- [Teste final de integridade](https://github.com/pedro2016eli-max/SmartCariri-2026/actions/runs/47035742190)

## 7. Limitações

Os testes foram realizados em um ambiente temporário na nuvem, utilizando dados simulados. A infraestrutura Proxmox, o servidor MQTT, o firewall, o Grafana e os mecanismos de alta disponibilidade fazem parte da arquitetura proposta e não foram implantados nesta etapa.

## 8. Conclusão

Os resultados demonstraram que o protótipo apresentou funcionamento satisfatório na geração, no armazenamento e na consulta dos dados urbanos. A integração entre Python e PostgreSQL foi realizada com sucesso, e as restrições de integridade impediram a inserção dos dados inválidos testados.
