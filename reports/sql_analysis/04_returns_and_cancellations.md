# Analysis 4 — Returns and Cancellations

## Objective

Analyse cancellation and negative-quantity transactions to understand their frequency, overlap, financial impact and potential data-quality issues.

The analysis also investigates unusual negative-quantity records to determine whether they represent conventional customer returns or other inventory and transaction adjustments.

## 1. Transaction classification summary

The dataset contained 1,033,036 transaction lines.

| Classification | Transaction lines | Percentage |
|---|---:|---:|
| Cancellations | 19,104 | 1.85% |
| Negative-quantity records | 22,496 | 2.18% |
| Adjustments | 6 | 0.00% |
| Zero-price records | 6,014 | 0.58% |
| Negative-price records | 5 | 0.00% |

The percentages represent the proportion of all transaction lines. The classifications are not mutually exclusive and should not be added together.

## 2. Overlap between cancellations and negative-quantity records

The overlap analysis produced the following results:

| Classification | Transaction lines |
|---|---:|
| Both cancellation and negative quantity | 19,103 |
| Cancellation only | 1 |
| Negative quantity only | 3,393 |
| Neither | 1,010,539 |
| **Total** | **1,033,036** |

Almost all cancellation records were also classified as negative-quantity records.

This demonstrates why cancellation and negative-quantity classifications must be analysed separately and why their counts cannot simply be added together.

## 3. Financial impact

The transaction records were divided into four mutually exclusive categories.

| Category | Lines | Net quantity | Positive revenue | Negative revenue | Net revenue |
|---|---:|---:|---:|---:|---:|
| Cancellation and return | 19,103 | -476,820 | NULL | -£1,462,424.18 | -£1,462,424.18 |
| Return only | 3,393 | -569,314 | NULL | NULL | £0.00 |
| Cancellation only | 1 | 1 | £373.57 | NULL | £373.57 |
| Neither | 1,010,539 | 11,455,912 | £20,476,260.45 | -£158,676.14 | £20,317,584.31 |

The combined net revenue reconciles to the dataset's total net transaction revenue of £18,855,533.70.

The cancellation-and-return category had a net negative revenue impact of approximately £1.46 million.

An important finding was that the return-only category contained negative quantities but zero recorded revenue. This required further investigation.

## 4. Investigation of negative-quantity records

The 3,393 negative-quantity records that were not classified as cancellations had the following characteristics:

| Measure | Result |
|---|---:|
| Total transaction lines | 3,393 |
| Negative-quantity lines | 3,393 |
| Positive-quantity lines | 0 |
| Negative-revenue lines | 0 |
| Positive-revenue lines | 0 |
| Zero-revenue lines | 3,393 |
| Missing-revenue lines | 0 |
| Total net revenue | £0.00 |

The descriptions associated with these records included:

- Unknown product
- Check
- Damages
- Damaged
- Missing
- Sold as set on dotcom
- Thrown away
- Unsaleable, destroyed
- Smashed
- Given away

The most frequent description was "Unknown product", with 2,633 transaction lines, covering 2,046 distinct stock codes.

These descriptions suggest that some records may represent inventory corrections, damaged or discarded stock, goods given away, invoicing corrections or other operational adjustments rather than conventional customer returns.

These interpretations are investigative observations, not confirmed classifications.

## Conclusion

The analysis identified substantial overlap between cancellation and negative-quantity records. It also highlighted a group of negative-quantity transactions with zero revenue that could not be treated as conventional customer returns without further investigation.

The financial analysis showed that the cancellation-and-return category had a negative net transaction revenue impact of approximately £1.46 million.

The findings demonstrate the importance of understanding transaction flags, investigating unusual records and avoiding assumptions based solely on negative quantities.

## Data limitations

- The original `is_return` flag identifies all records with negative quantities, not exclusively verified customer returns.
- The `is_cancellation` flag is based on invoice numbers beginning with the letter C.
- The `is_adjustment` flag is based on invoice numbers beginning with the letter A.
- Cancellation and negative-quantity classifications overlap.
- Descriptions provide clues about unusual records but do not confirm their operational meaning.
- Revenue represents historical transaction revenue in GBP, not profit.
- NULL values in filtered revenue columns indicate that no qualifying positive- or negative-revenue records were present in that category. They should not automatically be interpreted as missing financial data.