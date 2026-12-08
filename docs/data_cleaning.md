
# Data Cleaning and Quality Validation

## Dataset Overview

- Dataset: Sample Superstore
- Original records: 9,994
- Original columns: 21
- Reporting period: January 3, 2014 – December 30, 2017
- Processing tool: Python and pandas

## Data Quality Checks

| Check | Result |
|---|---|
| Missing values | 0 |
| Duplicate Row IDs | 0 |
| Negative shipping durations | 0 |
| Postal codes shorter than five digits (before cleaning) | 449 |

## Data Transformations

### Date Conversion
Converted Order Date and Ship Date from strings
to datetime using the MM/DD/YYYY format.

### Shipping Lead Time
Created Shipping Days by subtracting Order Date
from Ship Date.

### Postal Code Standardization
Converted Postal Code from integer to string.
Applied zero-padding to restore five-character
US ZIP code formatting.

## Output

File: data/processed/superstore_cleaned.csv

- Records: 9,994
- Columns: 22
- Encoding: UTF-8

## Validation

The exported file was reloaded and checked.

- Row count matched the original.
- Expected columns were present.
- Postal code formatting passed validation.
- Revenue totals matched within numerical tolerance.
- Profit totals matched within numerical tolerance.

## Known Limitations

- Postal code formatting does not guarantee
  geographic correctness.
- Matching financial totals does not guarantee
  every individual record is unchanged.
- The dataset's redistribution license still
  requires verification.
