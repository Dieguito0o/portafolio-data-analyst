# Proyecto Final · RappiPlus: de datos a decisiones de negocio

**Herramientas:** Python (Pandas, SciPy) · SQL (PostgreSQL) · Power BI (DAX) · Pruebas A/B

## 🎯 Problema
RappiPlus es un servicio de suscripción de Rappi, y el negocio no tenía claro si estaba cumpliendo su objetivo. Las preguntas eran:
- ¿Podemos confiar en los datos?
- ¿Ganamos dinero?
- ¿Dónde se pierden los usuarios?
- ¿Regresan?
- ¿Los cambios en el producto funcionan?

## 🛠️ Solución en 6 pasos
| Paso | Herramienta | Resultado |
|---|---|---|
| 1. Calidad de datos | Python | Se depuraron 194 registros (0,77 %): duplicados, cantidades imposibles (10.000 unidades), montos negativos, categorías y países inconsistentes, y canales faltantes recuperados desde `id_campaña` |
| 2. Rentabilidad | Python | Revenue **9,61 M** · margen bruto **60 %** · marketing 2,87 M · **profit neto 2,91 M (30 %)** |
| 3. Funnel | SQL | Conversión total **80 %**; el mayor abandono está en **begin_checkout → add_payment_info** (−958 usuarios, −13 %) |
| 4. Cohortes | SQL | Retención estable **~42 %** en las semanas 1 a 3; el plan **pago retiene 60 %** frente al 35 % del gratuito |
| 5. Test A/B | Python (Z de proporciones) | Nueva UI: 15,7 % → 16,3 %, **p = 0,42 → no significativo** |
| 6. Dashboard | Power BI | 3 páginas: Overview, Detalle con semáforo de profit y drill-through por producto |

## 💡 Hallazgos y recomendaciones
- El **18 % de los pedidos se vende bajo costo**. **Laptop-Gaming-16GB tiene margen −9 %**: más de la mitad de sus pedidos se vende por debajo de su costo (280,68). **Recomendación:** fijar un precio mínimo por producto.
- **Optimizar el paso de pago:** es la mayor fuga del funnel.
- **Onboarding de la primera semana** y **promover el plan pago**, que casi duplica la retención.
- **No lanzar la nueva UI del checkout** con la evidencia actual. Conviene repetir el test enfocado en *mobile* y en el paso de pago.

## 🖼️ Dashboard
**Overview ejecutivo**
![Overview](img/01_overview.png)

**Detalle de órdenes** (profit negativo en rojo; clic derecho en un producto → *Obtener detalles*)
![Detalle](img/02_detalle.png)

## 📁 Archivos
| Archivo | Descripción |
|---|---|
| `ProyectoFinal_RappiPlus.pbix` | Dashboard de Power BI |
| `datos_limpios/orders_clean.csv` | Pedidos limpios (24.906 filas) |
| `datos_limpios/catalog_clean.csv` | Catálogo de productos con costo unitario |
| `datos_limpios/marketing_clean.csv` | Inversión en marketing por día, país y canal |
