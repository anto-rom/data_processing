# E5: Proyecto final: Pipeline de transformación completo

**Peso en la nota:** 70% (el 30% restante son los 5 tests de bloque).
**Se presenta:** en la Sesión 3 (jueves 17 de diciembre de 2026).
**Plazo de entrega:** **31 de diciembre de 2026**.

## Objetivo

Convertir los ficheros crudos de Nexo Commerce en un modelo analítico listo para consumo, con un pipeline por capas, testeado, documentado y reproducible.

## Contexto

Nexo Commerce te ha pasado tres ficheros crudos:

- `customers.csv` (encoding Latin-1, duplicados, fechas mixtas).
- `orders.json` (JSON anidado).
- `transactions.csv` (reembolsos, order_id vacío, monedas mezcladas).

Marta López ha heredado el sistema. Tiene que entregar algo que otra persona pueda clonar, ejecutar y mantener. Tú eres esa persona.

El entorno docker del curso ya está montado. No tienes que configurar infraestructura. Tu trabajo es el **diseño de la transformación**.

## Requisitos

Tu repositorio debe incluir:

1. **Ingesta y limpieza inicial en Python**, con validación de esquema (Pandera).
2. **Proyecto dbt** con las capas `staging`, `intermediate` y `marts` correctamente separadas.
3. **Al menos un modelo incremental** funcionando y verificado ante reejecución.
4. **Batería de tests de calidad** sobre los modelos críticos (dbt tests).
5. **Documentación generada** con descripciones de modelos y columnas.
6. **README breve** con las decisiones de diseño tomadas y su justificación.
7. **Instrucciones para reproducir** el pipeline completo desde cero.

## Tu repositorio y tu rama

El curso vive en el repositorio compartido:

```bash
gh repo clone franciscosanchezoliveredu/data_processing
cd data_processing
git checkout -b alumno/<tu-nombre>
```

Todo el trabajo va en tu rama. El CI (si está configurado) solo se ejecuta en `main` y en ramas `alumno/**`.

## Estado de partida

Hay un `skeleton/` con la estructura mínima y los tests públicos en rojo. Los tests son tu lista de tareas.

```bash
docker compose -f case_study/docker/docker-compose.yml up --build
docker compose exec dbt pytest /home/work/blocks/b05-productivizacion/exercise/tests/ -v
```

## Qué tienes que conseguir

- [ ] Script Python de ingesta que lee los 3 ficheros crudos y los deja en una capa intermedia.
- [ ] Validación Pandera del esquema de customers y transactions.
- [ ] Proyecto dbt con `staging/`, `intermediate/` y `marts/`.
- [ ] Al menos 3 modelos staging, 1 intermediate y 2 marts.
- [ ] Un modelo `incremental` con `unique_key` que pase la prueba de reejecución (dos `dbt run` sin duplicar).
- [ ] Tests dbt: `unique`, `not_null` y `accepted_values` en al menos 3 columnas críticas.
- [ ] `schema.yml` con descripciones de modelo y de al menos 5 columnas.
- [ ] `dbt docs generate` ejecutable.
- [ ] README con: arquitectura elegida, materializaciones y por qué, decisiones de limpieza, cómo ejecutar todo.

## Cómo ejecutar los tests

```bash
# 1. Levantar entorno
docker compose -f case_study/docker/docker-compose.yml up --build -d

# 2. Ejecutar tests públicos
docker compose -f case_study/docker/docker-compose.yml exec dbt \
  pytest /home/work/blocks/b05-productivizacion/exercise/tests/ -v

# 3. Ejecutar el pipeline completo
docker compose -f case_study/docker/docker-compose.yml exec dbt \
  dbt build --project-dir /home/work/case_study/dbt_project
```

## Pistas

- Lee `case_study/data/README.md`: documenta los problemas conocidos de cada fichero.
- El proyecto dbt de referencia está en `case_study/dbt_project/`. Úsalo como guía, no lo copies tal cual.
- La checklist de calidad de `shared/templates/quality-checklist.md` resume todo lo que un pipeline fiable debe pasar.
- La rúbrica pública está en `evaluacion/rubrica.md`. Todo lo evaluado aparece ahí.
- Si algo no queda claro, pregunta en Discord antes de improvisar.

## Evaluación

**Quality Gate:** los tests públicos de `exercise/tests/`. Sin requisitos ocultos: todo lo evaluado se deduce de este enunciado y de la rúbrica.

La rúbrica completa (70%) está en `evaluacion/rubrica.md`. Revísala antes de empezar y durante el desarrollo.

## Entrega

```bash
git add .
git commit -m "E5: pipeline completo de Nexo Commerce"
git push origin alumno/<tu-nombre>
```

Fecha límite: **31 de diciembre de 2026**. El departamento académico podrá ajustar el plazo por fechas navideñas.

## Qué NO se pide

- Infraestructura cloud.
- Orquestador (Airflow, Dagster). Solo preparación para él.
- Streaming ni tiempo real.
- ML ni modelado predictivo.
- Tests de rendimiento formalizados.
