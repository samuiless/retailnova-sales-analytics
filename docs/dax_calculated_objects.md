# RetailNova — DAX Calculated Objects

Technical reference for calculated tables and columns.

This document is generated automatically from Power BI metadata.

## Summary

- **Calculated tables:** 1
- **Calculated columns:** 4

## Calculated Tables

### DimDate

- **Storage mode:** Import

```dax
DimDate =
ADDCOLUMNS(
    CALENDAR(
        DATE(YEAR(MIN(DimOrder[order_date])), 1, 1),
        DATE(YEAR(MAX(DimOrder[order_date])), 12, 31)
    ),
    "Year", YEAR([Date]),
    "Quarter Number", QUARTER([Date]),
    "Quarter", "Q" & QUARTER([Date]),
    "Month Number", MONTH([Date]),
    "Month Name", FORMAT([Date], "MMMM", "en-US"),
    "Month Short", FORMAT([Date], "MMM", "en-US"),
    "Year Month", FORMAT([Date], "yyyy-MM"),
    "Year Month Sort", YEAR([Date]) * 100 + MONTH([Date]),
    "Year Quarter", YEAR([Date]) & "-Q" & QUARTER([Date]),
    "Year Quarter Sort", YEAR([Date]) * 10 + QUARTER([Date]),
    "Day", DAY([Date]),
    "Day of Week Number", WEEKDAY([Date], 2),
    "Day of Week", FORMAT([Date], "dddd", "en-US"),
    "Is Weekend", WEEKDAY([Date], 2) >= 6
)
```

---

## Calculated Columns

### DimDate — Month Start

- **Home table:** `DimDate`
- **Data type:** `Date`
- **Format string:** `MMM yyyy`

```dax
Month Start =
DATE(
    YEAR(DimDate[Date]),
    MONTH(DimDate[Date]),
    1
)
```

### DimOrder — Shipping Excess Days

- **Home table:** `DimOrder`
- **Data type:** `Integer`
- **Format string:** `0`

```dax
Shipping Excess Days =
IF(
    NOT ISBLANK(DimOrder[Target Shipping Days]),
    MAX(
        0,
        DimOrder[shipping_days]
            - DimOrder[Target Shipping Days]
    )
)
```

### DimOrder — Target Shipping Days

- **Home table:** `DimOrder`
- **Data type:** `Integer`
- **Format string:** `0`

```dax
Target Shipping Days =
SWITCH(
    DimOrder[ship_mode],
    "Same Day", 0,
    "First Class", 2,
    "Second Class", 3,
    "Standard Class", 5,
    BLANK()
)
```

### FactSales — Discount Band

- **Home table:** `FactSales`
- **Data type:** `Text`
- **Format string:** `Default`

```dax
Discount Band =
SWITCH(
    TRUE(),
    FactSales[discount] = 0, "1. No discount",
    FactSales[discount] < 0.20, "2. Low discount",
    FactSales[discount] < 0.30, "3. Moderate discount",
    FactSales[discount] < 0.50, "4. High discount",
    "5. Very high discount"
)
```
