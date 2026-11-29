# LabReserve

**Sistema de Gestão de Reservas de Laboratórios e Equipamentos**

Projeto académico individual desenvolvido no âmbito da unidade curricular de Introdução à Engenharia de Software Industrial, da Escola Superior Aveiro Norte, Universidade de Aveiro.

## 1. Descrição do Projeto

O LabReserve é um sistema destinado à gestão de reservas de laboratórios e equipamentos associados a projetos industriais.

O objetivo é facilitar a organização dos recursos disponíveis, permitindo gerir utilizadores, projetos, reservas e incidentes.

## 2. Tecnologias Utilizadas

- PostgreSQL 18 — Sistema de gestão de base de dados
- pgAdmin 4 — Administração da base de dados
- Visual Studio Code — Desenvolvimento e organização do código SQL
- draw.io — Modelação dos diagramas UML
- Git e GitHub — Controlo de versões

## 3. Estrutura da Base de Dados

A base de dados é composta por seis tabelas:

- `utilizador` — Gestão dos utilizadores do sistema
- `recurso` — Gestão de laboratórios e equipamentos
- `projeto` — Registo dos projetos industriais
- `reserva` — Gestão das reservas
- `reservarecurso` — Associação de recursos a reservas
- `incidente` — Registo de problemas nos recursos


## 4. Funcionalidades Desenvolvidas

- Criação de uma base de dados relacional com seis tabelas.
- Inserção de dados de exemplo.
- Implementação de dez consultas SQL.
- Associação de reservas a utilizadores, projetos e recursos.
- Implementação de dois triggers para validação de reservas.
- Implementação de três procedimentos armazenados:
  - Criar reservas.
  - Cancelar reservas.
  - Registar incidentes.
- Prevenção de reservas com horários sobrepostos.
- Validação de datas e utilizadores ativos.
- Rejeição de reservas de recursos indisponíveis.
- Criação da VIEW `vw_reservas_afetadas` para identificar reservas associadas a recursos indisponíveis.
- Realização de testes de integridade e concorrência.


## 5. Ficheiros SQL

- `01_criar_tabelas.sql` — Estrutura da base de dados
- `02_inserir_dados.sql` — Dados iniciais de exemplo
- `03_consultas.sql` — Dez consultas SQL
- `04_funcoes_triggers.sql` — Funções e triggers
- `05_procedimentos.sql` — Três procedimentos armazenados
- `06_testes.sql` — Consultas e documentação dos testes
- `07_vistas.sql` — Vista de reservas afetadas por recursos indisponíveis


## 6. Estado do Desenvolvimento

A estrutura principal da base de dados foi implementada
e reconstruída com sucesso numa base independente de testes.

Foram realizados testes de:
- Criação e cancelamento de reservas.
- Prevenção de conflitos de horários.
- Validação de datas e utilizadores.
- Rejeição de recursos indisponíveis.
- Alteração e reativação de reservas.
- Bloqueios em operações simultâneas.
- Identificação de reservas afetadas por manutenção.

A VIEW `vw_reservas_afetadas` foi instalada e testada
nas bases `labreserve` e `labreserve_teste`.

A base de dados encontra-se em fase de validação final,
incluindo a revisão de casos adicionais de integridade
e a preparação da documentação de entrega.

## 7. Entrega

**Data prevista:** 14 de dezembro de 2026.



## 8. Validacao e Copias de Seguranca

### Reconstrucao da base de dados

Foi criada uma base independente,
`labreserve_validacao`, para verificar
a reproducibilidade dos scripts SQL.

A reconstrucao foi realizada com sucesso,
incluindo:
- 6 tabelas;
- 73 registos iniciais;
- 2 triggers;
- 3 procedimentos armazenados;
- 1 VIEW.

Foram executadas as dez consultas SQL
e os testes de validacao sem erros.

### Backup e restauro

Foi criado um backup da base original
no formato Custom do PostgreSQL:

`labreserve_backup_validado_2026-11-29.backup`

O backup foi restaurado numa nova base
chamada `labreserve_restauro`.

Foram verificadas as quantidades de
registos e a existencia dos triggers,
procedimentos e VIEW.

O teste de restauro foi concluido
com sucesso.
