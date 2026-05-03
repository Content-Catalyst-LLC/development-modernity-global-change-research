"""
Synthetic Migration and Remittance Summary

Educational Python example for organizing migration and household-effect metadata.
Use synthetic data in public repositories. Real migration data requires careful
consent, anonymization, and confidentiality review.
"""

import csv
from collections import Counter
from pathlib import Path


def load_migration_records(csv_path: Path) -> list[dict]:
    """Load synthetic migration records."""
    with csv_path.open("r", encoding="utf-8") as file:
        return list(csv.DictReader(file))


def summarize_migration(records: list[dict]) -> dict:
    """Summarize migration types and remittance flags."""
    migration_type_counts = Counter(row["migration_type"] for row in records)
    remittance_counts = Counter(row["remittance_flag"] for row in records)
    sensitivity_counts = Counter(row["sensitivity_flag"] for row in records)

    return {
        "migration_type_counts": dict(migration_type_counts),
        "remittance_flag_counts": dict(remittance_counts),
        "ethical_sensitivity_counts": dict(sensitivity_counts),
        "interpretive_warning": "Migration records require contextual interpretation and strong privacy protection."
    }


if __name__ == "__main__":
    input_path = Path("articles/transnationalism-remittances-cross-border-belonging/data/synthetic_migration_remittance_records.csv")
    records = load_migration_records(input_path)
    print(summarize_migration(records))
