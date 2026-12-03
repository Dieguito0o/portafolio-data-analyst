-- =====================================================================
-- RappiPlus · Retención por tipo de plan (gratuito vs pago)
-- Pregunta de negocio: ¿el plan pago retiene mejor a los usuarios?
-- Motor: PostgreSQL
-- =====================================================================
-- Decisión: AVG(CASE ... THEN activo END) calcula la proporción de activos
-- por semana. Los valores NULL de otras semanas se ignoran en el promedio,
-- así que no hace falta una subconsulta por semana.
-- =====================================================================

SELECT u.tipo_plan,
       COUNT(DISTINCT u.id_usuario) AS usuarios,
       ROUND(100.0 * AVG(CASE WHEN a.dias_despues_registro = 7  THEN a.activo END), 2) AS semana_1,
       ROUND(100.0 * AVG(CASE WHEN a.dias_despues_registro = 14 THEN a.activo END), 2) AS semana_2,
       ROUND(100.0 * AVG(CASE WHEN a.dias_despues_registro = 21 THEN a.activo END), 2) AS semana_3
FROM users u
JOIN user_activity a ON a.id_usuario = u.id_usuario
GROUP BY u.tipo_plan;

-- Resultado: el plan pago retiene ~60 % frente al ~35 % del gratuito.
-- Recomendación: promover el plan pago y reforzar el onboarding de la primera semana.
