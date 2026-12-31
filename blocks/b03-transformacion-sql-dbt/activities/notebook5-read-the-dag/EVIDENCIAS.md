# Evidencias — DAG de Nexo Commerce

## Autor

Antonio Romero

## Objetivo

Analizar las dependencias del proyecto dbt,
validar su orden topológico e identificar
el impacto potencial de fallos.

## Resumen del proyecto

| indicador | total |
| --- | --- |
| Modelos | 8 |
| Fuentes | 4 |
| Nodos | 12 |
| Aristas | 8 |
| Raíces funcionales | 3 |
| Hojas funcionales | 2 |
| Modelos aislados | 2 |
| Fuentes sin consumidores | 1 |

## Diagrama de dependencias

```mermaid
graph TD
    subgraph RAW["RAW"]
        customers["customers"]
        order_items["order_items"]
        orders["orders"]
        transactions["transactions"]
    end
    subgraph STAGING["STAGING"]
        stg_customers["stg_customers"]
        stg_orders["stg_orders"]
        stg_transactions["stg_transactions"]
    end
    subgraph INTERMEDIATE["INTERMEDIATE"]
        int_orders_enriched["int_orders_enriched"]
    end
    subgraph MARTS["MARTS"]
        dim_customers["dim_customers"]
        fct_orders["fct_orders"]
    end
    subgraph AUXILIARES["AUXILIARES"]
        hola_mundo["hola_mundo"]
        hola_mundo_2["hola_mundo_2"]
    end
    customers --> stg_customers
    int_orders_enriched --> dim_customers
    int_orders_enriched --> fct_orders
    orders --> stg_orders
    stg_customers --> dim_customers
    stg_orders --> int_orders_enriched
    stg_transactions --> int_orders_enriched
    transactions --> stg_transactions
```

## Interpretación del DAG

1. Los modelos más upstream son stg_customers,
stg_orders y stg_transactions, porque consumen
directamente las fuentes RAW.
2. int_orders_enriched integra pedidos y pagos
y genera métricas reutilizables.
3. Las hojas funcionales son dim_customers
y fct_orders, destinadas al consumo analítico.
4. Si falla stg_customers, no se reconstruye
dim_customers.
5. fct_orders e int_orders_enriched pueden
continuar porque no dependen de stg_customers.

## Orden topológico

| posicion | modelo_o_fuente |
| --- | --- |
| 0 | customers |
| 1 | hola_mundo |
| 2 | hola_mundo_2 |
| 3 | order_items |
| 4 | orders |
| 5 | transactions |
| 6 | stg_customers |
| 7 | stg_orders |
| 8 | stg_transactions |
| 9 | int_orders_enriched |
| 10 | dim_customers |
| 11 | fct_orders |

## Matriz de impacto de fallos

| modelo | dependientes_directos | total_afectados | modelos_afectados |
| --- | --- | --- | --- |
| stg_orders | 1 | 3 | dim_customers, fct_orders, int_orders_enriched |
| stg_transactions | 1 | 3 | dim_customers, fct_orders, int_orders_enriched |
| int_orders_enriched | 2 | 2 | dim_customers, fct_orders |
| stg_customers | 1 | 1 | dim_customers |
| dim_customers | 0 | 0 |  |
| fct_orders | 0 | 0 |  |
| hola_mundo | 0 | 0 |  |
| hola_mundo_2 | 0 | 0 |  |

## Controles de calidad

| indicador | errores |
| --- | --- |
| Dependencias desconocidas | 0 |
| Aristas duplicadas | 0 |
| Errores de orden topológico | 0 |
| Nombres de nodos duplicados | 0 |
| Nodos ausentes del orden topológico | 0 |
| Dependencias de stg_orders incorrectas | 0 |
| Dependencias de stg_customers incorrectas | 0 |

## Observaciones

- Raíces funcionales:
  stg_customers, stg_orders, stg_transactions.
- Hojas funcionales:
  dim_customers, fct_orders.
- Modelos aislados:
  hola_mundo, hola_mundo_2.
- Fuentes sin consumidores:
  order_items.

## Limitaciones

- El DAG representa dependencias declaradas en dbt.
- No garantiza por sí solo la calidad de los datos.
- No incluye necesariamente dependencias externas.
- El análisis de impacto es estructural y no
  constituye una simulación real de ejecución.
- Los modelos auxiliares se mantienen para
  conservar los ejercicios anteriores.

## Conclusión

El grafo de dependencias se ha generado
automáticamente desde manifest.json.

El orden topológico es válido y permite
identificar los modelos afectados directa
o indirectamente por una incidencia.

Todos los controles estructurales del DAG
han sido superados.
