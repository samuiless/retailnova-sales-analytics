
import argparse
import csv
import re
from collections import defaultdict
from pathlib import Path


def decode_expression(value):
    escape_map = {
        "\\": "\\",
        "n": "\n",
        "r": "\r",
        "t": "\t",
    }

    decoded = re.sub(
        r"\\([\\nrt])",
        lambda match: escape_map[match.group(1)],
        value,
    )

    return decoded.replace("\r\n", "\n").replace("\r", "\n").strip()


def load_measures(input_path):
    with input_path.open(
        encoding="utf-8-sig",
        newline=""
    ) as file:
        reader = csv.DictReader(file, delimiter="\t")

        if not reader.fieldnames:
            raise ValueError("The metadata file is empty.")

        reader.fieldnames = [
            name.strip().strip("[]")
            for name in reader.fieldnames
        ]

        required_columns = {
            "Home Table",
            "Display Folder",
            "Measure Name",
            "Format String",
            "Description",
            "State",
            "DAX Expression",
        }

        missing_columns = required_columns - set(reader.fieldnames)

        if missing_columns:
            raise ValueError(f"Missing columns: {missing_columns}")

        rows = list(reader)

    if not rows:
        raise ValueError("No measures found.")

    names = set()

    for row in rows:
        if None in row or any(value is None for value in row.values()):
            raise ValueError("Malformed metadata row.")

        name = row["Measure Name"].strip()

        if not name:
            raise ValueError("Missing measure name.")

        if name.casefold() in names:
            raise ValueError(f"Duplicate measure: {name}")

        if row["State"].strip().lower() != "valid":
            raise ValueError(f"Invalid measure: {name}")

        if not decode_expression(row["DAX Expression"]):
            raise ValueError(f"Missing expression: {name}")

        names.add(name.casefold())

    return rows


def generate_catalog(measures, output_path):
    folders = defaultdict(list)

    for measure in measures:
        folder = measure["Display Folder"].strip() or "Uncategorized"
        folders[folder].append(measure)

    lines = [
        "# RetailNova — DAX Measure Catalog",
        "",
        "Technical reference for the RetailNova Power BI semantic model.",
        "",
        "This catalog is generated automatically from exported DAX metadata.",
        "",
        "## Model Summary",
        "",
        f"- **Total measures:** {len(measures)}",
        f"- **Display folders:** {len(folders)}",
        "- **Validation status:** All exported measures are valid.",
        "",
        "## Measure Organization",
        "",
        "| Display Folder | Measures |",
        "|---|---:|",
    ]

    for folder in sorted(folders):
        lines.append(f"| {folder} | {len(folders[folder])} |")

    lines.append(f"| **Total** | **{len(measures)}** |")
    lines.append("")

    for folder in sorted(folders):
        lines.extend([
            "---",
            "",
            f"## {folder}",
            "",
        ])

        for measure in sorted(
            folders[folder],
            key=lambda row: row["Measure Name"].casefold()
        ):
            name = measure["Measure Name"].strip()
            expression = decode_expression(measure["DAX Expression"])

            lines.extend([
                f"### {name}",
                "",
                f"- **Home table:** `{measure['Home Table']}`",
                f"- **Format string:** `{measure['Format String'] or 'Default'}`",
            ])

            description = measure["Description"].strip()

            if description:
                lines.append(f"- **Description:** {description}")

            lines.extend([
                "",
                "```dax",
                f"{name} =",
                expression,
                "```",
                "",
            ])

    output_path.parent.mkdir(parents=True, exist_ok=True)

    output_path.write_text(
        "\n".join(lines),
        encoding="utf-8",
    )

    print(f"Measures documented: {len(measures)}")
    print(f"Display folders: {len(folders)}")
    print(f"Catalog generated: {output_path}")


def main():
    parser = argparse.ArgumentParser(
        description="Generate a Markdown catalog from exported DAX metadata."
    )

    parser.add_argument("input", type=Path)
    parser.add_argument("output", type=Path)

    args = parser.parse_args()

    measures = load_measures(args.input)
    generate_catalog(measures, args.output)


if __name__ == "__main__":
    main()
