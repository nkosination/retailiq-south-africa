# Analysis 1: Monthly Revenue Trends

## 1. Objective

The objective of this analysis was to examine monthly revenue trends in the Online Retail II dataset.

The analysis investigates:
- Monthly invoice volumes.
- Positive transaction revenue.
- Negative transaction revenue.
- Net transaction revenue.
- Changes in revenue across the observation period.

## 2. Dataset

**Source:** UCI Online Retail II dataset

**Database:** `retailiq`

**Schema:** `staging`

**Table:** `online_retail`

**Observation period:** December 2009 – December 2011

**Currency:** British pounds (GBP)

The analysis uses the cleaned and loaded transaction-level dataset.

## 3. Methodology

PostgreSQL was used to aggregate transaction records by calendar month.

The following SQL functions and techniques were applied:

- `DATE_TRUNC()` to group transactions by month.
- `COUNT(DISTINCT invoice)` to calculate the number of unique invoices.
- `SUM()` to calculate revenue.
- `FILTER (WHERE ...)` to separate positive and negative revenue.
- `ROUND()` to present revenue values to two decimal places.
- `GROUP BY` to aggregate transaction records by month.
- `ORDER BY` to arrange the results chronologically.

### Revenue definitions

**Positive revenue:** Sum of transaction-line revenue greater than zero.

**Negative revenue:** Sum of transaction-line revenue below zero.

**Net revenue:** Sum of all transaction-line revenue, including positive and negative values.

Net revenue represents transaction revenue, not profit.

## 4. Results and Findings

The analysis produced monthly revenue figures and invoice counts for the observation period.

The first six monthly results were:

| Month | Invoices | Positive revenue | Negative revenue | Net revenue |
|---|---:|---:|---:|---:|
| Dec 2009 | 2,330 | £822,483.95 | -£25,835.45 | £796,648.50 |
| Jan 2010 | 1,633 | £651,155.11 | -£28,675.61 | £622,479.50 |
| Feb 2010 | 1,969 | £551,878.30 | -£20,612.93 | £531,265.37 |
| Mar 2010 | 2,367 | £830,915.26 | -£67,668.02 | £763,247.24 |
| Apr 2010 | 1,892 | £678,875.25 | -£90,948.56 | £587,926.69 |
| May 2010 | 2,418 | £657,705.50 | -£44,434.78 | £613,270.72 |

*Note: These are the first six rows of the query output, not the complete observation period.*

### Initial observations

- December 2009 recorded net revenue of £796,648.50 among the first six months shown.
- March 2010 recorded the highest net revenue among these six months, at £763,247.24.
- February 2010 recorded the lowest net revenue among these six months, at £531,265.37.
- April 2010 had the largest negative revenue among these six months, at -£90,948.56.

These observations are limited to the six rows displayed and should not be interpreted as findings for the entire dataset.

## 5. Business Interpretation

Monthly revenue analysis helps a retail business understand how its financial performance changes over time.

It can support:
- Identification of seasonal revenue patterns.
- Monitoring of monthly business performance.
- Comparison of invoice volumes and revenue.
- Identification of months with unusually high negative revenue.
- Planning for inventory and operational requirements.

## 6. Limitations

- The dataset represents a UK-based online retailer, not an actual South African retailer.
- Revenue is measured in GBP.
- Net revenue is not profit because operating expenses and other costs are not included.
- Negative transaction revenue should not automatically be interpreted as confirmed customer returns.
- Invoice counts represent distinct invoice identifiers in each month.

## 7. Output Files

**SQL query:**
`sql/01_monthly_revenue_trends.sql`

**Exported results:**
`reports/sql_analysis/results/monthly_revenue.csv`

**Analysis report:**
`reports/sql_analysis/01_monthly_revenue_trends.md`

## 8. Conclusion

This analysis establishes a monthly view of transaction revenue and invoice activity.

The resulting dataset provides a foundation for time-series visualisation and monthly performance monitoring in the RetailIQ South Africa Power BI dashboard.