# Diagnóstico de rentabilidad y crecimiento · RappiPlus

**Herramientas:** SQL (PostgreSQL) · Python (Pandas, SciPy) · Power BI (DAX) · Pruebas A/B
**Mi rol:** proyecto individual de punta a punta: limpieza, análisis, consultas SQL, prueba estadística y dashboard. ✅ Aprobado por revisor experto (TripleTen).

## 🎯 Contexto y problema
RappiPlus es un servicio de delivery por suscripción, y el negocio no tenía claro si estaba cumpliendo su objetivo. Las preguntas eran:
1. ¿Podemos confiar en los datos?
2. ¿Ganamos dinero?
3. ¿Dónde se pierden los usuarios?
4. ¿Regresan?
5. ¿Funcionan los cambios en el producto?

**Datos:** 25.100 pedidos, un catálogo de productos con costos, inversión en marketing y una base PostgreSQL con eventos, usuarios y actividad.

## 🛠️ Solución en 6 pasos
| Paso | Herramienta | Resultado |
|---|---|---|
| 1. Calidad de datos | Python | Se depuraron 194 registros (0,77 %), conservando el 99,2 % |
| 2. Rentabilidad | Python | Revenue **9,61 M** · margen bruto **60 %** · marketing 2,87 M · **profit neto 2,91 M (30 %)** |
| 3. Funnel | **SQL** | Conversión total **80 %**; el mayor abandono está en **begin_checkout → add_payment_info** (−958 usuarios, −13 %) |
| 4. Cohortes | **SQL** | Retención estable **~42 %** en las semanas 1 a 3; el plan **pago retiene 60 %** frente al 35 % del gratuito |
| 5. Test A/B | Python (Z de proporciones) | Nueva UI: 15,7 % → 16,3 %, **p = 0,42 → no significativo** |
| 6. Dashboard | Power BI | 3 páginas: Overview, Detalle con semáforo de profit y drill-through por producto |

## 🧠 Mis decisiones (y por qué)
- **No borré datos que podía recuperar.**
  - El canal de marketing faltante lo reconstruí a partir del prefijo de `id_campaña`.
  - Las categorías vacías las completé cruzando con el catálogo.
  - Solo eliminé lo imposible: cantidades mayores a 100 unidades (había pedidos de 10.000) y montos menores o iguales a 0. Esas filas distorsionaban el revenue.
- **Calculé el costo real de cada pedido** (cantidad × costo unitario del catálogo) para medir el profit por pedido, no solo las ventas. Así apareció que **el 18 % de los pedidos se vende bajo costo**.
- **En SQL usé funciones de ventana** (`LAG`, `FIRST_VALUE`) para obtener la conversión paso a paso y la acumulada en una sola consulta, contando usuarios únicos y no eventos.
- **En cohortes usé `LEFT JOIN` desde usuarios**, para que quien no tuvo actividad cuente como no retenido. Con un `JOIN` normal la retención se vería inflada.
- **En el test A/B usé una prueba Z de proporciones.** Con p = 0,42 la diferencia no es significativa, así que **recomendé no lanzar la nueva UI** en lugar de dejarme llevar por el +0,6 pp.

## 💻 Consultas SQL
| Archivo | Pregunta que responde |
|---|---|
| [`sql/01_funnel_conversion.sql`](sql/01_funnel_conversion.sql) | ¿En qué paso de la compra se pierden más usuarios? |
| [`sql/02_retencion_cohortes.sql`](sql/02_retencion_cohortes.sql) | ¿Siguen activos 1, 2 y 3 semanas después de registrarse? |
| [`sql/03_retencion_por_plan.sql`](sql/03_retencion_por_plan.sql) | ¿El plan pago retiene mejor que el gratuito? |

## 💡 Hallazgos y recomendaciones
- **Fijar un precio mínimo por producto.** El 18 % de los pedidos se vende bajo costo, y **Laptop-Gaming-16GB tiene margen −9 %**: más de la mitad de sus pedidos se vende por debajo de su costo.
- **Optimizar el paso de pago**, que es la mayor fuga del funnel.
- **Reforzar el onboarding de la primera semana** y **promover el plan pago**, que casi duplica la retención.
- **No lanzar la nueva UI del checkout** con la evidencia actual. Conviene repetir el test con un tamaño de muestra planificado y enfocado en el paso de pago.

## 🔁 Qué mejoraría en una siguiente versión
- **Funnel secuencial:** contar en cada etapa solo a los usuarios que completaron las anteriores, respetando el orden en el tiempo.
- **Dashboard:** mostrar en el título de la página de detalle el nombre del producto seleccionado, de forma dinámica.

## 🖼️ Dashboard
**Overview ejecutivo**
![Overview](img/01_overview.png)

**Detalle de órdenes** (profit negativo en rojo; clic derecho en un producto → *Obtener detalles*)
![Detalle](img/02_detalle.png)

## 📁 Archivos
| Archivo | Descripción |
|---|---|
| `RappiPlus_Dashboard.pbix` | Dashboard de Power BI |
| `sql/` | Consultas SQL comentadas (funnel, cohortes, retención por plan) |
| `datos_limpios/orders_clean.csv` | Pedidos limpios (24.906 filas) |
| `datos_limpios/catalog_clean.csv` | Catálogo de productos con costo unitario |
| `datos_limpios/marketing_clean.csv` | Inversión en marketing por día, país y canal |
