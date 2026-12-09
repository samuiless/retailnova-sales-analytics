# RetailNova — Business Analysis Report

## 1. Executive Summary

### Business Objective

This project evaluates historical retail sales performance
to identify revenue growth opportunities, profitability risks,
customer purchasing patterns and operational inefficiencies.

The analysis covers transactions from January 2014 through
December 2017 using PostgreSQL and a validated relational
data model.

### Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Revenue | $2,297,200.86 |
| Total Profit | $286,397.02 |
| Profit Margin | 12.47% |
| Total Orders | 5,009 |
| Unique Customers | 793 |
| Unique Products | 1,894 |
| Units Sold | 37,873 |
| Average Order Value | $458.61 |
| Order Lines | 9,994 |

### Key Business Findings

- Annual revenue increased by approximately 51.41% between
  2014 and 2017.
- Q4 2017 revenue increased by 18.62% compared with Q4 2016,
  while profit declined by 28.03%.
- Discounts of 30% or higher generated combined net losses
  of $135,376.06.
- All 922 order lines with discounts of 50% or higher
  were loss-making.
- Technology was the most profitable product category,
  while Furniture recorded a profit margin of only 2.49%.
- A total of 304 products generated combined net losses
  of $77,092.02.
- The Central region had the lowest regional profit margin
  and the highest average discount.
- Annual customer retention increased from 73.45% to 87.46%
  across the three year-over-year comparisons.
- Approximately 32.52% of orders exceeded assumed
  shipping duration targets.

### Strategic Priorities

1. Review discount policies and introduce profitability safeguards.
2. Investigate underperforming products and geographic markets.
3. Improve customer concentration risk monitoring.
4. Evaluate shipping performance against verified operational targets.
5. Establish recurring KPI monitoring through a BI dashboard.

### Analytical Context

The analysis uses historical sample retail data.
Currency values are assumed to be USD for reporting purposes.

Findings represent descriptive and diagnostic analysis.
Observed relationships do not independently establish causation.


## 2. Sales Performance and Seasonality

SQL reference: `sql/08_sales_trends.sql`

### 2.1 Annual Sales Performance

| Year | Revenue | Profit | Profit Margin | Orders |
|---|---:|---:|---:|---:|
| 2014 | $484,247.50 | $49,543.97 | 10.23% | 969 |
| 2015 | $470,532.51 | $61,618.60 | 13.10% | 1,038 |
| 2016 | $609,205.60 | $81,795.17 | 13.43% | 1,315 |
| 2017 | $733,215.26 | $93,439.27 | 12.74% | 1,687 |

Revenue increased by approximately 51.41% between
2014 and 2017.

Although 2017 achieved the highest annual revenue and
profit, its profit margin declined compared with 2016.

This indicates weaker profitability relative to revenue.

### 2.2 Year-over-Year Growth

| Year | Revenue Growth | Profit Growth |
|---|---:|---:|
| 2014 | N/A | N/A |
| 2015 | -2.83% | +24.37% |
| 2016 | +29.47% | +32.74% |
| 2017 | +20.36% | +14.24% |

In 2015, profit increased despite declining revenue.

In 2017, revenue grew faster than profit, suggesting
that sales growth did not translate proportionally
into additional profitability.

### 2.3 Monthly Seasonality

Across the four-year reporting period:

- November generated the highest cumulative revenue
  of $352,461.07.
- February generated the lowest cumulative revenue
  of $59,751.25.
- December generated the highest cumulative profit
  of $43,369.19.
- February achieved the highest profit margin of 17.23%.
- April recorded the lowest profit margin of 8.41%.

Higher sales volumes do not necessarily correspond
to higher profit margins.

### 2.4 Quarterly Performance

| Year | Q4 Revenue | Share of Annual Revenue |
|---|---:|---:|
| 2014 | $179,627.73 | 37.09% |
| 2015 | $182,297.01 | 38.74% |
| 2016 | $236,098.75 | 38.76% |
| 2017 | $280,054.07 | 38.20% |

The fourth quarter generated the largest share
of annual revenue in every reporting year.

This suggests a recurring seasonal sales pattern.

However, Q4 2017 experienced declining profitability
despite substantial revenue growth, motivating a
separate diagnostic investigation.

### 2.5 Business Recommendations

- Align inventory and staffing plans with observed
  seasonal demand patterns.
- Monitor profitability alongside revenue growth.
- Review promotional performance during peak periods.
- Establish monthly and quarterly KPI monitoring.
- Investigate declining margins before expanding
  promotional activity.

Historical seasonality should inform planning but
should not be treated as a guaranteed forecast.


## 3. Discount and Profitability Analysis

SQL reference: `sql/09_discount_analysis.sql`

### 3.1 Overall Discount Performance

| Discount Band | Order Lines | Revenue | Profit | Margin | Loss Rate |
|---|---:|---:|---:|---:|---:|
| No discount (0%) | 4,798 | $1,087,908.47 | $320,987.60 | 29.51% | 0.00% |
| Low (above 0%, below 20%) | 146 | $81,927.87 | $10,448.17 | 12.75% | 14.38% |
| Moderate (20% to below 30%) | 3,657 | $764,594.37 | $90,337.31 | 11.82% | 13.73% |
| High (30% to below 50%) | 471 | $239,622.87 | -$38,310.58 | -15.99% | 90.45% |
| Very high (50% or above) | 922 | $123,147.28 | -$97,065.48 | -78.82% | 100.00% |

Transactions without discounts achieved the highest
aggregate profit margin of 29.51%.

Both discount bands of 30% or higher generated
negative aggregate profitability.

### 3.2 Financial Impact of High Discounts

Order lines with discounts of 30% or higher:

- Represented 1,393 order lines.
- Accounted for 13.94% of all order lines.
- Generated combined net losses of $135,376.06.
- Included 1,348 loss-making order lines.
- Accounted for approximately 72.05% of all
  loss-making order lines.

All 922 order lines with discounts of 50% or higher
generated negative profit.

This identifies excessive discounting as a significant
observed profitability risk.

### 3.3 Discount Performance by Product Category

| Category | No Discount | Low Discount | Moderate Discount | High Discount | Very High Discount |
|---|---:|---:|---:|---:|---:|
| Furniture | 22.71% | 11.50% | 2.89% | -19.25% | -75.48% |
| Office Supplies | 29.52% | 25.12% | 16.32% | N/A | -119.27% |
| Technology | 33.96% | 24.39% | 14.62% | -8.78% | -50.83% |

Values represent aggregate profit margins.

Furniture demonstrated particularly weak profitability
under moderate discounts.

Office Supplies recorded the lowest profit margin
under very high discounts.

No Office Supplies transactions were recorded in
the discount band of 30% to below 50%.

### 3.4 Business Recommendations

- Introduce profitability checks for discounts of
  30% or higher.
- Require additional approval for discounts of
  50% or higher.
- Establish category-specific discount guidelines.
- Monitor promotional profitability alongside revenue.
- Investigate products with recurring negative margins.
- Evaluate promotional effectiveness using incremental
  profit rather than revenue alone.

### 3.5 Analytical Limitations

The association between discount levels and profitability
does not establish causation.

Product costs, product mix, customer characteristics,
regional pricing and promotional objectives may also
influence profitability.

Controlled promotional experiments and additional
cost information would support stronger conclusions.


## 4. Product Performance Analysis

SQL reference: `sql/10_product_analysis.sql`

### 4.1 Product Category Performance

| Category | Revenue | Profit | Profit Margin |
|---|---:|---:|---:|
| Technology | $836,154.03 | $145,454.95 | 17.40% |
| Office Supplies | $719,047.03 | $122,490.80 | 17.04% |
| Furniture | $741,999.80 | $18,451.27 | 2.49% |

Technology generated the highest revenue and profit.

Furniture generated substantial revenue but achieved
a significantly lower profit margin than the other
two categories.

Revenue alone is therefore insufficient for evaluating
product category performance.

### 4.2 Product Subcategory Performance

| Rank | Subcategory | Profit | Profit Margin |
|---|---|---:|---:|
| 1 | Copiers | $55,617.82 | 37.20% |
| 2 | Phones | $44,515.73 | 13.49% |
| 3 | Accessories | $41,936.64 | 25.05% |
| 4 | Paper | $34,053.57 | 43.39% |
| 5 | Binders | $30,221.76 | 14.86% |
| 6 | Chairs | $26,590.17 | 8.10% |
| 7 | Storage | $21,278.83 | 9.51% |
| 8 | Appliances | $18,138.01 | 16.87% |
| 9 | Furnishings | $13,059.14 | 14.24% |
| 10 | Envelopes | $6,964.18 | 42.27% |
| 11 | Art | $6,527.79 | 24.07% |
| 12 | Labels | $5,546.25 | 44.42% |
| 13 | Machines | $3,384.76 | 1.79% |
| 14 | Fasteners | $949.52 | 31.40% |
| 15 | Supplies | -$1,189.10 | -2.55% |
| 16 | Bookcases | -$3,472.56 | -3.02% |
| 17 | Tables | -$17,725.48 | -8.56% |

Three of the 17 product subcategories generated
negative aggregate profitability.

Tables represented the least profitable subcategory.

Machines also warrant investigation, generating
$189,238.63 in revenue but achieving a profit
margin of only 1.79%.

Labels achieved the highest subcategory profit
margin of 44.42%.

### 4.3 Product Profitability Classification

| Classification | Products | Product Share | Revenue | Profit |
|---|---:|---:|---:|---:|
| Profitable | 1,584 | 83.63% | $1,719,137.92 | $363,489.04 |
| Break-even | 6 | 0.32% | $27,494.70 | $0.00 |
| Loss-making | 304 | 16.05% | $550,568.25 | -$77,092.02 |

Loss-making products generated approximately 24%
of total revenue while recording an aggregate
profit margin of -14.00%.

Their combined losses offset approximately 21.21%
of the profit generated by profitable products.

### 4.4 Product Profit Concentration (Pareto Analysis)

The analysis identified:

- 1,894 unique product records.
- 1,584 profitable products.
- $363,489.04 in total positive product profit.
- 347 products generating at least 80% of positive
  product profit.

These 347 products represented:

- 21.91% of profitable products.
- 18.32% of all product records.

The findings demonstrate a strong concentration
of positive profit within a relatively small
proportion of the product portfolio.

Positive product profit is used as the denominator
because including negative profits would distort
the cumulative profit concentration analysis.

### 4.5 Business Recommendations

- Prioritize availability and monitoring of
  high-contribution profitable products.
- Investigate pricing and discount policies for
  Tables, Bookcases and Supplies.
- Review product profitability before expanding
  promotional activity.
- Evaluate low-margin, high-revenue products
  such as Machines.
- Establish recurring product profitability reviews.

### 4.6 Analytical Limitations

Historical negative profitability does not necessarily
justify discontinuing a product.

Customer acquisition, complementary purchases,
supplier agreements and strategic assortment
considerations may influence product decisions.

Additional inventory, procurement and operational
cost data would support more comprehensive
portfolio optimization.


## 5. Geographic Performance Analysis

SQL reference: `sql/11_geographic_analysis.sql`

### 5.1 Regional Performance

| Region | Revenue | Profit | Margin | Average Discount | Orders |
|---|---:|---:|---:|---:|---:|
| West | $725,457.82 | $108,418.45 | 14.94% | 10.93% | 1,611 |
| East | $678,781.24 | $91,522.78 | 13.48% | 14.54% | 1,401 |
| South | $391,721.91 | $46,749.43 | 11.93% | 14.73% | 822 |
| Central | $501,239.89 | $39,706.36 | 7.92% | 24.04% | 1,175 |

The West region achieved the highest revenue,
profit and profit margin.

The Central region generated more revenue than
the South but achieved lower profit.

Central also recorded the highest average discount
and the lowest regional profit margin.

### 5.2 State-Level Performance

The dataset contains 49 observed geographic markets,
including the District of Columbia.

The five most profitable markets were:

| Market | Profit |
|---|---:|
| California | $76,381.39 |
| New York | $74,038.55 |
| Washington | $33,402.65 |
| Michigan | $24,463.19 |
| Virginia | $18,597.95 |

Ten geographic markets generated negative
aggregate profitability.

| Market | Profit | Average Discount | Profit Margin |
|---|---:|---:|---:|
| Texas | -$25,729.36 | 37.02% | -15.12% |
| Ohio | -$16,971.38 | 32.49% | -21.69% |
| Pennsylvania | -$15,559.96 | 32.86% | -13.35% |
| Illinois | -$12,607.89 | 39.00% | -15.73% |
| North Carolina | -$7,490.91 | 28.35% | -13.47% |
| Colorado | -$6,527.86 | 31.65% | -20.33% |
| Tennessee | -$5,341.69 | 29.13% | -17.42% |
| Arizona | -$3,427.92 | 30.36% | -9.72% |
| Florida | -$3,399.30 | 29.93% | -3.80% |
| Oregon | -$1,190.47 | 28.87% | -6.83% |

All ten loss-making markets recorded average
discounts above 28%.

This suggests that regional discount exposure
warrants further investigation.

### 5.3 Business Recommendations

- Prioritize profitability reviews in Texas, Ohio,
  Pennsylvania and Illinois.
- Investigate regional pricing and discount policies.
- Compare profitable and unprofitable markets
  within the same region.
- Monitor regional profit margins alongside revenue.
- Evaluate whether successful practices from
  profitable markets can be applied elsewhere.

### 5.4 Analytical Limitations

Geographic differences may reflect product mix,
customer composition and regional pricing strategies.

The analysis does not contain independent information
about local competition, market size or regional
operating costs.

Customers may purchase across multiple regions.
Regional distinct customer counts should therefore
not be added to calculate total unique customers.


## 6. Customer Performance and Retention

SQL reference: `sql/12_customer_analysis.sql`

### 6.1 Customer Segment Performance

| Segment | Customers | Orders | Revenue | Profit | Margin |
|---|---:|---:|---:|---:|---:|
| Consumer | 409 | 2,586 | $1,161,401.35 | $134,119.21 | 11.55% |
| Corporate | 236 | 1,514 | $706,146.37 | $91,979.13 | 13.03% |
| Home Office | 148 | 909 | $429,653.15 | $60,298.68 | 14.03% |

Consumer represented the largest customer segment
and generated the highest total revenue and profit.

Home Office achieved the highest profit margin.

### 6.2 Customer Value

| Segment | Average Order Value | Revenue per Customer | Profit per Customer | Orders per Customer |
|---|---:|---:|---:|---:|
| Consumer | $449.11 | $2,839.61 | $327.92 | 6.32 |
| Corporate | $466.41 | $2,992.15 | $389.74 | 6.42 |
| Home Office | $472.67 | $2,903.06 | $407.42 | 6.14 |

Corporate achieved the highest revenue per customer
and average order frequency.

Home Office achieved the highest average order value
and profit per customer.

These findings demonstrate that the largest customer
segment is not necessarily the most valuable
on a per-customer basis.

### 6.3 Repeat Purchasing Behavior

| Segment | Customers | Single-Purchase Customers | Repeat Customers | Repeat Rate |
|---|---:|---:|---:|---:|
| Home Office | 148 | 1 | 147 | 99.32% |
| Consumer | 409 | 6 | 403 | 98.53% |
| Corporate | 236 | 5 | 231 | 97.88% |
| Overall | 793 | 12 | 781 | 98.49% |

Repeat customers represented 98.49% of all
observed customers during the four-year period.

Repeat purchase behavior is measured across the
entire dataset and should not be confused with
annual customer retention.

### 6.4 Annual Customer Retention

| Period | Base Customers | Retained | Non-Returning | Retention Rate |
|---|---:|---:|---:|---:|
| 2014–2015 | 595 | 437 | 158 | 73.45% |
| 2015–2016 | 573 | 452 | 121 | 78.88% |
| 2016–2017 | 638 | 558 | 80 | 87.46% |

Annual retention increased by 14.01 percentage points
between the first and final comparison periods.

The number of non-returning customers declined
from 158 to 80.

A retained customer is defined as a customer
who purchased in both consecutive calendar years.

### 6.5 Business Recommendations

- Develop segment-specific customer strategies.
- Investigate opportunities to increase profitability
  within the Consumer segment.
- Evaluate targeted offers for high-value customers.
- Monitor annual retention and repeat purchasing.
- Establish customer concentration risk indicators.
- Investigate changes in purchasing behavior
  before classifying customers as lost.

### 6.6 Analytical Limitations

Customer lifetime value cannot be reliably estimated
from this dataset alone.

The dataset does not contain customer acquisition
costs, marketing expenses or complete customer
relationship histories.

A customer without a purchase in a subsequent
period is not necessarily permanently churned.

Repeat purchase rates may also be influenced by
the characteristics of the sample dataset.


## 7. Shipping and Operational Performance

SQL reference: `sql/13_shipping_analysis.sql`

### 7.1 Shipping Mode Performance

| Shipping Mode | Orders | Order Share | Average Shipping Days | Profit Margin |
|---|---:|---:|---:|---:|
| Same Day | 264 | 5.27% | 0.05 | 12.38% |
| First Class | 787 | 15.71% | 2.19 | 13.93% |
| Second Class | 964 | 19.25% | 3.23 | 12.51% |
| Standard Class | 2,994 | 59.77% | 5.00 | 12.08% |

Standard Class was the most frequently used
shipping mode, representing 59.77% of orders.

First Class achieved the highest aggregate
profit margin among shipping modes.

Shipping duration measures the elapsed time between
order placement and recorded shipment.

It does not measure delivery time to the customer.

### 7.2 Assumed Shipping Target Compliance

For analytical purposes, the following illustrative
shipping duration targets were established:

| Shipping Mode | Target Days | Within Target | Exceeding Target | Compliance |
|---|---:|---:|---:|---:|
| Same Day | 0 | 252 | 12 | 95.45% |
| First Class | 2 | 471 | 316 | 59.85% |
| Second Class | 3 | 567 | 397 | 58.82% |
| Standard Class | 5 | 2,090 | 904 | 69.81% |
| Overall | N/A | 3,380 | 1,629 | 67.48% |

A total of 1,629 orders exceeded their assumed
shipping duration target, representing 32.52%
of all orders.

Standard Class accounted for approximately 55.49%
of all observed shipping exceptions.

Second Class recorded the highest exception rate
at 41.18%.

These targets are analytical assumptions and
are not verified service-level agreements.

### 7.3 Seasonal Shipping Performance

| Month | Orders | Average Shipping Days | Exceptions | Exception Rate |
|---|---:|---:|---:|---:|
| January | 178 | 4.10 | 55 | 30.90% |
| February | 162 | 4.15 | 55 | 33.95% |
| March | 354 | 3.78 | 106 | 29.94% |
| April | 343 | 4.08 | 105 | 30.61% |
| May | 369 | 3.95 | 105 | 28.46% |
| June | 364 | 3.97 | 132 | 36.26% |
| July | 338 | 3.85 | 106 | 31.36% |
| August | 341 | 3.98 | 116 | 34.02% |
| September | 688 | 3.97 | 238 | 34.59% |
| October | 417 | 3.82 | 134 | 32.13% |
| November | 753 | 3.99 | 236 | 31.34% |
| December | 702 | 3.99 | 241 | 34.33% |

November recorded the highest cumulative order volume.

June recorded the highest exception rate despite
having substantially lower order volume than November.

### 7.4 Demand and Shipping Performance Correlation

Pearson correlation coefficients were calculated
across 48 individual calendar months.

| Relationship | Correlation | Interpretation |
|---|---:|---|
| Order volume vs. average shipping duration | -0.1526 | Very weak negative |
| Order volume vs. shipping exception rate | 0.1302 | Very weak positive |

The observed results do not indicate a strong
linear relationship between monthly order volume
and shipping performance.

Shipping exceptions cannot be attributed solely
to higher monthly demand based on this analysis.

### 7.5 Business Recommendations

- Establish verified shipping performance targets.
- Investigate operational exceptions by shipping mode.
- Prioritize Standard Class because it contributes
  the largest number of shipping exceptions.
- Review Second Class because it has the highest
  observed exception rate.
- Monitor workload, staffing and dispatch performance.
- Collect delivery timestamps and shipping cost data.

### 7.6 Analytical Limitations

The analysis measures shipment rather than delivery.

Shipping costs, warehouse capacity, staffing levels,
carrier performance and promised delivery dates
are unavailable.

The assumed targets do not establish actual late
deliveries or contractual service violations.

Correlation coefficients measure linear association
and do not establish causation or statistical significance
without additional analysis.


## 8. Diagnostic Investigation: Q4 2017 Profitability Decline

SQL references:

- `sql/14_q4_profitability_investigation.sql`
- `sql/15_binders_profitability_investigation.sql`

### 8.1 Business Problem

Q4 2017 achieved substantial revenue growth
compared with Q4 2016.

However, this growth was accompanied by a significant
decline in profit and profit margin.

The objective of this investigation was to identify
the main observed contributors to the decline.

### 8.2 Overall Q4 Performance

| Metric | Q4 2016 | Q4 2017 |
|---|---:|---:|
| Revenue | $236,098.75 | $280,054.07 |
| Profit | $38,139.86 | $27,448.73 |
| Profit Margin | 16.15% | 9.80% |
| Order Lines | 918 | 1,219 |
| Average Discount | 14.69% | 15.88% |
| Very High Discount Lines | 76 | 112 |
| Loss-Making Lines | 160 | 242 |
| Loss Rate | 17.43% | 19.85% |

Key changes:

- Revenue increased by approximately 18.62%.
- Profit decreased by approximately 28.03%.
- Profit margin declined by 6.35 percentage points.
- Total profit declined by $10,691.13.

### 8.3 Discount Band Contribution

| Discount Band | Q4 2016 Profit | Q4 2017 Profit |
|---|---:|---:|
| No discount | $44,293.38 | $37,737.63 |
| Low discount | $1,066.46 | $650.84 |
| Moderate discount | $7,461.74 | $13,269.84 |
| High discount | -$3,040.58 | -$6,235.62 |
| Very high discount | -$11,641.14 | -$17,973.97 |

Combined losses from discounts of 30% or higher
increased from $14,681.72 to $24,209.59.

However, profitability also declined among transactions
without discounts.

The Q4 profit decline cannot therefore be explained
exclusively by high-discount transactions.

### 8.4 Product Category Contribution

| Category | Q4 2016 Profit | Q4 2017 Profit | Profit Change |
|---|---:|---:|---:|
| Office Supplies | $20,833.65 | $9,424.19 | -$11,409.46 |
| Furniture | $3,503.82 | -$974.10 | -$4,477.92 |
| Technology | $13,802.39 | $18,998.64 | +$5,196.25 |
| Overall | $38,139.86 | $27,448.73 | -$10,691.13 |

Office Supplies generated the largest negative
contribution to the overall profit change.

Technology partially offset the losses recorded
by the other two categories.

### 8.5 Office Supplies Subcategory Contribution

| Subcategory | Profit Change |
|---|---:|
| Binders | -$12,687.61 |
| Appliances | -$596.81 |
| Envelopes | -$142.45 |
| Labels | -$107.64 |
| Fasteners | +$22.58 |
| Art | +$161.61 |
| Supplies | +$185.01 |
| Storage | +$441.66 |
| Paper | +$1,314.19 |

Binders generated the largest negative contribution
to Office Supplies profitability.

Its profit decline exceeded the overall Office
Supplies decline because other subcategories
partially offset its losses.

### 8.6 Binders Performance

| Metric | Q4 2016 | Q4 2017 |
|---|---:|---:|
| Order Lines | 155 | 185 |
| Orders | 130 | 162 |
| Units Sold | 622 | 778 |
| Revenue | $28,849.52 | $22,165.99 |
| Profit | $10,488.90 | -$2,198.71 |
| Average Selling Price | $46.38 | $28.49 |
| Average Discount | 32.45% | 36.92% |
| Very High Discount Share | 30.97% | 38.38% |
| Loss Rate | 30.97% | 38.38% |
| Profit Margin | 36.36% | -9.92% |

Although more units were sold in Q4 2017,
both revenue and profitability declined.

The lower average selling price and weaker
unit profitability motivated further decomposition.

### 8.7 Revenue Change Decomposition

Revenue change was decomposed into:

- Volume effect: change in units sold multiplied
  by the previous period's average selling price.
- Average selling price effect: change in average
  selling price multiplied by current period volume.

| Component | Revenue Change |
|---|---:|
| Volume Effect | +$7,235.57 |
| Average Selling Price Effect | -$13,919.11 |
| Net Revenue Change | -$6,683.54 |

The positive volume effect was more than offset
by the negative average selling price effect.

The decomposition reconciled to the actual
revenue change.

### 8.8 Profit Change Decomposition

Profit change was decomposed into:

- Volume effect: change in units sold multiplied
  by the previous period's profit per unit.
- Unit profitability effect: change in profit
  per unit multiplied by current period volume.

| Component | Profit Change |
|---|---:|
| Volume Effect | +$2,630.66 |
| Unit Profitability Effect | -$15,318.26 |
| Net Profit Change | -$12,687.61 |

The deterioration in profit per unit more than
offset the positive contribution from higher
sales volume.

Calculations were performed using unrounded
intermediate values.

Displayed components may differ from displayed
totals by one cent because of rounding.

### 8.9 Unit Economics

| Metric | Q4 2016 | Q4 2017 |
|---|---:|---:|
| Average Selling Price | $46.38 | $28.49 |
| Implied Cost per Unit | $29.52 | $31.32 |
| Profit per Unit | $16.86 | -$2.83 |

Average selling price declined by approximately $17.89,
while implied cost per unit increased by approximately $1.80.

The reduction in average selling price was the
larger arithmetic contributor to the deterioration
in unit profitability.

Implied cost is calculated as revenue minus recorded
profit and is not independently verified accounting cost.

Changes in product mix may also influence average
selling prices and implied unit costs.

### 8.10 Regional Contribution

| Region | Q4 2016 Profit | Q4 2017 Profit |
|---|---:|---:|
| Central | $5,587.30 | -$4,447.95 |
| East | $1,735.20 | $401.79 |
| South | -$146.07 | -$1,150.71 |
| West | $3,312.47 | $2,998.16 |

The Central region generated the largest profit
decline of approximately $10,035.25.

This represented approximately 79.09% of the
overall Binders profit decline.

Central's average discount increased from
37.14% to 47.27%.

Its profit margin declined from 48.02%
to -65.30%.

### 8.11 Central Region State-Level Investigation

Three states represented the largest negative
contributions within the Central region.

| State | Q4 2016 Profit | Q4 2017 Profit | Profit Change |
|---|---:|---:|---:|
| Michigan | $4,978.90 | $235.73 | -$4,743.17 |
| Illinois | -$15.48 | -$3,244.86 | -$3,229.38 |
| Texas | -$113.54 | -$2,604.73 | -$2,491.19 |

Michigan generated substantially lower revenue
despite recording no discounts in either period.

Illinois and Texas recorded average discounts
of 80% in both comparison periods.

In Q4 2017, increased sales activity in these
high-discount markets accompanied larger losses.

Illinois and Texas generated combined Q4 2017
Binder losses of $5,849.59.

These results indicate two distinct observed
profitability challenges:

1. Reduced high-margin revenue in Michigan.
2. Expanded loss-making sales in Illinois and Texas.

### 8.12 Michigan Customer Concentration

Further investigation identified significant
customer concentration in Michigan's Binders sales.

| Metric | Result |
|---|---:|
| Q4 2016 Binders Revenue | $9,959.48 |
| Q4 2017 Binders Revenue | $494.93 |
| Q4 2016 Purchasing Customers | 3 |
| Q4 2017 Purchasing Customers | 6 |
| Customers Purchasing in Both Periods | 0 |
| Largest Q4 2016 Customer Revenue | $9,892.74 |
| Largest Customer Revenue Share | 99.33% |

One customer generated approximately 99.33%
of Michigan's Q4 2016 Binders revenue and did
not make a corresponding purchase in Q4 2017.

This demonstrates significant historical customer
concentration within the examined product,
geographic and time-period combination.

It does not establish that the customer permanently
churned or stopped purchasing other products.

Customer names and identifiers are omitted
from this report.

### 8.13 Diagnostic Conclusion

The investigation identified several observed
contributors to the Q4 2017 profitability decline:

- Increased aggregate losses from high-discount sales.
- Reduced profitability among non-discounted sales.
- Significant deterioration in Office Supplies profitability.
- A substantial decline in Binders unit profitability.
- Concentration of Binders losses in the Central region.
- Reduced high-margin Binders revenue in Michigan.
- Increased loss-making sales in Illinois and Texas.
- Significant customer concentration in Michigan's
  Q4 2016 Binders revenue.

The findings demonstrate that revenue growth alone
is insufficient to evaluate business performance.

Different underlying commercial patterns can
produce similar profitability outcomes.

The identified contributions are descriptive
and arithmetic rather than independently proven
causal relationships.

### 8.14 Business Recommendations

- Investigate the commercial purpose of 80% discounts
  in Illinois and Texas.
- Establish product-level margin safeguards.
- Review Binders pricing and product mix.
- Monitor unusually concentrated customer revenue.
- Investigate major changes in customer purchasing.
- Compare promotional outcomes using profit
  rather than revenue alone.
- Introduce recurring quarterly profitability reviews.


## 9. Recommended Business Action Plan

### 9.1 Prioritized Recommendations

| Priority | Business Area | Recommended Action | Suggested Owner |
|---|---|---|---|
| High | Discount Management | Review discounts of 30% or higher | Pricing and Finance |
| High | Discount Management | Introduce approval controls for very high discounts | Sales Management |
| High | Product Profitability | Investigate Tables, Bookcases and Supplies | Category Management |
| High | Geographic Profitability | Review loss-making markets, particularly Texas and Illinois | Regional Sales |
| High | Binders Profitability | Investigate pricing, product mix and unit economics | Category Management |
| Medium | Customer Risk | Monitor customer revenue concentration | CRM and Sales |
| Medium | Customer Retention | Establish annual retention monitoring | CRM and Analytics |
| Medium | Shipping Performance | Validate targets and investigate exceptions | Operations |
| Medium | Seasonal Planning | Align resources with observed demand patterns | Operations and Planning |
| Ongoing | Business Intelligence | Establish recurring KPI dashboards and reviews | BI and Finance |

Suggested owners are hypothetical business functions
rather than confirmed organizational stakeholders.

### 9.2 Proposed Implementation Schedule

#### First 30 Days

- Validate product cost and pricing information.
- Review high-discount transactions.
- Investigate the largest loss-making product groups.
- Confirm shipping targets with operational stakeholders.
- Establish agreed KPI definitions.

#### Days 31–60

- Design and pilot category-specific discount controls.
- Conduct regional profitability reviews.
- Develop customer concentration monitoring.
- Investigate product assortment opportunities.
- Implement recurring dashboard reporting.

#### Days 61–90

- Evaluate the results of pilot interventions.
- Compare profitability and revenue outcomes.
- Assess potential effects on customer retention.
- Refine operational and commercial policies.
- Establish ongoing performance review procedures.

The proposed schedule is illustrative and has not
been implemented or evaluated using the dataset.

### 9.3 Success Measurement

Recommended monitoring indicators include:

- Total revenue and profit.
- Overall and category-level profit margins.
- High-discount transaction share.
- High-discount loss rate.
- Product-level profitability.
- Regional profit margins.
- Average order value.
- Customer retention.
- Customer revenue concentration.
- Shipping duration.
- Verified shipping target compliance.

Improvement targets should be established with
stakeholders after validating costs, operational
constraints and business objectives.

No financial improvement or future savings are
claimed without further evidence.


## 10. KPI Definitions and Analytical Methodology

### 10.1 Financial KPIs

| KPI | Definition |
|---|---|
| Total Revenue | Sum of recorded sales |
| Total Profit | Sum of recorded profit |
| Profit Margin | Total profit divided by total revenue |
| Average Order Value | Total revenue divided by distinct orders |
| Average Selling Price | Total revenue divided by units sold |
| Profit per Unit | Total profit divided by units sold |
| Implied Cost | Recorded sales minus recorded profit |
| Average Discount | Arithmetic mean of order-line discount percentages |
| Loss Rate | Negative-profit order lines divided by all order lines |
| Revenue Share | Group revenue divided by total revenue |
| Year-over-Year Growth | Change relative to the preceding year's value |

Percentage-based KPIs are multiplied by 100
for reporting.

Profit margins are calculated from aggregated
profit and revenue rather than averaging
individual transaction margins.

### 10.2 Customer KPIs

| KPI | Definition |
|---|---|
| Unique Customers | Distinct customer identifiers |
| Repeat Customer | Customer with more than one distinct order |
| Repeat Customer Rate | Repeat customers divided by unique customers |
| Annual Retention Rate | Customers purchasing in consecutive years divided by base-year customers |
| Revenue per Customer | Total revenue divided by unique customers |
| Profit per Customer | Total profit divided by unique customers |
| Orders per Customer | Distinct orders divided by unique customers |

### 10.3 Product KPIs

| KPI | Definition |
|---|---|
| Unique Products | Distinct internal product keys |
| Profitable Product | Product with positive aggregate profit |
| Break-even Product | Product with zero aggregate profit |
| Loss-Making Product | Product with negative aggregate profit |
| Profit Concentration | Cumulative share of positive product profit |

Internal product keys are used because source product
identifiers do not uniquely identify every observed
product record.

### 10.4 Operational KPIs

| KPI | Definition |
|---|---|
| Shipping Duration | Recorded ship date minus order date |
| Average Shipping Duration | Mean order-level shipping duration |
| Target Compliance Rate | Orders within assumed target divided by total orders |
| Exception Rate | Orders exceeding assumed target divided by total orders |
| Average Excess Days | Mean days above target among exceeding orders |

Shipping calculations use order-level aggregation
to avoid weighting orders by their number of order lines.

### 10.5 Analytical Techniques

The SQL analysis employed:

- Aggregation and grouping.
- Conditional aggregation using FILTER.
- CASE expressions.
- Common Table Expressions (CTEs).
- Window functions.
- Ranking functions.
- Year-over-year comparisons using LAG.
- Cumulative profit concentration.
- Consecutive-year customer retention analysis.
- Volume and unit-economics decomposition.
- Pearson correlation analysis.
- Multi-dimensional diagnostic investigation.

### 10.6 Data Granularity

The primary analytical dataset contains
9,994 individual order lines.

An order may contain multiple products.

Order-based KPIs therefore use distinct order
identifiers or explicit order-level aggregation.

Distinct customer and order counts are not
necessarily additive across product categories,
geographic markets or other overlapping groups.


## 11. Data Quality, Reproducibility and Limitations

### 11.1 Data Quality Validation

The dataset was cleaned using Python and pandas
before being loaded into PostgreSQL.

Validation checks included:

- Missing value detection.
- Row identifier uniqueness.
- Date conversion and validation.
- Shipping duration validation.
- Postal code standardization.
- Financial reconciliation.
- Row-level reconciliation.
- Referential integrity.
- Analytical view validation.

The cleaned dataset contains 9,994 records
and 22 columns.

### 11.2 Database Reproducibility

A separate PostgreSQL test database was created
to validate the reproducibility of the database
initialization and data-loading process.

The schema initialization, staging table creation,
core table creation, data loading and analytics
view scripts were executed successfully.

Final validation confirmed:

- 793 customers.
- 5,009 orders.
- 1,894 product records.
- 9,994 order items.
- Financial reconciliation.
- Row-level reconciliation.
- Referential integrity.
- Analytics data quality.

Additional architecture details are available in
`docs/database_architecture.md`.

### 11.3 Analytical Reproducibility

The exploratory SQL analysis was consolidated
into nine reusable SQL scripts.

All 31 saved analytical queries were executed
and validated against previously established
analytical benchmarks.

The SQL scripts are version-controlled using Git.

### 11.4 General Analytical Limitations

The analysis is subject to the following limitations:

- The dataset represents historical sample retail data
  from 2014 through 2017.
- Findings may not generalize to current retail conditions.
- Currency is assumed to be USD.
- Product costs are not independently available.
- Recorded profit may not represent complete
  organizational operating profit.
- Inventory and procurement information is unavailable.
- Customer acquisition costs and marketing expenses
  are unavailable.
- Shipping costs and actual delivery timestamps
  are unavailable.
- Shipping targets are illustrative assumptions.
- Correlations do not establish causal relationships.
- Historical patterns do not guarantee future outcomes.
- Customer non-return does not establish permanent churn.
- Small geographic or customer groups may produce
  unstable results.
- Independently rounded financial values may differ
  from displayed aggregate totals by small amounts.

### 11.5 Dataset Usage and Privacy

The project uses the Sample Superstore dataset.

The dataset's redistribution license has not yet
been independently verified.

Raw and processed dataset files should not be
included in the public repository unless appropriate
redistribution permission is confirmed.

Customer names and identifiers should not be
published in project reports or dashboard screenshots.

The public portfolio should emphasize aggregated
analytical findings, SQL methodology, documentation
and reproducible processing workflows.


## 12. SQL Analysis Reference

| File | Purpose | Analytical Queries |
|---|---|---:|
| `07_executive_kpis.sql` | Executive KPI calculation | 1 |
| `08_sales_trends.sql` | Annual, monthly and quarterly sales analysis | 5 |
| `09_discount_analysis.sql` | Discount and profitability analysis | 2 |
| `10_product_analysis.sql` | Product profitability and Pareto analysis | 4 |
| `11_geographic_analysis.sql` | Regional and state-level performance | 2 |
| `12_customer_analysis.sql` | Customer segmentation and retention | 3 |
| `13_shipping_analysis.sql` | Shipping performance and correlation | 4 |
| `14_q4_profitability_investigation.sql` | Quarterly profitability investigation | 4 |
| `15_binders_profitability_investigation.sql` | Detailed Binders diagnostic investigation | 6 |
| Total | | 31 |

All nine analytical SQL scripts were successfully
validated against the established project results.


## 13. Final Conclusion

The RetailNova Sales Analytics project demonstrates
an end-to-end approach to retail business intelligence.

The project combines:

- Business problem definition.
- Data exploration and cleaning.
- Python-based data preparation.
- Relational database design.
- PostgreSQL data loading and validation.
- Advanced SQL analytical techniques.
- Financial and operational KPI development.
- Diagnostic profitability investigation.
- Business recommendations.
- Technical documentation and version control.

The analysis identified substantial historical revenue
growth alongside important profitability challenges.

Excessive discount exposure, loss-making products,
regional profitability differences and customer
concentration emerged as key areas for investigation.

The Q4 2017 diagnostic investigation demonstrated
the importance of examining revenue, sales volume,
pricing, product profitability and customer behavior
together rather than evaluating individual KPIs
in isolation.

The validated analytical dataset and reusable SQL
scripts provide a foundation for interactive
business intelligence reporting and recurring
performance monitoring.

The next project phase will translate these findings
into a visual business intelligence dashboard.
