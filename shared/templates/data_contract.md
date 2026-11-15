# Plantilla de contrato de datos

Un **contrato de datos** (data contract) es un acuerdo explícito entre quien produce los datos y quien los consume. Define esquema, tipos, calidad y frescura esperada.

Usar este template en `case_study/` o en el README del proyecto cuando se defina el origen de Nexo.

---

## Data contract: Nexo Commerce: customers

| Campo | Valor |
|---|---|
| Productor | CRM-Legacy (exportación manual) |
| Consumidor | Pipeline de transformación (staging) |
| Frecuencia | Semanal |
| Última actualización | 2024-12-01 |

### Esquema

| Columna | Tipo | Nullable | Regla |
|---|---|---|---|
| customer_id | integer | No | Único. PK de negocio. |
| first_name | text | No | Sin espacios extra. |
| last_name | text | No | Sin espacios extra. |
| email | text | Sí | Formato email o vacío. |
| city | text | No | Texto libre. |
| country | text | No | ES, ESP o España (se normaliza a ES). |
| signup_date | date | No | YYYY-MM-DD o DD/MM/YYYY. |
| segment | text | No | premium, standard, vip. |

### Calidad esperada

| Dimensión | Regla | Severidad |
|---|---|---|
| Unicidad | customer_id único | error |
| Completitud | email puede ser vacío | warn |
| Validez | segment en conjunto conocido | error |
| Formato | fechas parseables | error |

### Cambios que requieren aviso

- Nuevo valor en `segment`.
- Cambio de encoding del fichero.
- Cambio de nombre de columna.
- Aumento del volumen > 50% sin aviso previo.
