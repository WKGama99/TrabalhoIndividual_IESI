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
- `Diagrama De Classes.drawio` — diagrama de classes editável
- `LabReserve_Casos_de_Uso_Vertical.drawio` — diagrama de casos de uso editável
- `LabReserve_Diagrama_ER.drawio` — diagrama entidade-relação editável
- `ImagemDigaramaUML.png`, `UseCases.png` e `LabReserve_Diagrama_ER.png` — exportações PNG dos diagramas (atualizar após alterações aos ficheiros editáveis)

### Reproduzir a base de dados

Numa base PostgreSQL **nova e vazia**, executar pela ordem:

1. `01_criar_tabelas.sql`
2. `02_inserir_dados.sql`
3. `04_funcoes_triggers.sql` — instala as funções e os dois triggers de validação
4. `05_procedimentos.sql` — cria os três procedimentos armazenados
5. `07_vistas.sql` — cria a view de reservas afetadas
6. `08_completar_dados.sql` — acrescenta os dados demonstrativos até atingir 20 reservas e 20 incidentes

Depois, executar `03_consultas.sql` e `06_testes.sql`. O ficheiro de testes inclui consultas de inspeção, registos de testes manuais e um bloco automático que interrompe a execução se detetar intervalos inválidos, sobreposições entre reservas ativas ou recursos indisponíveis associados a reservas ativas. O script `08` pressupõe os dados iniciais e o trigger de conflitos instalado. É transacional e valida as contagens antes de inserir; ainda assim, deve ser executado primeiro numa base de validação, nunca indiscriminadamente numa base com dados próprios.

## Testes, backup e restauro

Os resultados abaixo correspondem aos registos de validação do projeto; para repetir as verificações numa instalação nova, seguir a sequência de reconstrução e executar `06_testes.sql`.

A base `labreserve_validacao` foi utilizada para verificar a reconstrução e a inserção complementar de dados. Na base original `labreserve`, foram também executadas verificações de integridade após a atualização, sem identificação de reservas sem recurso, intervalos inválidos, conflitos de horário ou associações ativas a recursos indisponíveis ou utilizadores inativos.

Foi criado um backup PostgreSQL em formato **Custom** da versão atualizada e restaurado com sucesso na base independente `labreserve_restauro_final`. Foram confirmados os **124 registos**, **2 triggers**, **3 procedimentos** e **1 view**.

Por segurança e organização, os ficheiros `.backup` não são incluídos no repositório Git.

## Limitações e trabalho futuro

A interface é um protótipo ilustrativo e não executa operações sobre a base de dados real. A autenticação, as autorizações por perfil, a validação de datas futuras e a criação de reservas com vários recursos numa única chamada do procedimento permanecem como aspetos a desenvolver ou integrar.

---

## Diagramas

Os ficheiros `.drawio` são as fontes editáveis. Quando forem alterados, voltar a exportá-los em PNG no diagrams.net para manter as imagens apresentadas no repositório e no relatório sincronizadas.

**Projeto académico individual · Ano letivo 2026/2027**
