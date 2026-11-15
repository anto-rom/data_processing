"""Tests públicos del proyecto final E5.

Verifican que el repositorio del alumno contiene los artefactos mínimos
exigidos en el enunciado. No evalúan la calidad del SQL, solo la estructura
y la presencia de los componentes requeridos.

Ejecutar desde la raíz del repo, dentro del contenedor dbt:

    pytest blocks/b05-productivizacion/exercise/tests/ -v
"""

from __future__ import annotations

import re
from pathlib import Path

import pytest

# Raíz del repositorio del alumno (dentro del contenedor: /home/work)
REPO_ROOT = Path(__file__).resolve().parents[4]

# Rutas relativas a la raíz
SKELETON = REPO_ROOT / "blocks" / "b05-productivizacion" / "exercise" / "skeleton"
INGESTION_DIR = SKELETON / "ingestion"
DBT_DIR = SKELETON / "dbt_project"
TESTS_DIR = SKELETON / "tests"


# ---------------------------------------------------------------------------
# Estructura mínima
# ---------------------------------------------------------------------------

def test_structure() -> None:
    """El skeleton del ejercicio existe y tiene la estructura mínima."""
    assert SKELETON.is_dir(), f"No existe {SKELETON}"
    assert INGESTION_DIR.is_dir(), "Falta carpeta ingestion/"
    assert DBT_DIR.is_dir(), "Falta carpeta dbt_project/"


def test_ingestion_script() -> None:
    """Hay al menos un script .py de ingesta."""
    py_files = list(INGESTION_DIR.glob("*.py"))
    assert py_files, "No hay scripts .py en ingestion/"


def test_pandera_validation() -> None:
    """Al menos un script de ingesta importa o usa pandera."""
    py_files = list(INGESTION_DIR.glob("*.py"))
    assert py_files, "No hay scripts .py para validar"
    uses_pandera = False
    for f in py_files:
        content = f.read_text(encoding="utf-8")
        if "pandera" in content.lower():
            uses_pandera = True
            break
    assert uses_pandera, (
        "Ningún script de ingesta usa pandera. "
        "Añade validación de esquema con Pandera."
    )


# ---------------------------------------------------------------------------
# Proyecto dbt
# ---------------------------------------------------------------------------

def test_dbt_project() -> None:
    """El proyecto dbt tiene dbt_project.yml."""
    project_yml = DBT_DIR / "dbt_project.yml"
    assert project_yml.is_file(), f"No existe {project_yml}"
    content = project_yml.read_text(encoding="utf-8")
    assert "name:" in content, "dbt_project.yml no tiene nombre de proyecto"


def test_dbt_layers() -> None:
    """Hay modelos en staging, intermediate y marts."""
    for layer in ("staging", "intermediate", "marts"):
        layer_dir = DBT_DIR / "models" / layer
        assert layer_dir.is_dir(), f"Falta carpeta models/{layer}/"
        sql_files = list(layer_dir.glob("*.sql"))
        assert sql_files, f"No hay modelos .sql en models/{layer}/"


def test_incremental_model() -> None:
    """Al menos un modelo declara materialized='incremental'."""
    all_sql = list(DBT_DIR.glob("models/**/*.sql"))
    assert all_sql, "No hay modelos .sql"
    found = False
    for f in all_sql:
        content = f.read_text(encoding="utf-8")
        if re.search(r"materialized\s*=\s*['\"]incremental['\"]", content):
            found = True
            break
    assert found, (
        "Ningún modelo es incremental. "
        "Configura al menos uno con materialized='incremental' y unique_key."
    )


def test_dbt_tests_defined() -> None:
    """Hay tests declarados en un schema.yml o similar."""
    schema_files = list(DBT_DIR.glob("models/**/schema.yml")) + list(
        DBT_DIR.glob("models/**/*.yml")
    )
    assert schema_files, "No hay ficheros .yml en models/ con tests"
    has_tests = False
    for f in schema_files:
        content = f.read_text(encoding="utf-8")
        if re.search(r"\btests:\b", content):
            has_tests = True
            break
    assert has_tests, "Ningún schema.yml declara tests"


def test_documentation() -> None:
    """Hay descripciones de modelos en la documentación."""
    schema_files = list(DBT_DIR.glob("models/**/*.yml"))
    assert schema_files, "No hay schema.yml con descripciones"
    has_desc = False
    for f in schema_files:
        content = f.read_text(encoding="utf-8")
        if "description:" in content:
            has_desc = True
            break
    assert has_desc, (
        "No hay descripciones de modelos o columnas. "
        "Añade description: en schema.yml."
    )


# ---------------------------------------------------------------------------
# README y reproducción
# ---------------------------------------------------------------------------

def test_readme() -> None:
    """Hay README con decisiones de diseño e instrucciones."""
    # Buscar README en la raíz del ejercicio o del skeleton
    candidates = [
        SKELETON / "README.md",
        REPO_ROOT / "README.md",
    ]
    readme = next((p for p in candidates if p.is_file()), None)
    assert readme, "No hay README.md en el proyecto"

    content = readme.read_text(encoding="utf-8").lower()
    # Debe mencionar decisiones y cómo ejecutar
    assert any(
        word in content for word in ("decisión", "decision", "justific")
    ), "El README no documenta decisiones de diseño"
    assert any(
        word in content for word in ("ejecut", "docker", "dbt run", "reproduc")
    ), "El README no incluye instrucciones de reproducción"


# ---------------------------------------------------------------------------
# Compilación de dbt (requiere entorno levantado)
# ---------------------------------------------------------------------------

def test_dbt_compiles() -> None:
    """dbt compile pasa sin errores. Requiere contenedor y postgres."""
    import shutil
    import subprocess

    if not shutil.which("dbt"):
        pytest.skip("dbt no está en el PATH (ejecutar dentro del contenedor)")

    cmd = ["dbt", "compile", "--project-dir", str(DBT_DIR)]
    # Si el alumno ha puesto su profiles.yml en el proyecto (como indica el
    # skeleton), se usa ese; si no, se respeta el DBT_PROFILES_DIR del entorno.
    if (DBT_DIR / "profiles.yml").is_file():
        cmd += ["--profiles-dir", str(DBT_DIR)]

    result = subprocess.run(
        cmd,
        capture_output=True,
        text=True,
        timeout=120,
    )
    assert result.returncode == 0, (
        f"dbt compile falló:\nstdout:\n{result.stdout}\n"
        f"stderr:\n{result.stderr}"
    )
