# Procesamiento y transformación de datos

Módulo del Máster en Data Engineering. Este es el repositorio del curso: aquí trabajas los notebooks de clase y los entregas en tu rama.

**Sesiones (jueves):** 3, 10 y 17 de diciembre de 2026.
**Caso de estudio:** Nexo Commerce (marketplace ficticio de electrónica y hogar).

## Empieza por aquí

1. **Instala y verifica el entorno** con [`INSTALACION.md`](INSTALACION.md). Hazlo antes de la sesión del 3 de diciembre.
2. **Lee la guía del alumno**: [`evaluacion/GUIA_ALUMNO.md`](evaluacion/GUIA_ALUMNO.md) (calendario, evaluación y recursos).
3. **Levanta el entorno**: `docker compose -f case_study/docker/docker-compose.yml up --build -d`. Jupyter queda en http://localhost:8888.

## Qué hay aquí

| Carpeta | Contenido |
|---|---|
| `blocks/bNN-*/activities/` | Los notebooks de clase, uno por práctica |
| `case_study/` | Datos raw de Nexo Commerce, entorno Docker y proyecto dbt de referencia |
| `evaluacion/` | Guía del alumno |
| `shared/` | Plantillas (contrato de datos, checklist de calidad) |

## Calendario

| Fecha | Sesión | Bloques |
|---|---|---|
| Jueves 3 de diciembre de 2026 | 1 | Fundamentos + Transformación con Python |
| Jueves 10 de diciembre de 2026 | 2 | Transformación con SQL y dbt |
| Jueves 17 de diciembre de 2026 | 3 | Calidad y productivización y cierre del módulo |

En clase trabajas los notebooks guiados, con un bloque corto de teoría antes de cada uno.

## Evaluación

- **30%**: examen tipo test de opción múltiple (aula virtual).
- **70%**: los retos finales de los notebooks, entregados en tu rama.

Sin requisitos ocultos: el reto de cada notebook está en el propio notebook.

## Entrega de los notebooks

```bash
git checkout -b alumno/<tu-nombre>
# ... trabajo en tus notebooks ...
git add .
git commit -m "Retos de los notebooks"
git push origin alumno/<tu-nombre>
```

## Contacto

Dudas del curso en el canal de Discord del máster.
