# Guía de instalación y verificación del entorno

**Objetivo:** tener el entorno del curso funcionando antes de la sesión del 3 de diciembre de 2026. Tarda unos 15 minutos.

## 1. Requisitos

- Docker y Docker Compose instalados y en marcha.
- Git.
- VS Code o cualquier editor (recomendado).
- No hace falta instalar Python, pandas ni dbt: van dentro de los contenedores.

Comprueba Docker:

```bash
docker --version
docker compose version
```

Si alguno de los dos comandos falla, instala Docker Desktop (macOS, Windows) o Docker Engine + plugin compose (Linux) y vuelve a intentarlo.

## 2. Clonar el repositorio

```bash
gh repo clone franciscosanchezoliveredu/data_processing
# o, sin gh:
git clone https://github.com/franciscosanchezoliveredu/data_processing.git
```

Entra en la carpeta:

```bash
cd data_processing
```

## 3. Levantar el entorno

```bash
docker compose -f case_study/docker/docker-compose.yml up --build -d
```

La primera vez tarda: descarga imágenes e instala dependencias. Los contenedores que suben son `notebook` (Jupyter), `postgres` (base de datos) y `dbt`.

## 4. Verificación

Cuatro comprobaciones. Las cuatro tienen que dar verde.

**Jupyter responde:**

```bash
curl -s -o /dev/null -w "%{http_code}\n" http://localhost:8888
```

Esperado: `200`. También puedes abrir http://localhost:8888 en el navegador.

**PostgreSQL responde:**

```bash
docker compose -f case_study/docker/docker-compose.yml exec postgres pg_isready -U nexo
```

Esperado: `accepting connections`.

**dbt está instalado y conecta:**

```bash
docker compose -f case_study/docker/docker-compose.yml exec dbt dbt --version
docker compose -f case_study/docker/docker-compose.yml exec dbt dbt debug
```

Esperado: `dbt --version` lista `Core` y `Postgres`; `dbt debug` termina con `All checks passed!`.

**Notebooks ejecutan de cero:**

Abre `blocks/b01-fundamentos/activities/notebook1-audit-dataset/notebook1-audit-dataset.ipynb` en Jupyter y ejecuta todas las celdas (Kernel → Restart Kernel and Run All). No debe fallar ninguna celda.

## 5. Problemas típicos

| Síntoma | Causa | Solución |
|---|---|---|
| `port is already allocated` en 5432 o 8888 | Otro servicio usa el puerto | Para el servicio que lo ocupa o cambia el puerto en `docker-compose.yml` |
| `dbt debug` falla en la conexión | PostgreSQL aún arrancando | Espera 10 segundos y repite; el healthcheck retrasa `dbt` hasta que la BD está lista |
| Cambios en `docker-compose.yml` o Dockerfiles no se aplican | Imagen cacheada | Añade `--build` al `up` |
| Postgres arranca con credenciales viejas tras cambiar el compose | Volumen `pgdata` persistente | `docker compose -f case_study/docker/docker-compose.yml down -v` y vuelve a `up --build` (borra los datos de la BD, que son regenerables) |
| `permission denied` al escribir en los volúmenes (Linux) | Permisos de usuario | Ejecuta Docker con permisos de tu usuario o ajusta los uid del volumen |
| Falta memoria en el notebook al ejecutar todos | Proceso anterior sin liberar | Reinicia el kernel antes del `Run All` |

## 6. Parar y reiniciar

```bash
# Parar (los datos de Postgres se conservan):
docker compose -f case_study/docker/docker-compose.yml down

# Parar y borrar los datos de Postgres:
docker compose -f case_study/docker/docker-compose.yml down -v

# Arrancar de nuevo:
docker compose -f case_study/docker/docker-compose.yml up --build -d
```

## 7. Si algo falla

Escribe en el canal del curso el resultado de:

1. `docker compose -f case_study/docker/docker-compose.yml ps`
2. `docker compose -f case_study/docker/docker-compose.yml logs --tail 50 dbt`
3. El paso exacto de la sección 4 que falla.

Con eso se diagnostica casi cualquier problema sin tener que compartir pantalla.
