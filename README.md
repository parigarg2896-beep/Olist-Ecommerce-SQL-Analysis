# E-Commerce Business Analysis with SQL

Analysis of **~100,000 real orders** from Olist, a Brazilian e-commerce marketplace (2016–2018).
The work was done mostly in SQL (DuckDB), with Python used to run the queries and draw charts.

**Business question:** *Where does revenue come from, which customers matter most, and what is
hurting customer satisfaction?*

---

## Key findings

| # | Finding | Evidence |
|---|---------|----------|
| 1 | **Late delivery is the main driver of bad reviews.** Only 6.8% of orders arrive late, but those orders get 1-star reviews **54% of the time, compared with 6.6% for on-time orders (about 8x more)**. Average rating falls from 4.3 to 2.3 stars. | `05_delivery_vs_reviews.sql` |
| 2 | **The business more than doubled.** Revenue for Jan–Aug 2018 was R$8.45M, up **+143% on the same months of 2017** (R$3.47M). Average order value stayed flat at ~R$160, so the growth came from more orders, not bigger baskets. | `02_revenue_trends.sql` |
| 3 | **Almost nobody buys twice.** Only **3.0% of customers** have placed a second order, and every monthly cohort retains under 1%. Growth depends completely on finding new customers. | `03_cohort_retention.sql` |
| 4 | **Revenue is concentrated.** The top 20% of customers by spend bring in **53.5% of revenue**. The "At Risk High-Value" segment (14.8% of customers, average 394 days since last order) holds **R$4.24M, or 27.5% of revenue**. | `04_rfm_segmentation.sql` |
| 5 | **Delivery quality depends heavily on location.** Late rates range from **4.0% (PR) to 17.4% (MA)**. North and Northeast states wait 19–24 days on average, compared with 9 days in São Paulo. | `05_delivery_vs_reviews.sql` |
| 6 | **Sales are concentrated by geography and category.** SP, RJ and MG generate **62.5% of revenue**. The top 10 of 70+ categories (led by Health & Beauty and Watches & Gifts) make up **62% of revenue**. | `06_category_and_geography.sql` |

## Recommendations

1. **Fix delivery estimates before anything else.** Pad the promised date for high-risk states (MA, CE, BA, RJ, PA) or move stock closer to them. Cutting late deliveries is the cheapest way to raise review scores.
2. **Start a win-back campaign** for the 13.8K *At Risk High-Value* customers. They have already shown they spend about R$300 per order.
3. **Build retention, not only acquisition.** With a 3% repeat rate, even a small loyalty or second-order incentive (for example, a voucher sent 30 days after the first purchase) has a lot of room to improve results.
4. **Plan capacity for November.** Black Friday 2017 pushed revenue up 54% month over month, and the late-delivery risk is highest when volume peaks.

---

## Charts

| | |
|---|---|
| ![Revenue](outputs/charts/01_monthly_revenue.png) | ![Reviews](outputs/charts/02_late_delivery_vs_reviews.png) |
| ![RFM](outputs/charts/03_rfm_segments.png) | ![Categories](outputs/charts/04_top_categories.png) |
| ![Cohorts](outputs/charts/05_cohort_retention.png) | ![States](outputs/charts/06_late_rate_by_state.png) |

---

## SQL techniques used

| Technique | Where |
|-----------|-------|
| Multi-table `JOIN`s across 7 tables, plus a reusable analysis `VIEW` | `00_load_data.sql` |
| CTEs (`WITH`) to build the analysis in readable steps | every file |
| Window functions: `LAG`, `NTILE`, `RANK`, `FIRST_VALUE`, running `SUM() OVER` | 02, 03, 04, 06 |
| Cohort analysis with `DATE_TRUNC` / `DATE_DIFF` | `03_cohort_retention.sql` |
| RFM scoring and rule-based segmentation with `CASE` | `04_rfm_segmentation.sql` |
| Conditional aggregation (`AVG(CASE WHEN ...)`) for rates | 05 |
| Data-quality checks: nulls, duplicates, date coverage | `01_data_quality.sql` |

## Data-quality notes

- `customer_id` is created **per order**. The real person is `customer_unique_id` (96,096 people across 99,441 IDs). Using the wrong one makes every customer look like a first-time buyer.
- Sep–Dec 2016 and Sep–Oct 2018 have very few orders, so trend analysis uses **Jan 2017 – Aug 2018** only.
- Only **delivered** orders (97%) count as revenue. Canceled and unavailable orders are excluded.
- 551 orders have more than one review, so their scores are averaged per order.
- Revenue = item price + freight, matching what the customer paid for the goods.

---

## Project structure

```
project1-ecommerce-sql-analysis/
├── data/
│   ├── raw/                 # 9 Olist CSVs (source data)
│   └── olist.duckdb         # database built by run_analysis.py
├── sql/
│   ├── 00_load_data.sql     # load CSVs + build delivered_orders view
│   ├── 01_data_quality.sql
│   ├── 02_revenue_trends.sql
│   ├── 03_cohort_retention.sql
│   ├── 04_rfm_segmentation.sql
│   ├── 05_delivery_vs_reviews.sql
│   └── 06_category_and_geography.sql
├── outputs/
│   ├── results/             # one CSV per query
│   └── charts/              # PNG charts
├── run_analysis.py          # runs all SQL, saves results
└── make_charts.py           # builds charts from results
```

## How to run

```bash
pip install duckdb pandas matplotlib
python3 run_analysis.py     # loads data, runs every query -> outputs/results/
python3 make_charts.py      # builds charts -> outputs/charts/
```

Each SQL file holds several named queries (`-- name: ...`). You can also open
`data/olist.duckdb` in DBeaver or the DuckDB CLI and run them by hand.

**Dataset:** [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle, CC BY-NC-SA 4.0).

---

## CV bullet points

- Analyzed 100K+ e-commerce orders across 7 relational tables using **SQL (CTEs, window functions, cohort analysis)** to find the drivers of revenue and customer satisfaction.
- Showed that late deliveries (6.8% of orders) are **8x more likely to receive 1-star reviews**, and identified 5 high-risk states where late rates run 1.5–2.6x the average.
- Built an **RFM segmentation** of 93K customers and found an at-risk high-value segment holding **27.5% of revenue (R$4.2M)** to target with a win-back campaign.
- Ran cohort retention analysis showing a **3% repeat-purchase rate**, and recommended retention initiatives to reduce reliance on new-customer acquisition.
