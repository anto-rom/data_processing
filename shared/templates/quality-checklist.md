# Checklist de calidad de un pipeline de transformación

Plantilla de verificación antes de dar un pipeline por terminado. Cada punto es comprobable con un comando o una lectura del código. Adaptar los detalles al caso, no los criterios.

Relacionado con `shared/templates/data_contract.md` (contrato de datos).

---

## 1. Idempotencia y reproceso

- [ ] La ejecución completa se puede repetir dos veces seguidas sin duplicar filas.
- [ ] Comprobado en directo: doble ejecución y conteo de filas idéntico antes y después.
- [ ] La capa raw queda intacta: ninguna transformación escribe sobre el origen.
- [ ] El reproceso de un periodo concreto no toca el resto de la tabla.

## 2. Estructura por capas

- [ ] Staging, intermediate y marts separados, sin saltos de capa.
- [ ] Staging solo limpia (sin métricas de negocio); marts solo modelan para el consumo.
- [ ] Uso de `source()` en staging y `ref()` entre modelos del proyecto.
- [ ] Convenciones de nombre respetadas: `stg_`, `int_`, `fct_`, `dim_`.

## 3. Tests de calidad

- [ ] `unique` y `not_null` en las claves de las tablas críticas.
- [ ] `accepted_values` en columnas con conjunto conocido (estados, segmentos, países).
- [ ] `relationships` donde haya claves foráneas.
- [ ] `dbt test` pasa sin errores y sin avisos ignorados masivamente.
- [ ] Cada test está justificado: se sabe qué dato real detecta su fallo.

## 4. Validación en la ingesta

- [ ] Esquema validado con Pandera (u otra herramienta) antes de transformar.
- [ ] La validación rechaza datos malos, no solo avisa.
- [ ] Errores de validación legibles: columna, valor y regla incumplida.

## 5. Documentación

- [ ] `dbt docs generate` se ejecuta sin errores.
- [ ] Descripción de cada modelo en `schema.yml`.
- [ ] Descripción de las columnas críticas (mínimo 5 por tabla de negocio).
- [ ] Linaje navegable: se puede trazar un KPI de marts hasta su fuente raw.

## 6. Repositorio y secretos

- [ ] Ninguna credencial en el código ni en Git (solo variables de entorno).
- [ ] `.env.example` documentadas las variables necesarias sin valores reales.
- [ ] `.gitignore` excluye `target/`, `logs/` y salidas generadas.
- [ ] README con decisiones de diseño y su justificación.

## 7. Reproducción

- [ ] Un compañero clona el repo y levanta el entorno solo con el README.
- [ ] El pipeline completo se ejecuta desde cero: ingesta → dbt → tests → docs.
- [ ] No hay pasos manuales no documentados.
- [ ] Los tiempos de ejecución son razonables y se han medido al menos una vez.

## 8. Rendimiento

- [ ] Ningún modelo lee todas las columnas cuando solo necesita unas pocas (`select *` injustificado).
- [ ] Los modelos pesados son incremental o particionados, no full refresh diario.
- [ ] El modelo más lento se ha identificado y se justifica su coste.

---

**Cómo usarlo:** hacerlo en tus entregas de los notebooks y en la revisión de código entre compañeros. Un punto en falso no suspende: lo que se evalúa es que cada punto tenga respuesta.
