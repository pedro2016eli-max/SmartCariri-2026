# Infraestrutura de Virtualização – SmartCariri

## 1. Ambiente de virtualização

Para a infraestrutura do SmartCariri, foi escolhido o Proxmox VE como plataforma de virtualização, permitindo a criação e o gerenciamento de máquinas virtuais em servidores físicos.

O ambiente será organizado em uma nuvem privada, possibilitando maior controle sobre os recursos computacionais e os dados coletados pelos sensores urbanos.

## 2. Servidores físicos

A infraestrutura proposta será composta inicialmente por três servidores físicos, com as seguintes configurações estimadas para cada servidor:

- Processador de 8 núcleos;
- 32 GB de memória RAM;
- SSD de 1 TB;
- Conexão de rede de 1 Gbps;
- Proxmox VE.

## 3. Máquinas virtuais

| Máquina virtual | Serviço | vCPU | RAM | Armazenamento |
|---|---|---|---|---|
| VM01 | Servidor MQTT | 2 | 2 GB | 30 GB |
| VM02 | Processamento de trânsito | 4 | 4 GB | 50 GB |
| VM03 | Processamento de iluminação | 2 | 4 GB | 50 GB |
| VM04 | Processamento ambiental | 2 | 4 GB | 50 GB |
| VM05 | PostgreSQL | 4 | 8 GB | 200 GB |
| VM06 | Grafana | 2 | 4 GB | 30 GB |

As máquinas virtuais utilizarão o Ubuntu Server como sistema operacional.

## 4. Processamento distribuído

Cada área de monitoramento possuirá uma máquina virtual responsável pelo processamento dos seus dados. Essa divisão evita concentrar todas as atividades em um único servidor e permite a expansão individual dos serviços.

## 5. Escalabilidade

A infraestrutura permitirá dois tipos de expansão:

- Horizontal: inclusão de novas máquinas virtuais ou servidores físicos.
- Vertical: aumento da capacidade de memória, processamento e armazenamento das máquinas existentes.

## 6. Disponibilidade

Os servidores físicos serão organizados em um cluster Proxmox. Com armazenamento adequado, redundância de rede e configuração de alta disponibilidade, será possível reiniciar máquinas virtuais em outros servidores em caso de falha.

## 7. Justificativa

A utilização da virtualização permite aproveitar melhor os recursos computacionais, separar os serviços, facilitar a manutenção e reduzir a necessidade de equipamentos físicos exclusivos para cada aplicação.

As configurações apresentadas são estimativas iniciais e deverão ser ajustadas conforme o volume de dados e a quantidade de sensores utilizados.
