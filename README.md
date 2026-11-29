# LabReserve

**Sistema de Gestão de Reservas de Laboratórios e Equipamentos Industriais**

Trabalho Prático Individual (E3) da unidade curricular de **Introdução à Engenharia de Software Industrial**, da Escola Superior Aveiro Norte, Universidade de Aveiro.

## Aceder ao protótipo

**[Abrir o LabReserve no navegador](https://wkgama99.github.io/TrabalhoIndividual_IESI/)**

O protótipo foi desenvolvido com HTML, CSS e JavaScript e inclui ecrãs de painel geral, consulta de recursos, nova reserva, lista de reservas, incidentes e administração.

**Nota:** o protótipo é uma demonstração académica, com dados exemplificativos em memória. **Não está ligado ao PostgreSQL**, não possui autenticação real e as alterações efetuadas na interface desaparecem ao atualizar a página.

## Objetivo

Organizar a utilização partilhada de laboratórios e equipamentos industriais, permitindo associar reservas a utilizadores e projetos e identificar situações de indisponibilidade, conflitos de horários e incidentes.

## Tecnologias

- PostgreSQL 18 e pgAdmin 4 — implementação, consultas e administração da base de dados
- SQL e PL/pgSQL — tabelas, validações, procedimentos armazenados, triggers e view
- HTML, CSS e JavaScript — protótipo navegável
- draw.io — diagramas UML
- VS Code, Git e GitHub — desenvolvimento e controlo de versões
- GitHub Pages — publicação do protótipo

## Base de dados

A base de dados contém **6 tabelas**:

| Tabela | Registos na versão final |
| --- | ---: |
| `utilizador` | 20 |
| `recurso` | 20 |
| `projeto` | 20 |
| `reserva` | 20 |
| `reservarecurso` | 24 |
| `incidente` | 20 |
| **Total** | **124** |

A tabela `reservarecurso` implementa a relação muitos-para-muitos entre reservas e recursos.

Foram criadas **10 consultas SQL**, **3 procedimentos armazenados** (`criar_reserva`, `cancelar_reserva`, `registar_incidente`), **2 triggers** e a view `vw_reservas_afetadas`.

Entre as validações implementadas encontram-se a rejeição de intervalos de tempo inválidos, utilizadores inativos, recursos indisponíveis e conflitos de horários. Foram também testadas alterações e reativações de reservas, bem como cenários específicos de concorrência.

## Estrutura do repositório

- `Base de Dados/01_criar_tabelas.sql` — estrutura das tabelas e relações
- `Base de Dados/02_inserir_dados.sql` — 73 registos iniciais
- `Base de Dados/03_consultas.sql` — 10 consultas SQL
- `Base de Dados/04_funcoes_triggers.sql` — funções e triggers
- `Base de Dados/05_procedimentos.sql` — procedimentos armazenados
- `Base de Dados/06_testes.sql` — consultas e documentação dos testes
- `Base de Dados/07_vistas.sql` — view `vw_reservas_afetadas`
- `Base de Dados/08_completar_dados.sql` — complemento de demonstração até 124 registos
- `docs/` — protótipo publicado no GitHub Pages
- `Diagrama De Classes.drawio` e `LabReserve_Casos_de_Uso_Vertical.drawio` — ficheiros editáveis dos diagramas
- `ImagemDigaramaUML.png` e `UseCases.png` — imagens dos diagramas

### Reproduzir a base de dados

Numa base PostgreSQL **nova e vazia**, executar pela ordem:

1. `01_criar_tabelas.sql`
2. `02_inserir_dados.sql`
3. `04_funcoes_triggers.sql`
4. `05_procedimentos.sql`
5. `07_vistas.sql`
6. `08_completar_dados.sql`

Depois, executar `03_consultas.sql` e as verificações de `06_testes.sql` para consultar e validar o resultado. O script `08` pressupõe os dados iniciais e foi previamente testado numa base independente; não deve ser executado indiscriminadamente em bases com outros dados.

## Testes, backup e restauro

A base `labreserve_validacao` foi utilizada para verificar a reconstrução e a inserção complementar de dados. Na base original `labreserve`, foram também executadas verificações de integridade após a atualização, sem identificação de reservas sem recurso, intervalos inválidos, conflitos de horário ou associações ativas a recursos indisponíveis ou utilizadores inativos.

Foi criado um backup PostgreSQL em formato **Custom** da versão atualizada e restaurado com sucesso na base independente `labreserve_restauro_final`. Foram confirmados os **124 registos**, **2 triggers**, **3 procedimentos** e **1 view**.

Por segurança e organização, os ficheiros `.backup` não são incluídos no repositório Git.

## Limitações e trabalho futuro

A interface é um protótipo ilustrativo e não executa operações sobre a base de dados real. A autenticação, as autorizações por perfil, a validação de datas futuras e a criação de reservas com vários recursos numa única chamada do procedimento permanecem como aspetos a desenvolver ou integrar.

---

**Projeto académico individual · Ano letivo 2026/2027**
