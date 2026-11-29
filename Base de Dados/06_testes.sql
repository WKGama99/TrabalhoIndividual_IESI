
-- ==========================================
-- LABRESERVE
-- TESTES DE VALIDACAO DA BASE DE DADOS
-- Trabalho E3 - IESI
-- ==========================================

-- TESTES MANUAIS JA REALIZADOS:
--
-- 1. Criar reserva em horario livre: SUCESSO
-- 2. Impedir reservas sobrepostas: SUCESSO
-- 3. Cancelar reserva: SUCESSO
-- 4. Impedir alteracao para horario ocupado: SUCESSO
-- 5. Permitir horarios consecutivos: SUCESSO
-- 6. Rejeitar recurso indisponivel: SUCESSO
-- 7. Rejeitar datas invalidas: SUCESSO
-- 8. Rejeitar utilizador inativo: SUCESSO
--
-- Nos testes com alteracoes temporarias
-- foi utilizado ROLLBACK.


-- TESTE 9: Verificar utilizador ativo

SELECT
    id_utilizador,
    nome,
    ativo
FROM utilizador
WHERE id_utilizador = 1;


-- TESTE 10: Verificar recursos indisponiveis

SELECT
    id_recurso,
    nome,
    estado
FROM recurso
WHERE estado = 'indisponivel';


-- TESTE 11: Verificar reservas ativas

SELECT
    id_reserva,
    data_inicio,
    data_fim,
    estado
FROM reserva
WHERE estado = 'ativa'
ORDER BY id_reserva;


-- TESTE 12: Detetar conflitos existentes

SELECT
    a.id_reserva AS reserva_1,
    b.id_reserva AS reserva_2,
    ra.id_recurso
FROM reserva AS a
JOIN reservarecurso AS ra
    ON a.id_reserva = ra.id_reserva
JOIN reservarecurso AS rb
    ON ra.id_recurso = rb.id_recurso
JOIN reserva AS b
    ON rb.id_reserva = b.id_reserva
WHERE a.id_reserva < b.id_reserva
  AND a.estado = 'ativa'
  AND b.estado = 'ativa'
  AND a.data_inicio < b.data_fim
  AND a.data_fim > b.data_inicio;



-- TESTE 13: Verificar se a VIEW existe

SELECT
    viewname
FROM pg_views
WHERE schemaname = 'public'
  AND viewname = 'vw_reservas_afetadas';


-- TESTE 14: Consultar reservas afetadas

SELECT *
FROM vw_reservas_afetadas
ORDER BY data_inicio;


-- TESTE MANUAL DE MANUTENCAO:
--
-- Foi colocado temporariamente o recurso 1
-- no estado 'indisponivel'.
--
-- Resultado: 4 reservas afetadas.
--
-- A alteracao foi anulada com ROLLBACK.
--
-- Resultado final: 0 reservas afetadas.
-- Nenhuma reserva foi eliminada.



-- ==========================================
-- TESTE 15: Protecao na reativacao de reservas
-- ==========================================

SELECT
    POSITION(
        'recurso indisponivel' IN
        pg_get_functiondef(
            'public.verificar_atualizacao_reserva()'::regprocedure
        )
    ) > 0 AS protecao_reativacao;


-- TESTE MANUAL DE REATIVACAO:
--
-- Foi cancelada temporariamente a reserva 1.
-- O recurso 1 foi colocado como indisponivel.
-- Tentou-se reativar a reserva.
--
-- Resultado esperado e obtido:
-- ERROR: Nao e possivel reativar a reserva 1:
-- recurso indisponivel.
--
-- O teste foi realizado na base labreserve_teste.
-- Foi utilizado ROLLBACK para anular as alteracoes.
--
-- A funcao corrigida foi instalada na base original.
