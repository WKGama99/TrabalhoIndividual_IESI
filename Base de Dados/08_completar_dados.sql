-- =============================================================
-- LabReserve | Complemento de dados para o requisito E3
-- OBJETIVO: 20 reservas e 20 incidentes em dados de DEMONSTRACAO.
-- Executar primeiro numa base de validacao independente (ex.: labreserve_validacao).
-- Pre-requisitos: 6 tabelas + dados iniciais + trigger de conflitos instalado.
-- Os procedimentos armazenados nao sao chamados por este script.
-- O script e transacional; recusa contagens inesperadas.
-- Nunca aplicar na base original antes de validar os resultados.
-- =============================================================

BEGIN;

DO $$
DECLARE
    n_reservas integer;
    n_incidentes integer;
    id_recurso_escolhido integer;
    id_utilizador_escolhido integer;
    id_projeto_escolhido integer;
    id_reserva_criada integer;
    inicio timestamptz;
    i integer;
BEGIN
    SELECT count(*) INTO n_reservas FROM reserva;
    SELECT count(*) INTO n_incidentes FROM incidente;

    IF n_reservas NOT IN (4, 20) THEN
        RAISE EXCEPTION 'Esperavam-se 4 ou 20 reservas; encontradas %', n_reservas;
    END IF;
    IF n_incidentes NOT IN (1, 20) THEN
        RAISE EXCEPTION 'Esperava-se 1 ou 20 incidentes; encontrados %', n_incidentes;
    END IF;

    -- Se forem 4 reservas, criar 16 reservas adicionais.
    -- Cada uma usa um recurso operacional diferente, sem sobreposicoes.
    IF n_reservas = 4 THEN
        FOR i IN 1..16 LOOP
            SELECT r.id_recurso INTO id_recurso_escolhido
            FROM recurso AS r
            WHERE r.estado = 'disponivel'
            ORDER BY r.id_recurso
            OFFSET (i + 1) LIMIT 1;

            SELECT u.id_utilizador INTO id_utilizador_escolhido
            FROM utilizador AS u WHERE u.ativo = true
            ORDER BY u.id_utilizador OFFSET (i - 1) LIMIT 1;

            SELECT p.id_projeto INTO id_projeto_escolhido
            FROM projeto AS p ORDER BY p.id_projeto OFFSET (i - 1) LIMIT 1;

            IF id_recurso_escolhido IS NULL OR id_utilizador_escolhido IS NULL
               OR id_projeto_escolhido IS NULL THEN
                RAISE EXCEPTION 'Dados de referencia insuficientes para a reserva %', i;
            END IF;

            INSERT INTO reserva(id_utilizador,id_projeto,data_inicio,data_fim,estado)
            VALUES (id_utilizador_escolhido,id_projeto_escolhido,
                    (CURRENT_DATE + i) + TIME '09:00:00',
                    (CURRENT_DATE + i) + TIME '11:00:00',
                    'ativa')
            RETURNING id_reserva INTO id_reserva_criada;

            INSERT INTO reservarecurso(id_reserva,id_recurso)
            VALUES (id_reserva_criada,id_recurso_escolhido);
        END LOOP;
    END IF;

    -- Se existir so o incidente inicial, adicionar 19 incidentes.
    IF n_incidentes = 1 THEN
        FOR i IN 1..19 LOOP
            SELECT r.id_recurso INTO id_recurso_escolhido
            FROM recurso AS r ORDER BY r.id_recurso OFFSET i LIMIT 1;

            SELECT u.id_utilizador INTO id_utilizador_escolhido
            FROM utilizador AS u WHERE u.ativo = true
            ORDER BY u.id_utilizador OFFSET ((i - 1) % 19) LIMIT 1;

            IF id_recurso_escolhido IS NULL OR id_utilizador_escolhido IS NULL THEN
                RAISE EXCEPTION 'Dados de referencia insuficientes para o incidente %', i;
            END IF;

            INSERT INTO incidente(id_recurso,id_utilizador,descricao,estado)
            VALUES (
                id_recurso_escolhido,
                id_utilizador_escolhido,
                (CASE (i % 5)
                    WHEN 0 THEN 'Necessidade de recalibracao apos ensaio'
                    WHEN 1 THEN 'Intermitencia de comunicacao com a unidade de controlo'
                    WHEN 2 THEN 'Leitura irregular durante verificacao funcional'
                    WHEN 3 THEN 'Inspecao identificou desgaste de componente'
                    ELSE 'Falha pontual no arranque do equipamento'
                 END) || ' (registo de exemplo ' || i || ')',
                CASE (i % 3)
                    WHEN 0 THEN 'resolvido'
                    WHEN 1 THEN 'aberto'
                    ELSE 'em_resolucao'
                END
            );
        END LOOP;
    END IF;

    IF (SELECT count(*) FROM reserva) <> 20
       OR (SELECT count(*) FROM incidente) <> 20 THEN
        RAISE EXCEPTION 'Falhou a validacao das contagens finais';
    END IF;
END;
$$;

COMMIT;

-- Verificacao depois de executar:
SELECT 'utilizador' AS tabela, count(*) AS total FROM utilizador
UNION ALL SELECT 'recurso', count(*) FROM recurso
UNION ALL SELECT 'projeto', count(*) FROM projeto
UNION ALL SELECT 'reserva', count(*) FROM reserva
UNION ALL SELECT 'reservarecurso', count(*) FROM reservarecurso
UNION ALL SELECT 'incidente', count(*) FROM incidente;
