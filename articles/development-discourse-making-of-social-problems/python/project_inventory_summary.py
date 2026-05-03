"""
Synthetic Development Project Inventory Summary

Educational Python utility for organizing synthetic development project records.
This script does not interpret real development projects. It demonstrates
transparent research organization using synthetic teaching data.
"""

import csv
from collections import Counter
from pathlib import Path


def load_projects(csv_path: Path) -> list[dict]:
    """Load synthetic development project records."""
    with csv_path.open("r", encoding="utf-8") as file:
        return list(csv.DictReader(file))


def summarize_projects(records: list[dict]) -> dict:
    """Summarize project types, official categories, and sensitivity flags."""
    project_type_counts = Counter(row["project_type"] for row in records)
    category_counts = Counter(row["official_category"] for row in records)
    sensitivity_counts = Counter(row["sensitivity_flag"] for row in records)

    return {
        "project_type_counts": dict(project_type_counts),
        "official_category_counts": dict(category_counts),
        "ethical_sensitivity_counts": dict(sensitivity_counts),
        "interpretive_warning": "Counts organize synthetic examples; they do not explain development without context."
    }


if __name__ == "__main__":
    input_path = Path("articles/development-discourse-making-of-social-problems/data/synthetic_project_inventory.csv")
    records = load_projects(input_path)
    summary = summarize_projects(records)
    print(summary)
