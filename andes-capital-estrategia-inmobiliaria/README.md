# Estrategia comercial inmobiliaria · Andes Capital Real Estate

**Herramientas:** Power BI · DAX · Power Query · Modelado en esquema estrella · Análisis de cohortes
**Mi rol:** proyecto individual: modelado de datos, más de 30 medidas DAX, dashboard de 3 páginas y recomendaciones. ✅ Aprobado por revisor experto (TripleTen).

## 🎯 Problema
Una inmobiliaria con operación en **Bogotá y Ciudad de México** tenía **8.500 ventas de propiedades** (2023–2024) solo a nivel transaccional, sin una visión clara de ingresos, canales, segmentos de clientes ni recompra.

## 🛠️ Solución
1. **Limpieza y validación:**
   - 3 tablas: hechos de ventas, clientes y propiedades;
   - sin nulos y con claves primarias únicas;
   - 100 % de integridad referencial;
   - `porcentaje_comision` en formato porcentaje.
2. **Modelo estrella:** `hecho_ventas_propiedades` en el centro y `dim_clientes`, `dim_propiedades` y `dim_fecha` alrededor. La tabla de fechas es dinámica (CALENDAR + ADDCOLUMNS). Las relaciones son 1:*, de dirección simple y todas activas.
3. **Más de 30 medidas DAX**, por ejemplo:
   ```DAX
   % Ingreso Tipo Propiedad = DIVIDE([Ingreso Total], CALCULATE([Ingreso Total], ALL(dim_propiedades[tipo_propiedad])))
   Ingreso YTD             = TOTALYTD([Ingreso Total], dim_fecha[Date])
   Ingreso Año Anterior    = CALCULATE([Ingreso Total], SAMEPERIODLASTYEAR(dim_fecha[Date]))
   Tasa de Recompra        = DIVIDE([Clientes Recurrentes], [Clientes])
   ```
   Para las cohortes, usé columnas calculadas: `Primera Compra`, `Mes Cohorte`, `Mes Venta` y `Meses desde Primera Compra`.
4. **Dashboard de 3 páginas:**
   - Overview ejecutivo;
   - Análisis comercial, con una tabla semáforo;
   - Análisis de cohortes, con una matriz de calor.

## 📈 Resultados
- **Ingreso total:** 6.012 M en 8.500 ventas, con un crecimiento de **+11,1 % YoY**. 2024 supera a 2023 en 11 de 12 meses.
- **Casa** lidera el ingreso (37 %). **Comercial** tiene el ticket más alto (1,8 M) y es el que más crece (+18 %).
- El canal **Corredor** genera el **73 %** del ingreso. **Directo** tiene un ticket similar con una comisión mucho menor (1,5 % vs 4,0 %).
- **El 77 % de los clientes recompra**, en promedio **9 meses** después de su primera compra, y las recompras generan el **64 % del ingreso**.
- **Recomendaciones:**
  - priorizar las propiedades comerciales;
  - escalar el canal directo;
  - campañas de retención entre los 6 y 9 meses de la primera compra;
  - reactivar al segmento Alto patrimonio, que está estancado (+0,5 %).

## 🧠 Mis decisiones (y por qué)
- **Elegí un esquema estrella** (hechos al centro y dimensiones alrededor) con relaciones 1:* de dirección simple. Así las medidas DAX filtran de forma predecible y el modelo sigue siendo fácil de mantener.
- **Usé una tabla de fechas dinámica** (`CALENDAR` + `ADDCOLUMNS`) para que funciones como YTD y SAMEPERIODLASTYEAR respondan bien a cualquier periodo, sin fechas fijas.
- **Comparé los canales por comisión, no solo por ingreso.** Así vi que el canal Directo tiene un ticket similar con mucha menos comisión (1,5 % vs 4,0 %), y por eso recomendé escalarlo.
- **Usé cohortes por mes de primera compra** para medir la recompra en el tiempo y ubicar el momento ideal de retención (6 a 9 meses).

## 🔁 Qué mejoraría en una siguiente versión
- Calcular `Primera Compra` con `CALCULATE(MIN(...), ALLEXCEPT(...))` para hacer el modelo más robusto.

## 🖼️ Capturas
**Overview ejecutivo**
![Overview](img/01_overview.png)

**Análisis comercial**
![Comercial](img/02_comercial.png)

**Análisis de cohortes**
![Cohortes](img/03_cohortes.png)

## 📁 Archivos
| Archivo | Descripción |
|---|---|
| `Andes_Capital_Dashboard.pbix` | Dashboard de Power BI (ábrelo con Power BI Desktop) |
| `img/` | Capturas del dashboard |
