# Análisis de Ingresos Recurrentes (MRR) y Facturación SaaS (SQL + Power BI)

## Problema de Negocio
Monitorear los ingresos recurrentes mensuales cobrados (MRR), la variación mes a mes, el aporte por plan y el estado de las facturas entre enero y junio de 2026 utilizando MySQL y Power BI Desktop.

## Esquema de Datos
- `plans`: planes de suscripción disponibles
- `accounts`: cuentas de clientes registradas
- `subscriptions`: suscripciones activas o históricas vinculadas por `sub_id`
- `invoices`: facturación mensual (`invoice_id`, `sub_id`, `billing_month`, `amount_paid`, `payment_status`)

## Análisis SQL
Las 4 consultas están disponibles en [`queries.sql`](queries.sql). La Consulta 4 utiliza un CTE (`WITH`), `LAG()` y `NULLIF()` para calcular la variación mensual del MRR sobre facturas con estado `'Paid'`:

| billing_month | monthly_revenue | prev_month_revenue | mom_growth_pct |
| --- | ---: | ---: | ---: |
| 2026-01-01 | 307.00 | NULL | NULL |
| 2026-02-01 | 585.00 | 307.00 | 90.55 |
| 2026-03-01 | 772.00 | 585.00 | 31.97 |
| 2026-04-01 | 942.00 | 772.00 | 22.02 |
| 2026-05-01 | 693.00 | 942.00 | -26.43 |
| 2026-06-01 | 664.00 | 693.00 | -4.18 |

## Dashboard
 <img width="1165" height="662" alt="Saas_portafolio " src="https://github.com/user-attachments/assets/45fe972a-2e6b-4677-92a1-04db82dfbb50" />


## Hallazgos Clave
- **Ingresos Cobrados Totales (Ene–Jun 2026):** 3,963.00 en 37 facturas pagadas.
- **MRR del Último Mes (Jun 2026):** 664.00.
- El MRR cobrado subió desde 307.00 en enero hasta un pico de 942.00 en abril, y luego cayó un 26.43% en mayo (693.00) y un 4.18% en junio (664.00).

## Recomendaciones
- Auditar las facturas pendientes y fallidas de mayo y junio en la matriz mensual para distinguir retrasos de cobro frente a cancelaciones.
- Enfocar acciones de retención en los planes que aportan mayor ingreso cobrado.
