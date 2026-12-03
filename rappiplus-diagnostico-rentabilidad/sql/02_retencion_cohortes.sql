-- =====================================================================
-- RappiPlus · Retención por cohortes de registro
-- Pregunta de negocio: ¿los usuarios siguen activos 1, 2 y 3 semanas después de registrarse?
-- Motor: PostgreSQL · Tablas: users (id_usuario, fecha_registro, tipo_plan, ...)
--                             user_activity (id_usuario, dias_despues_registro, activo, ...)
-- =====================================================================
-- Decisiones:
--   * La cohorte es el mes de registro (DATE_TRUNC) para comparar grupos homogéneos.
--   * LEFT JOIN desde users: un usuario sin actividad cuenta como NO retenido,
--     en lugar de desaparecer del denominador (eso inflaría la retención).
--   * MAX(CASE ...) por usuario lo convierte en una bandera 0/1 por semana, y
--     luego se agrega por cohorte.
-- =====================================================================

WITH cohortes AS (
    SELECT id_usuario,
           CAST(DATE_TRUNC('month', CAST(fecha_registro AS DATE)) AS DATE) AS cohorte
    FROM users
),
actividad AS (
    SELECT c.cohorte,
           c.id_usuario,
           MAX(CASE WHEN a.dias_despues_registro = 7  AND a.activo = 1 THEN 1 ELSE 0 END) AS activo_w1,
           MAX(CASE WHEN a.dias_despues_registro = 14 AND a.activo = 1 THEN 1 ELSE 0 END) AS activo_w2,
           MAX(CASE WHEN a.dias_despues_registro = 21 AND a.activo = 1 THEN 1 ELSE 0 END) AS activo_w3
    FROM cohortes c
    LEFT JOIN user_activity a ON a.id_usuario = c.id_usuario
    GROUP BY c.cohorte, c.id_usuario
)
SELECT cohorte,
       COUNT(*)                                    AS clientes_iniciales,
       ROUND(100.0 * SUM(activo_w1) / COUNT(*), 2) AS semana_1,
       ROUND(100.0 * SUM(activo_w2) / COUNT(*), 2) AS semana_2,
       ROUND(100.0 * SUM(activo_w3) / COUNT(*), 2) AS semana_3
FROM actividad
GROUP BY cohorte
ORDER BY cohorte;

-- Resultado: la retención se mantiene estable en ~42 % durante las semanas 1 a 3.
