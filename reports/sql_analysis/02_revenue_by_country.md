# Analysis 2 — Revenue by Country

## Objective

Analyse geographical revenue distribution across countries to identify the largest markets, compare transaction activity and understand each country's contribution to total net transaction revenue.

## 1. Revenue and transaction activity by country

The analysis grouped transactions by country and calculated:

- Number of distinct invoices.
- Number of transaction lines.
- Positive transaction revenue.
- Negative transaction revenue.
- Net transaction revenue.

The six highest-revenue countries from the results reviewed were:

| Country | Invoices | Transaction lines | Positive revenue | Negative revenue | Net revenue |
|---|---:|---:|---:|---:|---:|
| United Kingdom | 49,108 | 948,321 | £17,410,569.69 | -£1,424,509.35 | £15,986,060.34 |
| EIRE | 806 | 17,667 | £658,767.31 | -£48,813.53 | £609,953.78 |
| Netherlands | 250 | 5,137 | £554,038.09 | -£5,707.39 | £548,330.70 |
| Germany | 1,095 | 17,339 | £425,019.71 | -£13,060.55 | £411,959.16 |
| France | 746 | 14,025 | £350,456.09 | -£28,722.70 | £321,733.39 |
| Australia | 117 | 1,890 | £169,283.46 | -£2,839.04 | £166,444.42 |

The United Kingdom generated the highest net transaction revenue, with £15,986,060.34.

It also accounted for the largest transaction volume, with 948,321 transaction lines and 49,108 distinct invoices.

## 2. Country revenue contribution

The revenue contribution analysis measured each country's net revenue as a percentage of total dataset net transaction revenue.

The six highest-revenue countries had the following contributions:

| Country | Net revenue | Revenue contribution |
|---|---:|---:|
| United Kingdom | £15,986,060.34 | 84.78% |
| EIRE | £609,953.78 | 3.23% |
| Netherlands | £548,330.70 | 2.91% |
| Germany | £411,959.16 | 2.18% |
| France | £321,733.39 | 1.71% |
| Australia | £166,444.42 | 0.88% |

Together, these six countries contributed 95.69% of total dataset net transaction revenue.

The United Kingdom alone contributed 84.78%, demonstrating a strong geographical concentration of revenue.

## 3. Key findings

### United Kingdom dominance

The United Kingdom was the dominant market, generating approximately £15.99 million in net transaction revenue.

Its contribution was substantially higher than that of any other country.

### International markets

EIRE, the Netherlands, Germany and France were the next largest contributors among the countries reviewed.

The Netherlands generated more net revenue than Germany despite having fewer invoices and transaction lines.

This demonstrates that transaction volume alone does not determine revenue performance.

### Negative revenue activity

The United Kingdom had approximately £1.42 million in negative transaction revenue.

This is an important area for further investigation because negative revenue may reflect cancellations, returns or other transaction adjustments.

## Conclusion

The analysis revealed a highly concentrated geographical revenue distribution, with the United Kingdom contributing 84.78% of total net transaction revenue.

Other countries, particularly EIRE, the Netherlands, Germany and France, contributed smaller but meaningful portions of revenue.

These findings highlight the importance of geographical market analysis when evaluating sales performance and identifying opportunities for market diversification.

## Data limitations

- Revenue represents historical net transaction revenue in GBP, not profit.
- Positive and negative revenue values are based on the sign of `line_revenue`.
- Negative revenue does not necessarily represent verified customer returns.
- Country contribution percentages use total dataset net transaction revenue as the denominator.
- The country results shown in this report are the six highest-revenue rows reviewed; the complete country ranking should be retained in the exported CSV.
- The source dataset represents a UK-based online retailer during 2009–2011, so the geographical distribution should not be interpreted as a representation of current market conditions.