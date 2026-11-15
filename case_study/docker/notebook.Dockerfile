FROM python:3.12-slim

WORKDIR /home/work

# Sistema
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    curl \
    git \
    && rm -rf /var/lib/apt/lists/*

# Dependencias Python del curso (misma lista que shared/templates/pyproject.toml).
# dbt y psycopg2 son necesarios: los notebooks de B3 y B4 ejecutan dbt y
# cargan ficheros en PostgreSQL desde el propio notebook.
RUN pip install --no-cache-dir \
    "pandas>=2.2" \
    "polars>=1.0" \
    "pyarrow>=15.0" \
    "pandera>=0.20" \
    "duckdb>=1.0" \
    "dbt-core~=1.8.0" \
    "dbt-postgres~=1.8.0" \
    "dbt-duckdb~=1.8.0" \
    "psycopg2-binary" \
    "pytest>=8.0" \
    "httpx>=0.27" \
    "jupyterlab>=4.0"

EXPOSE 8888

CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root"]
