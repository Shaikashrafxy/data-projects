# Retail Store Sales Analysis

## Business problem
A retail chain wants to know which regions, categories, segments and products drive its sales and profit.

## Dataset
[Superstore](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final) from Kaggle: 9,994 rows, orders from 2014 to 2017.

## Data cleaning
- Kept the original CSV unchanged.
- No blank cells found.
- One pair of rows matches in everything except Row ID. Both were kept.
- Dates were first read in the wrong day/month order. I re-imported them with the English (United States) locale. The hidden sheet with the old dates is used only for totals that do not depend on dates.

## Tools
Excel: tables, Power Query, Pivot Tables and Pivot Charts.

## Insights
1. **West leads** in sales (725,458) and profit (108,418). Central sells more than South but earns less, so its discounts and costs should be checked.
2. **Furniture is weak:** about 32% of sales but only 6% of profit, mainly because Tables and Bookcases lose money.
3. **Technology is strongest,** with the highest sales and profit, so it is a good area to grow.
4. **Segments differ:** Consumer has the most sales but the lowest profit margin (11.5%). Home Office has the highest (14.0%).
5. **One product stands out:** the Canon imageCLASS 2200 copier sold 61,600, more than twice the next product.

## Sales trend
Yearly sales dipped slightly in 2015, then grew in 2016 and 2017. Sales in 2017 (733,215) were about 51% higher than in 2014 (484,247). Across all four years, November, December and September are the strongest months and February is the weakest, so stock should be ready before the year-end rush.

## Recommendations
- Review furniture pricing and discounts.
- Keep investing in Technology.
- Look into why Central's profit is low.

## Screenshots
![Monthly sales trend](monthly-trend.png)
