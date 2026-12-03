-- =====================================================================
-- RappiPlus · Funnel de conversión
-- Pregunta de negocio: ¿en qué paso del proceso de compra se pierden más usuarios?
-- Motor: PostgreSQL · Tabla: events (id_usuario, nombre_evento, ...)
-- =====================================================================
-- Decisiones:
--   * COUNT(DISTINCT id_usuario): mido personas, no eventos. Un usuario
--     puede repetir un evento varias veces.
--   * El CASE asigna el orden lógico del funnel para poder ordenar los pasos.
--   * LAG() compara cada paso con el anterior (conversión paso a paso) y
--     FIRST_VALUE() con el primero (conversión acumulada), todo en una
--     sola consulta con funciones de ventana.
-- =====================================================================

WITH funnel AS (
    SELECT nombre_evento,
           COUNT(DISTINCT id_usuario) AS usuarios,
           CASE nombre_evento
               WHEN 'first_visit'      THEN 1
               WHEN 'select_item'      THEN 2
               WHEN 'add_to_cart'      THEN 3
               WHEN 'begin_checkout'   THEN 4
               WHEN 'add_payment_info' THEN 5
               WHEN 'purchase'         THEN 6
           END AS paso
    FROM events
    GROUP BY nombre_evento
)
SELECT paso,
       nombre_evento,
       usuarios,
       LAG(usuarios) OVER (ORDER BY paso)                                  AS usuarios_paso_anterior,
       ROUND(100.0 * usuarios / LAG(usuarios) OVER (ORDER BY paso), 2)     AS conversion_vs_anterior_pct,
       LAG(usuarios) OVER (ORDER BY paso) - usuarios                       AS usuarios_perdidos,
       ROUND(100.0 * usuarios / FIRST_VALUE(usuarios) OVER (ORDER BY paso), 2) AS conversion_acumulada_pct
FROM funnel
ORDER BY paso;

-- Resultado: la conversión total (first_visit → purchase) es del 80,04 %.
-- La mayor fuga está en begin_checkout → add_payment_info: se pierden 958 usuarios
-- y solo avanza el 86,7 %. Recomendación: simplificar el paso de pago.
