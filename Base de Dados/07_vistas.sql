
-- ==========================================
-- LABRESERVE
-- VISTA: Reservas de recursos indisponiveis
-- ==========================================

CREATE OR REPLACE VIEW vw_reservas_afetadas AS

SELECT
    r.id_reserva,
    rec.nome AS recurso,
    u.nome AS utilizador,
    r.data_inicio,
    r.data_fim,
    rec.estado AS estado_recurso

FROM reserva AS r

JOIN reservarecurso AS rr
    ON r.id_reserva = rr.id_reserva

JOIN recurso AS rec
    ON rr.id_recurso = rec.id_recurso

JOIN utilizador AS u
    ON r.id_utilizador = u.id_utilizador

WHERE r.estado = 'ativa'
  AND rec.estado = 'indisponivel';
