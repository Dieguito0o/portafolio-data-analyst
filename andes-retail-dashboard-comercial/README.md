# Dashboard de desempeño comercial · Andes Retail Group (2024–2025)

**Herramientas:** Power BI (DAX, Power Query) · Python (Pandas) · Storytelling SCQA
**Mi rol:** proyecto individual: validación de datos, modelo DAX, diseño del dashboard y recomendaciones. ✅ Aprobado por revisor experto (TripleTen).

## 🎯 Problema
Andes Retail Group vende en **Perú, Chile y Colombia** en 4 categorías (Electrónica, Ropa, Deportes y Hogar). La dirección necesitaba entender cómo evolucionó el negocio entre 2024 y 2025 y dónde había oportunidades. Los datos estaban dispersos en **5.000 pedidos** transaccionales.

## 🛠️ Solución
1. **Validación de datos** (Python + Power Query):
   - sin nulos ni duplicados;
   - `Ingresos = Precio × Unidades` en el 100 % de las filas;
   - la estación coincide con el mes (hemisferio sur);
   - columna condicional `Nivel_Venta` y fecha en formato es-419.
2. **Modelo:** tabla `Calendario` más medidas DAX (Ingresos, Ganancia, Margen %, Pedidos, Ticket, variaciones 2025 vs 2024, colores condicionales).
3. **Dashboard de 2 vistas:**
   - **Overview ejecutivo:** 5 KPI con variación, tendencia mensual 2024 vs 2025 e ingresos por segmento y por país.
   - **Análisis detallado:** mapa de calor Segmento × Estación, variación por categoría, tabla de detalle ordenada por caída, País × Región y un resumen SCQA. Al hacer clic en una celda se filtra el resto del análisis.

## 📈 Resultados
- El ingreso cayó **−6,8 %** (2,86 M → 2,67 M) con un **margen estable de 35 %**: el problema es de volumen, no de rentabilidad.
- **Premium en verano cayó −27,7 % (−168 K), cerca del 86 % de toda la caída**, por **26 % menos pedidos**; el precio no cambió. El impacto fue mayor en Chile (−35 %) y Perú (−27 %).
- **Recomendaciones:**
  - campaña de reactivación Premium en oct–nov;
  - programa de fidelización (el 75 % de los clientes compra una sola vez);
  - evitar descuentos masivos.

## 🧠 Mis decisiones (y por qué)
- **Validé antes de graficar.** Comprobé que `Ingresos = Precio × Unidades` en el 100 % de las filas y que la estación correspondiera al hemisferio sur. Si los datos fallaban ahí, cualquier hallazgo sería falso.
- **Separé volumen de precio.** Como el margen se mantuvo en 35 %, concluí que el problema era de cantidad de pedidos y no de precios. Por eso **desaconsejé hacer descuentos masivos**.
- **Usé un mapa de calor Segmento × Estación** para ubicar la caída. Una sola celda, Premium en verano, explicaba el ~86 % del problema, algo que no se ve mirando los totales.
- **Organicé el dashboard en dos niveles:** un overview para dirección y un detalle con filtros cruzados para el análisis.

## 🖼️ Capturas
**Overview ejecutivo**
![Overview](img/01_overview.png)

**Análisis detallado**
![Detalle](img/02_detalle.png)

## 📁 Archivos
| Archivo | Descripción |
|---|---|
| `Andes_Retail_Dashboard.pbix` | Dashboard de Power BI (ábrelo con Power BI Desktop) |
| `analisis_exploratorio.ipynb` | Notebook con la validación de datos, las respuestas a las preguntas de negocio y la narrativa SCQA |
| `img/` | Capturas del dashboard |
