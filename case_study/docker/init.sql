-- Inicialización del esquema de Nexo Commerce para dbt.
-- Se ejecuta automáticamente al arrancar postgres por primera vez.

CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS intermediate;
CREATE SCHEMA IF NOT EXISTS marts;
