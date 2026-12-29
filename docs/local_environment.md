# Local Development Environment

## Environment

- Host OS: Windows with Docker Desktop and WSL2
- Python (dbt container): 3.12.16
- PostgreSQL: 16
- dbt-core: 1.8.10
- dbt-postgres: 1.8.2
- dbt-duckdb: 1.8.4

## Local port configuration

| Service | Host port | Container port |
|---------|-----------|----------------|
| JupyterLab | 8888 | 8888 |
| PostgreSQL | 15432 | 5432 |

PostgreSQL host port was changed to avoid conflicts
with existing local PostgreSQL instances.

Both services are bound to 127.0.0.1 to restrict
access to the local machine.

Internal Docker networking remains unchanged.

## Validation

- Docker Compose configuration: PASS
- Docker image builds: PASS
- PostgreSQL health check: PASS
- dbt debug: PASS
- Python dependency check: PASS
- JupyterLab HTTP response: PASS (302 redirect)
- Notebook kernel execution: PENDING

## Troubleshooting

An initial setuptools installation failure was
observed during the Docker image build.

Subsequent isolated installation tests and image
builds completed successfully without modifying
the original Dockerfiles.

The root cause could not be confirmed.
