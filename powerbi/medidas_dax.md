
# Retail SQL Analytics | Documentación DAX

## 1. Descripción

Documentación técnica de las medidas DAX y columnas calculadas utilizadas en el dashboard comercial Retail SQL Analytics.

El reporte permite analizar ingresos, costos, rentabilidad, volumen de ventas y comportamiento comercial mediante indicadores dinámicos y visualizaciones interactivas.

## 2. Fuente de datos

- Motor de base de datos: Microsoft SQL Server
- Base de datos: RetailAnalyticsDB
- Vista SQL: dbo.vw_VentasCompletas
- Herramienta de visualización: Power BI Desktop
- Modo de conexión: Importación
- Tipo de datos: Sintéticos
- Periodo: Enero 2025 - Noviembre 2026
- Moneda: PEN (S/)

## 3. Medidas DAX

### 3.1. Ingresos Totales

Calcula el importe total de las ventas.

```dax
Ingresos Totales =
SUM('vw_VentasCompletas'[Ingresos])
```

### 3.2. Costos Totales

Calcula el costo total de los productos vendidos.

```dax
Costos Totales =
SUM('vw_VentasCompletas'[CostoTotal])
```

### 3.3. Utilidad Bruta

Calcula la diferencia entre los ingresos y los costos totales.

```dax
Utilidad Bruta =
[Ingresos Totales] - [Costos Totales]
```

### 3.4. Total Ventas

Cuenta las transacciones de venta únicas, evitando duplicidades generadas por las líneas de detalle.

```dax
Total Ventas =
DISTINCTCOUNT('vw_VentasCompletas'[IdVenta])
```

### 3.5. Clientes Compradores

Identifica la cantidad de clientes únicos que realizaron compras.

```dax
Clientes Compradores =
DISTINCTCOUNT('vw_VentasCompletas'[IdCliente])
```

### 3.6. Unidades Vendidas

Calcula la cantidad total de unidades comercializadas.

```dax
Unidades Vendidas =
SUM('vw_VentasCompletas'[Cantidad])
```

### 3.7. Ticket Promedio

Calcula el ingreso promedio por transacción dentro del contexto de filtros seleccionado.

```dax
Ticket Promedio =
DIVIDE([Ingresos Totales], [Total Ventas], 0)
```

### 3.8. Margen Bruto

Calcula la proporción de utilidad bruta respecto a los ingresos totales.

```dax
Margen Bruto =
DIVIDE([Utilidad Bruta], [Ingresos Totales], 0)
```

Formato: porcentaje con dos posiciones decimales.

## 4. Columnas calculadas

### 4.1. Año Venta

Extrae el año de cada transacción para permitir la segmentación temporal.

```dax
Año Venta =
YEAR('vw_VentasCompletas'[FechaVenta])
```

### 4.2. Inicio Mes

Obtiene el primer día del mes de cada venta para facilitar el análisis cronológico mensual.

```dax
Inicio Mes =
DATE(
    YEAR('vw_VentasCompletas'[FechaVenta]),
    MONTH('vw_VentasCompletas'[FechaVenta]),
    1
)
```

## 5. Resultados generales

| Indicador | Resultado |
|---|---:|
| Ingresos Totales | S/ 37,041,820.00 |
| Costos Totales | S/ 25,929,274.00 |
| Utilidad Bruta | S/ 11,112,546.00 |
| Total Ventas | 10,000 |
| Clientes Compradores | 1,000 |
| Unidades Vendidas | 74,770 |
| Ticket Promedio | S/ 3,704.18 |
| Margen Bruto | 30.00% |

## 6. Visualizaciones comerciales

El dashboard incluye cinco visualizaciones:

- Ingresos por categoría.
- Evolución mensual de ingresos.
- Ingresos por método de pago.
- Ingresos por ciudad.
- Top 5 productos por utilidad bruta.

## 7. Segmentadores interactivos

Los indicadores y las visualizaciones responden dinámicamente a los siguientes filtros:

- Año de venta.
- Ciudad.
- Categoría de producto.

## 8. Validación de resultados

Los indicadores generales de Power BI fueron contrastados con las consultas analíticas ejecutadas en SQL Server.

También se realizaron pruebas de segmentación individual y combinada.

## 9. Consideraciones técnicas

- DISTINCTCOUNT evita contar una misma transacción varias veces.
- DIVIDE permite controlar divisiones entre cero.
- Los indicadores se recalculan según el contexto de filtros.
- Los datos utilizados son completamente sintéticos.
- El margen bruto constante del 30% corresponde a las reglas de generación de los datos.
- El periodo 2026 contiene información hasta noviembre, por lo que no representa un año completo.
- Al filtrar por categoría, el ticket promedio considera los ingresos de la categoría seleccionada por transacción correspondiente.

## 10. Vista del dashboard

![Retail SQL Analytics Dashboard](dashboard.png)

## 11. Tecnologías utilizadas

- Microsoft SQL Server
- T-SQL
- Microsoft Power BI Desktop
- DAX
- Markdown
