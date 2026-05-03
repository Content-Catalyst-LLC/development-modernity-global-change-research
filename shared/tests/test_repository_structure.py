from pathlib import Path


def test_readme_exists():
    assert Path("README.md").exists()


def test_development_schema_exists():
    assert Path("shared/schemas/development_research_schema.sql").exists()


def test_ethics_file_exists():
    assert Path("shared/ethics/development-research-confidentiality.md").exists()


def test_project_inventory_script_exists():
    assert Path("articles/development-discourse-making-of-social-problems/python/project_inventory_summary.py").exists()
