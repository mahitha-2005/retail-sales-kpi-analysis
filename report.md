# Retail KPI report

All data are fictional. Amounts are in INR. Reports cover all sales except the explicitly filtered detail report.

## Report 1: Filtered detail

| sale_id | sale_date | product_name | quantity | unit_price | sale_value |
| --- | --- | --- | --- | --- | --- |
| 1 | 2026-01-01 | Notebook | 2 | 60 | 120 |
| 3 | 2026-01-03 | Mouse | 1 | 500 | 500 |
| 8 | 2026-01-08 | Keyboard | 1 | 800 | 800 |
| 10 | 2026-01-10 | Pen | 10 | 20 | 200 |
| 13 | 2026-01-13 | Notebook | 1 | 60 | 60 |

## Report 2: Top sales

| sale_id | product_name | sale_value |
| --- | --- | --- |
| 12 | Keyboard | 1600 |
| 7 | Mouse | 1000 |
| 15 | Mouse | 1000 |
| 4 | Keyboard | 800 |
| 8 | Keyboard | 800 |

## Report 3: Overall KPIs

| revenue | units | sales_count | average_sale_value |
| --- | --- | --- | --- |
| 7240 | 42 | 15 | 482.67 |

## Report 4: Regional KPIs

| region_name | revenue | units | sales_count | average_sale_value |
| --- | --- | --- | --- | --- |
| East | 2100 | 10 | 4 | 525.0 |
| North | 1680 | 15 | 5 | 336.0 |
| South | 3380 | 13 | 5 | 676.0 |
| Unknown | 80 | 4 | 1 | 80.0 |

## Report 5: Category revenue

| category_name | revenue | sales_count |
| --- | --- | --- |
| Stationery | 1040 | 8 |
| Electronics | 6200 | 7 |
| Accessories | 0 | 0 |

## Report 6: Product performance

| product_name | sales_count | units | revenue |
| --- | --- | --- | --- |
| Notebook | 4 | 10 | 600 |
| Pen | 4 | 22 | 440 |
| Mouse | 4 | 6 | 3000 |
| Keyboard | 3 | 4 | 3200 |
| Pouch | 0 | 0 | 0 |
| Bottle | 0 | 0 | 0 |

## Report 7: Group threshold

| region_name | revenue |
| --- | --- |
| South | 3380 |
| East | 2100 |

## Report 8: Monthly revenue

| sale_month | revenue |
| --- | --- |
| 2026-01 | 7240 |

## Verification

- Invalid foreign key: rejected (PASS)
- Negative price: rejected (PASS)
- categories: 3 rows
- products: 6 rows
- sales: 15 rows
- Control totals: INR 7240, 42 units, 15 sale rows. Regional revenue, units and counts reconcile; category and product revenue also reconcile.
- Manual checks: sale 1 = 2 × 60 = 120; sale 6 = 4 × 20 = 80; sale 12 = 2 × 800 = 1600. All passed. 
- Average sale value = 7240/15 = INR 482.67; denominator is sale rows, not units or customers.
- HAVING filters aggregated regional revenue after GROUP BY; WHERE filters individual rows before aggregation.

## Findings

- South leads regional revenue with INR 3380.
- Electronics leads category revenue with INR 6200.
- Pouch and Bottle have zero recorded sales; this does not prove lack of demand or available inventory.
- Unknown region revenue is INR 80 and remains included in totals.
