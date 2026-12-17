# RetailNova — DAX Measure Catalog

Technical reference for the RetailNova Power BI semantic model.

This catalog is generated automatically from exported DAX metadata.

## Model Summary

- **Total measures:** 63
- **Display folders:** 13
- **Validation status:** All exported measures are valid.

## Measure Organization

| Display Folder | Measures |
|---|---:|
| 01 Financial Performance | 3 |
| 02 Orders and Sales Volume | 4 |
| 03 Customer Performance | 4 |
| 04 Repeat Purchases | 4 |
| 05 Customer Retention | 5 |
| 06 Discounts and Profitability | 6 |
| 07 Product Performance | 6 |
| 08 Product Concentration | 6 |
| 09 Shipping Performance | 4 |
| 10 Shipping Compliance | 5 |
| 11 Year-over-Year Analysis | 7 |
| 12 Cumulative Performance | 6 |
| 13 Geographic Performance | 3 |
| **Total** | **63** |

---

## 01 Financial Performance

### Profit Margin %

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Profit Margin % =
DIVIDE(
    [Total Profit],
    [Total Revenue]
)
```

### Total Profit

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Total Profit =
SUM(FactSales[profit])
```

### Total Revenue

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Total Revenue =
SUM(FactSales[sales])
```

---

## 02 Orders and Sales Volume

### Average Order Value

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Average Order Value =
DIVIDE(
    [Total Revenue],
    [Total Orders]
)
```

### Total Order Lines

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Total Order Lines =
COUNTROWS(FactSales)
```

### Total Orders

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Total Orders =
DISTINCTCOUNT(FactSales[order_id])
```

### Units Sold

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Units Sold =
SUM(FactSales[quantity])
```

---

## 03 Customer Performance

### Orders per Customer

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Orders per Customer =
DIVIDE(
    [Total Orders],
    [Total Customers]
)
```

### Profit per Customer

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Profit per Customer =
DIVIDE(
    [Total Profit],
    [Total Customers]
)
```

### Revenue per Customer

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Revenue per Customer =
DIVIDE(
    [Total Revenue],
    [Total Customers]
)
```

### Total Customers

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Total Customers =
COUNTROWS(
    SUMMARIZE(
        FactSales,
        DimOrder[customer_id]
    )
)
```

---

## 04 Repeat Purchases

### Repeat Customer Rate %

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Repeat Customer Rate % =
DIVIDE(
    [Repeat Customers],
    [Total Customers]
)
```

### Repeat Customers

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Repeat Customers =
COUNTROWS(
    FILTER(
        VALUES(DimCustomer[customer_id]),
        CALCULATE([Total Orders]) >= 2
    )
)
```

### Single Purchase Customer Rate %

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Single Purchase Customer Rate % =
DIVIDE(
    [Single Purchase Customers],
    [Total Customers]
)
```

### Single Purchase Customers

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Single Purchase Customers =
COUNTROWS(
    FILTER(
        VALUES(DimCustomer[customer_id]),
        CALCULATE([Total Orders]) = 1
    )
)
```

---

## 05 Customer Retention

### Customer Retention Rate %

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Customer Retention Rate % =
DIVIDE(
    COALESCE([Retained Customers], 0),
    [Previous Year Customers]
)
```

### Non-Returning Customer Rate %

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Non-Returning Customer Rate % =
DIVIDE(
    [Non-Returning Customers],
    [Previous Year Customers]
)
```

### Non-Returning Customers

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Non-Returning Customers =
IF(
    [Previous Year Customers] > 0,
    [Previous Year Customers] - COALESCE([Retained Customers], 0)
)
```

### Previous Year Customers

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Previous Year Customers =
CALCULATE(
    [Total Customers],
    SAMEPERIODLASTYEAR(DimDate[Date])
)
```

### Retained Customers

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Retained Customers =
VAR CurrentCustomers =
    SUMMARIZE(
        FactSales,
        DimOrder[customer_id]
    )
VAR PreviousCustomers =
    CALCULATETABLE(
        SUMMARIZE(
            FactSales,
            DimOrder[customer_id]
        ),
        SAMEPERIODLASTYEAR(DimDate[Date])
    )
RETURN
    COUNTROWS(
        INTERSECT(
            CurrentCustomers,
            PreviousCustomers
        )
    )
```

---

## 06 Discounts and Profitability

### Average Discount %

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Average Discount % =
AVERAGE(FactSales[discount])
```

### Discounted Order Line Rate %

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Discounted Order Line Rate % =
DIVIDE(
    COALESCE([Discounted Order Lines], 0),
    [Total Order Lines]
)
```

### Discounted Order Lines

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Discounted Order Lines =
CALCULATE(
    [Total Order Lines],
    KEEPFILTERS(FactSales[discount] > 0)
)
```

### High Discount Order Lines

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
High Discount Order Lines =
CALCULATE(
    [Total Order Lines],
    KEEPFILTERS(FactSales[discount] >= 0.30)
)
```

### Loss Rate %

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Loss Rate % =
DIVIDE(
    COALESCE([Loss-Making Order Lines], 0),
    [Total Order Lines]
)
```

### Loss-Making Order Lines

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Loss-Making Order Lines =
CALCULATE(
    [Total Order Lines],
    KEEPFILTERS(FactSales[profit] < 0)
)
```

---

## 07 Product Performance

### Break-Even Products

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Break-Even Products =
COUNTROWS(
    FILTER(
        VALUES(FactSales[product_key]),
        CALCULATE([Total Profit]) = 0
    )
)
```

### Loss-Making Product Rate %

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Loss-Making Product Rate % =
DIVIDE(
    COALESCE([Loss-Making Products], 0),
    [Total Products]
)
```

### Loss-Making Products

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Loss-Making Products =
COUNTROWS(
    FILTER(
        VALUES(FactSales[product_key]),
        CALCULATE([Total Profit]) < 0
    )
)
```

### Profitable Product Rate %

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Profitable Product Rate % =
DIVIDE(
    COALESCE([Profitable Products], 0),
    [Total Products]
)
```

### Profitable Products

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Profitable Products =
COUNTROWS(
    FILTER(
        VALUES(FactSales[product_key]),
        CALCULATE([Total Profit]) > 0
    )
)
```

### Total Products

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Total Products =
DISTINCTCOUNT(FactSales[product_key])
```

---

## 08 Product Concentration

### Pareto Share of All Products %

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Pareto Share of All Products % =
DIVIDE(
    [Products Generating 80% of Profit],
    [Total Products]
)
```

### Pareto Share of Profitable Products %

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Pareto Share of Profitable Products % =
DIVIDE(
    [Products Generating 80% of Profit],
    [Profitable Products]
)
```

### Product Profit Erosion %

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Product Profit Erosion % =
DIVIDE(
    -COALESCE([Total Negative Product Profit], 0),
    [Total Positive Product Profit]
)
```

### Products Generating 80% of Profit

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Products Generating 80% of Profit =
VAR ProductProfits =
    FILTER(
        ADDCOLUMNS(
            VALUES(FactSales[product_key]),
            "@ProductProfit", CALCULATE([Total Profit])
        ),
        [@ProductProfit] > 0
    )
VAR TotalPositiveProfit =
    SUMX(
        ProductProfits,
        [@ProductProfit]
    )
VAR TargetProfit =
    TotalPositiveProfit * 0.80
VAR RankedProducts =
    ADDCOLUMNS(
        ProductProfits,
        "@CumulativeProfit",
        VAR CurrentProfit = [@ProductProfit]
        VAR CurrentKey = FactSales[product_key]
        RETURN
            SUMX(
                FILTER(
                    ProductProfits,
                    [@ProductProfit] > CurrentProfit
                        || (
                            [@ProductProfit] = CurrentProfit
                            && FactSales[product_key] <= CurrentKey
                        )
                ),
                [@ProductProfit]
            )
    )
RETURN
    IF(
        TotalPositiveProfit > 0,
        COALESCE(
            COUNTROWS(
                FILTER(
                    RankedProducts,
                    [@CumulativeProfit] < TargetProfit
                )
            ),
            0
        ) + 1
    )
```

### Total Negative Product Profit

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Total Negative Product Profit =
SUMX(
    FILTER(
        VALUES(FactSales[product_key]),
        CALCULATE([Total Profit]) < 0
    ),
    CALCULATE([Total Profit])
)
```

### Total Positive Product Profit

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Total Positive Product Profit =
SUMX(
    FILTER(
        VALUES(FactSales[product_key]),
        CALCULATE([Total Profit]) > 0
    ),
    CALCULATE([Total Profit])
)
```

---

## 09 Shipping Performance

### Average Shipping Days

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Average Shipping Days =
CALCULATE(
    AVERAGE(DimOrder[shipping_days]),
    TREATAS(
        VALUES(FactSales[order_id]),
        DimOrder[order_id]
    )
)
```

### Maximum Shipping Days

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Maximum Shipping Days =
CALCULATE(
    MAX(DimOrder[shipping_days]),
    TREATAS(
        VALUES(FactSales[order_id]),
        DimOrder[order_id]
    )
)
```

### Minimum Shipping Days

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Minimum Shipping Days =
CALCULATE(
    MIN(DimOrder[shipping_days]),
    TREATAS(
        VALUES(FactSales[order_id]),
        DimOrder[order_id]
    )
)
```

### Shipping Mode Order Share %

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Shipping Mode Order Share % =
DIVIDE(
    [Total Orders],
    CALCULATE(
        [Total Orders],
        REMOVEFILTERS(DimOrder[ship_mode])
    )
)
```

---

## 10 Shipping Compliance

### Average Excess Shipping Days

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Average Excess Shipping Days =
CALCULATE(
    AVERAGE(DimOrder[Shipping Excess Days]),
    KEEPFILTERS(DimOrder[Shipping Excess Days] > 0),
    TREATAS(
        VALUES(FactSales[order_id]),
        DimOrder[order_id]
    )
)
```

### Orders Exceeding Shipping Target

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Orders Exceeding Shipping Target =
CALCULATE(
    [Total Orders],
    KEEPFILTERS(DimOrder[Shipping Excess Days] > 0)
)
```

### Orders Within Shipping Target

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Orders Within Shipping Target =
CALCULATE(
    [Total Orders],
    KEEPFILTERS(DimOrder[Shipping Excess Days] == 0)
)
```

### Shipping Exception Rate %

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Shipping Exception Rate % =
DIVIDE(
    COALESCE([Orders Exceeding Shipping Target], 0),
    [Orders Within Shipping Target]
        + [Orders Exceeding Shipping Target]
)
```

### Shipping Target Compliance %

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Shipping Target Compliance % =
DIVIDE(
    COALESCE([Orders Within Shipping Target], 0),
    [Orders Within Shipping Target]
        + [Orders Exceeding Shipping Target]
)
```

---

## 11 Year-over-Year Analysis

### Profit Margin YoY Change (pp)

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Profit Margin YoY Change (pp) =
VAR PreviousMargin =
    CALCULATE(
        [Profit Margin %],
        SAMEPERIODLASTYEAR(DimDate[Date])
    )
RETURN
    IF(
        NOT ISBLANK(PreviousMargin),
        ([Profit Margin %] - PreviousMargin) * 100
    )
```

### Profit Previous Year

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Profit Previous Year =
CALCULATE(
    [Total Profit],
    SAMEPERIODLASTYEAR(DimDate[Date])
)
```

### Profit YoY Change

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Profit YoY Change =
VAR PreviousProfit = [Profit Previous Year]
RETURN
    IF(
        NOT ISBLANK(PreviousProfit),
        [Total Profit] - PreviousProfit
    )
```

### Profit YoY Growth %

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Profit YoY Growth % =
DIVIDE(
    [Profit YoY Change],
    [Profit Previous Year]
)
```

### Revenue Previous Year

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Revenue Previous Year =
CALCULATE(
    [Total Revenue],
    SAMEPERIODLASTYEAR(DimDate[Date])
)
```

### Revenue YoY Change

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Revenue YoY Change =
VAR PreviousRevenue = [Revenue Previous Year]
RETURN
    IF(
        NOT ISBLANK(PreviousRevenue),
        [Total Revenue] - PreviousRevenue
    )
```

### Revenue YoY Growth %

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Revenue YoY Growth % =
DIVIDE(
    [Revenue YoY Change],
    [Revenue Previous Year]
)
```

---

## 12 Cumulative Performance

### Profit MTD

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Profit MTD =
TOTALMTD(
    [Total Profit],
    DimDate[Date]
)
```

### Profit QTD

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Profit QTD =
TOTALQTD(
    [Total Profit],
    DimDate[Date]
)
```

### Profit YTD

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Profit YTD =
TOTALYTD(
    [Total Profit],
    DimDate[Date]
)
```

### Revenue MTD

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Revenue MTD =
TOTALMTD(
    [Total Revenue],
    DimDate[Date]
)
```

### Revenue QTD

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Revenue QTD =
TOTALQTD(
    [Total Revenue],
    DimDate[Date]
)
```

### Revenue YTD

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Revenue YTD =
TOTALYTD(
    [Total Revenue],
    DimDate[Date]
)
```

---

## 13 Geographic Performance

### Loss-Making Markets

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Loss-Making Markets =
VAR Markets =
    ADDCOLUMNS(
        SUMMARIZE(
            FactSales,
            DimOrder[state]
        ),
        "@MarketProfit", CALCULATE([Total Profit])
    )
RETURN
    COUNTROWS(
        FILTER(
            Markets,
            [@MarketProfit] < 0
        )
    ) + 0
```

### Profitable Markets

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Profitable Markets =
VAR Markets =
    ADDCOLUMNS(
        SUMMARIZE(
            FactSales,
            DimOrder[state]
        ),
        "@MarketProfit", CALCULATE([Total Profit])
    )
RETURN
    COUNTROWS(
        FILTER(
            Markets,
            [@MarketProfit] > 0
        )
    ) + 0
```

### Total Markets

- **Home table:** `FactSales`
- **Format string:** `Default`

```dax
Total Markets =
COUNTROWS(
    SUMMARIZE(
        FactSales,
        DimOrder[state]
    )
)
```
