# Evidencias — Proyecto dbt Nexo Commerce

## Autor

Antonio Romero

## Objetivo

Crear, configurar, compilar y ejecutar un proyecto
dbt conectado a PostgreSQL.

## Archivos creados

- `dbt_project.yml`
- `profiles.yml`
- `models/hola_mundo.sql`
- `models/hola_mundo_2.sql`

## Validación de la conexión: dbt debug

Código de salida: 0

```text
10:12:47  Running with dbt=1.8.10
10:12:47  This version of dbt is deprecated and no longer receives regular patches, including for known bugs. We recommend upgrading to a newer supported version of dbt: https://docs.getdbt.com/docs/dbt-versions
10:12:47  dbt version: 1.8.10
10:12:47  python version: 3.12.16
10:12:47  python path: /usr/local/bin/python3.12
10:12:47  os info: Linux-6.18.58.1-microsoft-standard-WSL2-x86_64-with-glibc2.41
10:12:47  Using profiles dir at /home/work/build/dbt_nexo
10:12:47  Using profiles.yml file at /home/work/build/dbt_nexo/profiles.yml
10:12:47  Using dbt_project.yml file at /home/work/build/dbt_nexo/dbt_project.yml
10:12:47  adapter type: postgres
10:12:47  adapter version: 1.8.2
10:12:47  Configuration:
10:12:47    profiles.yml file [OK found and valid]
10:12:47    dbt_project.yml file [OK found and valid]
10:12:47  Required dependencies:
10:12:47   - git [OK found]

10:12:47  Connection:
10:12:47    host: postgres
10:12:47    port: 5432
10:12:47    user: nexo
10:12:47    database: nexo
10:12:47    schema: public
10:12:47    connect_timeout: 10
10:12:47    role: None
10:12:47    search_path: None
10:12:47    keepalives_idle: 0
10:12:47    sslmode: None
10:12:47    sslcert: None
10:12:47    sslkey: None
10:12:47    sslrootcert: None
10:12:47    application_name: dbt
10:12:47    retries: 1
10:12:47  Registered adapter: postgres=1.8.2
10:12:47    Connection test: [OK connection ok]

10:12:47  All checks passed!
```

## Compilación: dbt compile

Código de salida: 0

```text
10:12:51  Running with dbt=1.8.10
10:12:51  This version of dbt is deprecated and no longer receives regular patches, including for known bugs. We recommend upgrading to a newer supported version of dbt: https://docs.getdbt.com/docs/dbt-versions
10:12:51  Registered adapter: postgres=1.8.2
10:12:51  Found 2 models, 433 macros
10:12:51  
10:12:51  Concurrency: 4 threads (target='dev')
10:12:51
```

## Materialización: dbt run

Código de salida: 0

```text
10:12:55  Running with dbt=1.8.10
10:12:55  This version of dbt is deprecated and no longer receives regular patches, including for known bugs. We recommend upgrading to a newer supported version of dbt: https://docs.getdbt.com/docs/dbt-versions
10:12:55  Registered adapter: postgres=1.8.2
10:12:55  Found 2 models, 433 macros
10:12:55  
10:12:56  Concurrency: 4 threads (target='dev')
10:12:56  
10:12:56  1 of 1 START sql view model public.hola_mundo .................................. [RUN]
10:12:56  1 of 1 OK created sql view model public.hola_mundo ............................. [CREATE VIEW in 0.12s]
10:12:56  
10:12:56  Finished running 1 view model in 0 hours 0 minutes and 0.29 seconds (0.29s).
10:12:56  
10:12:56  Completed successfully
10:12:56  
10:12:56  Done. PASS=1 WARN=0 ERROR=0 SKIP=0 TOTAL=1
```

## Validación en PostgreSQL

| Modelo | ID | Project | Materialización |
|---|---:|---|---|
| hola_mundo | 1 | nexo_commerce | VIEW |
| hola_mundo_2 | 2 | segundo_modelo | VIEW |

## Conclusión

El proyecto dbt ha sido configurado correctamente.
La conexión con PostgreSQL, la compilación de los
modelos y su materialización han sido verificadas.
