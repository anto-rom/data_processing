FROM python:3.12-slim

WORKDIR /home/work

# Sistema
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    git \
    curl \
    && rm -rf /var/lib/apt/lists/*

# dbt-core + postgres adapter + pytest (para los tests del ejercicio, si aplica)
RUN pip install --no-cache-dir \
    dbt-core~=1.8.0 \
    dbt-postgres~=1.8.0 \
    dbt-duckdb~=1.8.0 \
    pandas \
    pyarrow \
    pytest

WORKDIR /home/work/case_study/dbt_project
