# Datos de Nexo Commerce

## Ficheros crudos

### `raw/customers.csv`

Exportación del CRM heredado (CRM-Legacy). Encoding **Latin-1** (no UTF-8).

**Esquema aparente:**

| Columna | Tipo esperado | Problemas |
|---|---|---|
| customer_id | entero | Algunos duplicados |
| first_name | texto | Espacios extra al inicio/final |
| last_name | texto | Acentos que rompen en UTF-8 |
| email | texto | Vacíos en algunos registros |
| city | texto | Inconsistencias de mayúsculas |
| country | texto | Valores: ES, ESP, España mezclados |
| signup_date | fecha | Formatos mixtos: YYYY-MM-DD, DD/MM/YYYY |
| segment | texto | premium, standard, vip (sin normalizar) |

**Problemas intencionados:**

1. Encoding Latin-1 con acentos (José, García, Muñoz, Rodríguez).
2. 3 filas duplicadas exactas.
3. 5 emails vacíos.
4. Fechas en dos formatos distintos.
5. País escrito de tres formas distintas.
6. Espacios extra en nombres.
7. Una fila con el `customer_id` repetido pero datos distintos (conflicto).

### `raw/orders.json`

Respuesta de la Orders API v2. JSON **anidado**.

**Estructura:**

```json
{
  "order_id": "ORD-0001",
  "customer": {
    "id": 1,
    "name": "Ana García",
    "email": "ana.garcia@email.com"
  },
  "order_date": "2024-03-10T14:30:00",
  "items": [
    {"product_id": "P-100", "name": "Auriculares", "qty": 2, "unit_price": 49.99}
  ],
  "shipping": {
    "address": "Calle Mayor 1",
    "city": "Madrid",
    "zip": "28013"
  },
  "status": "delivered",
  "currency": "EUR"
}
```

**Problemas intencionados:**

1. Cliente embebido en cada pedido (denormalización).
2. `items` es un array: un pedido con N productos.
3. `shipping` es un objeto anidado.
4. Algunos pedidos sin `shipping` (envío en tienda).
5. Algunos pedidos sin `currency` (asumir EUR).
6. `status` con valores variados: delivered, shipped, pending, cancelled.
7. Un pedido con `items` vacío (pedido anulado a medias).

### `raw/transactions.csv`

Volcado de la tabla `payments` de PayDB (base de datos transaccional).

**Esquema:**

| Columna | Tipo esperado | Problemas |
|---|---|---|
| txn_id | texto | OK |
| order_id | texto | Algunos vacíos (pagos sin pedido asociado) |
| amount | decimal | Negativos (reembolsos) |
| currency | texto | EUR y GBP mezclados |
| payment_method | texto | credit_card, paypal, bizum, transfer |
| txn_timestamp | timestamp | Formato: YYYY-MM-DD HH:MM:SS |
| status | texto | completed, pending, failed, refunded |

**Problemas intencionados:**

1. Reembolsos con `amount` negativo y `status = refunded`.
2. 4 pagos con `order_id` vacío.
3. Moneda GBP en 3 transacciones (venta internacional).
4. Un `txn_id` duplicado.
5. Estados `failed` que no deben contar como ingreso.

## Reglas de limpieza esperadas (para el bloque 2)

| Regla | Decisión documentable |
|---|---|
| Encoding | Leer customers.csv con `encoding="latin-1"` |
| Duplicados | Mantener el primer registro por `customer_id`, descartar el resto |
| Email vacío | Mantener la fila, marcar `email` como null |
| Fechas | Unificar a `YYYY-MM-DD` |
| País | Normalizar a código ISO de 2 letras (`ES`) |
| Texto | `strip()` en todos los campos de texto |
| Reembolsos | Mantener como transacciones negativas, no filtrar |
| Pagos sin pedido | Mantener en staging, excluir de marts |
| Moneda | Mantener original, añadir `amount_eur` conversión fija para el caso |
| Status failed | Mantener en staging, excluir de marts |

Estas reglas son **ejemplo de criterio documentado**. El alumno puede tomar otras decisiones siempre que las justifique en el README del proyecto.
