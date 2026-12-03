# Política de Segurança – SmartCariri

## 1. Objetivo

Proteger os dados coletados pelos sensores urbanos e garantir a segurança da infraestrutura virtualizada, evitando acessos indevidos, perda de informações e interrupções dos serviços.

## 2. Segurança da rede

A infraestrutura contará com um firewall responsável pelo controle do tráfego de rede. As máquinas virtuais serão organizadas em redes separadas, permitindo maior isolamento entre os serviços.

O banco de dados não deverá ficar exposto diretamente à internet.

## 3. Criptografia

A comunicação entre os sensores e os servidores deverá utilizar o protocolo MQTT com TLS, protegendo as informações durante a transmissão.

As cópias de segurança também deverão ser criptografadas.

## 4. Autenticação e controle de acesso

Cada usuário deverá possuir credenciais individuais e permissões de acordo com sua função.

Os sensores deverão possuir identificação e credenciais próprias. O acesso administrativo ao Proxmox deverá utilizar autenticação de dois fatores.

## 5. Segurança do banco de dados

A aplicação deverá utilizar um usuário específico do PostgreSQL, com permissões limitadas.

As credenciais deverão ser armazenadas de forma segura e não poderão ser publicadas no repositório.

As consultas realizadas pelo Python deverão utilizar parâmetros para reduzir o risco de injeção de SQL.

## 6. Política de backup

| Procedimento | Frequência |
|---|---|
| Backup do banco de dados | Diária |
| Backup das máquinas virtuais | Semanal |
| Teste de recuperação dos backups | Mensal |
| Verificação dos registros de segurança | Diária |
| Revisão das permissões | Mensal |

## 7. Monitoramento

A infraestrutura deverá monitorar o consumo de recursos, as tentativas de acesso, as falhas nos servidores e a disponibilidade dos serviços.

## 8. Proteção de dados

Caso o sistema utilize informações pessoais, seu tratamento deverá respeitar os requisitos da Lei Geral de Proteção de Dados (LGPD).

## 9. Conclusão

As medidas propostas buscam garantir a confidencialidade, a integridade e a disponibilidade dos dados do SmartCariri, contribuindo para o funcionamento seguro da infraestrutura urbana.
