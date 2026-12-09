# Analysis 3 — Product Performance

## Objective

Analyse product-level sales performance to identify high-volume and high-revenue products, investigate negative-quantity activity and identify inconsistencies in product descriptions.

## 1. Top products by gross quantity

The analysis ranked products according to their total positive quantities, while separately measuring negative quantities and net quantities.

The top products included:

| Stock code | Product description | Gross units sold | Negative quantity units | Net quantity |
|---|---|---:|---:|---:|
| 84077 | World War 2 Gliders Assorted Designs | 106,250 | 1,704 | 104,546 |
| 85123A | White Hanging Heart T-Light Holder | 98,208 | 4,085 | 94,123 |
| 85099B | Jumbo Bag Red Retrospot | 96,764 | 2,613 | 94,151 |
| 21212 | Pack of 72 Retrospot Cake Cases | 94,884 | 1,110 | 93,774 |
| 22197 | Small Popcorn Holder | 88,993 | 11,024 | 77,969 |
| 23843 | Paper Craft, Little Birdie | 80,995 | 80,995 | 0 |
| 84879 | Assorted Colour Bird Ornament | 80,090 | 1,112 | 78,978 |
| 23166 | Medium Ceramic Top Storage Jar | 78,033 | 74,494 | 3,539 |
| 17003 | Brocade Ring Purse | 70,379 | 740 | 69,639 |
| 21977 | Pack of 60 Pink Paisley Cake Cases | 56,061 | 219 | 55,842 |

Product 84077 recorded the highest gross quantity, with 106,250 units.

Two products stood out because of their unusually high negative quantities:

- Stock code 23843 had 80,995 positive units and 80,995 negative units, resulting in zero net quantity.
- Stock code 23166 had 78,033 positive units and 74,494 negative units, leaving 3,539 net units.

These cases warrant further investigation rather than being interpreted as ordinary product sales.

## 2. Top products by net transaction revenue

The revenue ranking excluded the identified postage-related stock codes `DOT` and `POST`.

| Rank | Stock code | Product description | Net revenue |
|---:|---|---|---:|
| 1 | 22423 | Regency Cake Stand 3 Tier | £314,045.02 |
| 2 | 85123A | White Hanging Heart T-Light Holder | £248,337.61 |
| 3 | 85099B | Jumbo Bag Red Retrospot | £178,400.52 |
| 4 | 47566 | Party Bunting | £147,079.73 |
| 5 | 84879 | Assorted Colour Bird Ornament | £128,550.42 |
| 6 | 22086 | Paper Chain Kit 50's Christmas | £116,298.59 |
| 7 | 79321 | Chilli Lights | £79,905.13 |
| 8 | 22197 | Small Popcorn Holder | £78,903.62 |
| 9 | 22386 | Jumbo Bag Pink Polkadot | £75,457.64 |
| 10 | 84347 | Rotating Silver Angels T-Light Holder | £70,969.95 |

The Regency Cake Stand 3 Tier generated the highest net transaction revenue, at £314,045.02.

The results demonstrate that the products with the highest quantities are not necessarily the products generating the highest revenue.

## 3. Product description inconsistencies

The investigation identified stock codes associated with multiple product descriptions.

Examples included:

### Stock code 21212

| Description | Transaction lines | Total quantity |
|---|---:|---:|
| PACK OF 72 RETROSPOT CAKE CASES | 1,764 | 47,695 |
| PACK OF 72 RETRO SPOT CAKE CASES | 1,445 | 46,079 |

The descriptions appear to refer to the same product but use different spacing.

### Stock code 22197

| Description | Transaction lines | Total quantity |
|---|---:|---:|
| SMALL POPCORN HOLDER | 1,482 | 48,234 |
| POPCORN HOLDER | 861 | 36,322 |
| POPCORN HOLDER, SMALL | 118 | 3,175 |
| Unknown product | 4 | -9,762 |

This indicates inconsistent naming and some records with unknown descriptions.

### Stock code 85099B

The stock code appeared under several descriptions, including:

- JUMBO BAG RED RETROSPOT
- JUMBO BAG RED WHITE SPOTTY
- RED RETROSPOT JUMBO BAG
- missing

This illustrates the need for product-description standardisation.

### Stock code 85123A

The most frequent description was WHITE HANGING HEART T-LIGHT HOLDER, appearing in 5,641 transaction lines.

Other descriptions included CREAM HANGING HEART T-LIGHT HOLDER, wrongly marked carton 22804 and other unusual entries.

## 4. Product description standardisation

The initial product ranking used `MAX(description)` to select a description for each stock code.

Further investigation showed that this was not a reliable method because `MAX()` returns the alphabetically greatest description, not the most frequently occurring description.

The ranking was improved using `ROW_NUMBER()` with a partition by stock code and ordering by description frequency.

This allowed the most frequently recorded description to represent each stock code in the product rankings.

This is an important data-quality improvement because inconsistent descriptions can lead to misleading product reporting.

## Conclusion

The analysis identified differences between product sales volume and net transaction revenue.

The Regency Cake Stand 3 Tier generated the highest net transaction revenue, while World War 2 Gliders recorded the highest gross quantity.

The investigation also revealed products with unusually high negative quantities and inconsistencies in product descriptions.

These findings highlight the importance of product-level aggregation, transaction adjustments and consistent product master data.

## Data limitations

- Gross quantity represents the sum of positive quantities, not verified completed sales.
- Negative quantities are not necessarily confirmed customer returns.
- Net revenue represents historical transaction revenue in GBP, not profit.
- The revenue ranking excludes stock codes `DOT` and `POST`, identified as postage-related codes.
- Excluding postage codes does not guarantee that every remaining stock code represents a physical merchandise product.
- Product descriptions are inconsistent, so the most frequent description was used as the representative label.
- Product descriptions alone cannot confirm whether unusual transactions represent returns, inventory adjustments or other operational events.