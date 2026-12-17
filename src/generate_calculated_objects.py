
import argparse
import csv
from pathlib import Path

from generate_dax_catalog import decode_expression


def load_metadata(path, required_columns):
    with path.open(encoding="utf-8-sig", newline="") as file:
        reader = csv.DictReader(file, delimiter="\t")

        if not reader.fieldnames:
            raise ValueError(f"Empty metadata file: {path}")

        reader.fieldnames = [
            name.strip().strip("[]")
            for name in reader.fieldnames
        ]

        missing = required_columns - set(reader.fieldnames)

        if missing:
            raise ValueError(f"Missing columns: {missing}")

        rows = list(reader)

    if not rows:
        raise ValueError(f"No records found: {path}")

    for row in rows:
        if None in row or any(value is None for value in row.values()):
            raise ValueError(f"Malformed metadata row: {path}")

        if not decode_expression(row["DAX Expression"]):
            raise ValueError(f"Missing DAX expression: {path}")

    return rows


def generate_documentation(columns, tables, output_path):
    lines = [
        "# RetailNova — DAX Calculated Objects",
        "",
        "Technical reference for calculated tables and columns.",
        "",
        "This document is generated automatically from Power BI metadata.",
        "",
        "## Summary",
        "",
        f"- **Calculated tables:** {len(tables)}",
        f"- **Calculated columns:** {len(columns)}",
        "",
        "## Calculated Tables",
        "",
    ]

    for table in tables:
        name = table["Table Name"]

        lines.extend([
            f"### {name}",
            "",
            f"- **Storage mode:** {table['Storage Mode']}",
            "",
            "```dax",
            f"{name} =",
            decode_expression(table["DAX Expression"]),
            "```",
            "",
        ])

    lines.extend([
        "---",
        "",
        "## Calculated Columns",
        "",
    ])

    for column in columns:
        lines.extend([
            f"### {column['Home Table']} — {column['Column Name']}",
            "",
            f"- **Home table:** `{column['Home Table']}`",
            f"- **Data type:** `{column['Data Type']}`",
            f"- **Format string:** `{column['Format String'] or 'Default'}`",
            "",
            "```dax",
            f"{column['Column Name']} =",
            decode_expression(column["DAX Expression"]),
            "```",
            "",
        ])

    output_path.parent.mkdir(parents=True, exist_ok=True)

    output_path.write_text(
        "\n".join(lines),
        encoding="utf-8",
    )


def main():
    parser = argparse.ArgumentParser(
        description="Generate DAX calculated objects documentation."
    )

    parser.add_argument("columns", type=Path)
    parser.add_argument("tables", type=Path)
    parser.add_argument("output", type=Path)

    args = parser.parse_args()

    columns = load_metadata(
        args.columns,
        {
            "Home Table",
            "Column Name",
            "Data Type",
            "Format String",
            "DAX Expression",
        },
    )

    tables = load_metadata(
        args.tables,
        {
            "Table Name",
            "Storage Mode",
            "DAX Expression",
        },
    )

    expected_columns = {
        ("DimDate", "Month Start"),
        ("DimOrder", "Target Shipping Days"),
        ("DimOrder", "Shipping Excess Days"),
        ("FactSales", "Discount Band"),
    }

    actual_columns = {
        (row["Home Table"], row["Column Name"])
        for row in columns
    }

    actual_tables = {
        row["Table Name"]
        for row in tables
    }

    if len(columns) != 4 or actual_columns != expected_columns:
        raise ValueError(f"Unexpected calculated columns: {actual_columns}")

    if len(tables) != 1 or actual_tables != {"DimDate"}:
        raise ValueError(f"Unexpected calculated tables: {actual_tables}")

    generate_documentation(columns, tables, args.output)

    print(f"Calculated columns documented: {len(columns)}")
    print(f"Calculated tables documented: {len(tables)}")
    print("Calculated objects validation PASSED")
    print(f"Documentation generated: {args.output}")


if __name__ == "__main__":
    main()
