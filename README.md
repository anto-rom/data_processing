# Procesamiento y transformación de datos

Módulo del Máster en Data Engineering. Este es el repositorio del curso: aquí trabajas los notebooks de clase y entregas el proyecto final en tu rama.

**Sesiones (jueves):** 3, 10 y 17 de diciembre de 2026.
**Entrega del proyecto:** 31 de diciembre de 2026.
**Caso de estudio:** Nexo Commerce (marketplace ficticio de electrónica y hogar).

## Empieza por aquí

1. **Instala y verifica el entorno** con [`INSTALACION.md`](INSTALACION.md). Hazlo antes de la sesión del 3 de diciembre.
2. **Lee la guía del alumno**: [`evaluacion/GUIA_ALUMNO.md`](evaluacion/GUIA_ALUMNO.md) (calendario, evaluación y recursos).
3. **Levanta el entorno**: `docker compose -f case_study/docker/docker-compose.yml up --build -d`. Jupyter queda en http://localhost:8888.

## Qué hay aquí

| Carpeta | Contenido |
|---|---|
| `blocks/bNN-*/activities/` | Los notebooks de clase, uno por práctica |
| `blocks/b05-productivizacion/exercise/` | Enunciado, skeleton y tests públicos del proyecto final |
| `case_study/` | Datos crudos de Nexo Commerce, entorno Docker y proyecto dbt de referencia |
| `evaluacion/` | Guía del alumno y rúbrica pública |
| `shared/` | Plantillas (contrato de datos, checklist de calidad) |

## Calendario

| Fecha | Sesión | Bloques |
|---|---|---|
| Jueves 3 de diciembre de 2026 | 1 | Fundamentos + Transformación con Python |
| Jueves 10 de diciembre de 2026 | 2 | Transformación con SQL y dbt |
| Jueves 17 de diciembre de 2026 | 3 | Calidad y productivización + briefing del proyecto |
| 31 de diciembre de 2026 | Entrega | Proyecto final |

En clase trabajas los notebooks guiados, con un bloque corto de teoría antes de cada uno.

## Evaluación

- **30%**: 5 tests de bloque de opción múltiple (CertiDevs).
- **70%**: proyecto práctico individual (`blocks/b05-productivizacion/exercise/`).

Sin requisitos ocultos: todo lo evaluado está en el enunciado y en `evaluacion/rubrica.md`.

## Entrega del proyecto

```bash
git checkout -b alumno/<tu-nombre>
# ... trabajo en tu rama ...
git add .
git commit -m "E5: pipeline completo de Nexo Commerce"
git push origin alumno/<tu-nombre>
```

Los tests públicos son tu Quality Gate:

```bash
docker compose -f case_study/docker/docker-compose.yml exec dbt \
  pytest /home/work/blocks/b05-productivizacion/exercise/tests/ -v
```

## Contacto

Dudas del curso en el canal de Discord del máster.
