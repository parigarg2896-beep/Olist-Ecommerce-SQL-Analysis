
DuckDB Web Shell running...
DuckDB v2.0.1 (Cyanoptera)
Enter ".help" for usage hints.
memory D .files add
Registered: archive.zip (44717580 bytes)
memory D .files add
memory D .files add
Registered: olist_customers_dataset.csv (9033957 bytes)
Registered: olist_geolocation_dataset.csv (61273883 bytes)
Registered: olist_order_items_dataset.csv (15438671 bytes)
Registered: olist_order_payments_dataset.csv (5777138 bytes)
Registered: olist_order_reviews_dataset.csv (14451670 bytes)
Registered: olist_orders_dataset.csv (17654914 bytes)
Registered: olist_products_dataset.csv (2379446 bytes)
Registered: olist_sellers_dataset.csv (174703 bytes)
Registered: product_category_name_translation.csv (2613 bytes)
memory D .files list
✕ archive.zip                            ✕ olist_customers_dataset.csv            ✕ olist_geolocation_dataset.csv          ✕ olist_order_items_dataset.csv
✕ olist_order_payments_dataset.csv       ✕ olist_order_reviews_dataset.csv        ✕ olist_orders_dataset.csv               ✕ olist_products_dataset.csv
✕ olist_sellers_dataset.csv              ✕ product_category_name_translation.csv
memory D CREATE TABLE orders AS
         SELECT *
         FROM read_csv_auto('olist_orders_dataset.csv');
memory D SELECT COUNT(*) FROM orders;
┌──────────────┐
│ count_star() │
│    int64     │
├──────────────┤
│        99441 │
└──────────────┘
memory D SELECT * FROM orders LIMIT 5;
┌───────────────────────┬──────────────────────┬──────────────┬───────────────────────┬─────────────────────┬───────────────────────┬───────────────────────┬───────────────────────┐
│       order_id        │     customer_id      │ order_status │ order_purchase_timest │  order_approved_at  │ order_delivered_carri │ order_delivered_custo │ order_estimated_deliv │
│                       │                      │              │          amp          │                     │        er_date        │       mer_date        │       ery_date        │
│        varchar        │       varchar        │   varchar    │       timestamp       │      timestamp      │       timestamp       │       timestamp       │       timestamp       │
├───────────────────────┼──────────────────────┼──────────────┼───────────────────────┼─────────────────────┼───────────────────────┼───────────────────────┼───────────────────────┤
│ e481f51cbdc54678b7cc4 │ 9ef432eb6251297304e7 │ delivered    │ 2017-10-02 10:56:33   │ 2017-10-02 11:07:15 │ 2017-10-04 19:55:00   │ 2017-10-10 21:25:13   │ 2017-10-18 00:00:00   │
│ 9136f2d6af7           │ 6186b10a928d         │              │                       │                     │                       │                       │                       │
├───────────────────────┼──────────────────────┼──────────────┼───────────────────────┼─────────────────────┼───────────────────────┼───────────────────────┼───────────────────────┤
│ 53cdb2fc8bc7dce0b6741 │ b0830fb4747a6c6d20de │ delivered    │ 2018-07-24 20:41:37   │ 2018-07-26 03:24:27 │ 2018-07-26 14:31:00   │ 2018-08-07 15:27:45   │ 2018-08-13 00:00:00   │
│ e2150273451           │ a0b8c802d7ef         │              │                       │                     │                       │                       │                       │
├───────────────────────┼──────────────────────┼──────────────┼───────────────────────┼─────────────────────┼───────────────────────┼───────────────────────┼───────────────────────┤
│ 47770eb9100c2d0c44946 │ 41ce2a54c0b03bf3443c │ delivered    │ 2018-08-08 08:38:49   │ 2018-08-08 08:55:23 │ 2018-08-08 13:50:00   │ 2018-08-17 18:06:29   │ 2018-09-04 00:00:00   │
│ d9cf07ec65d           │ 3d931a367089         │              │                       │                     │                       │                       │                       │
├───────────────────────┼──────────────────────┼──────────────┼───────────────────────┼─────────────────────┼───────────────────────┼───────────────────────┼───────────────────────┤
│ 949d5b44dbf5de918fe9c │ f88197465ea7920adcdb │ delivered    │ 2017-11-18 19:28:06   │ 2017-11-18 19:45:59 │ 2017-11-22 13:39:59   │ 2017-12-02 00:28:42   │ 2017-12-15 00:00:00   │
│ 16f97b45f8a           │ ec7375364d82         │              │                       │                     │                       │                       │                       │
├───────────────────────┼──────────────────────┼──────────────┼───────────────────────┼─────────────────────┼───────────────────────┼───────────────────────┼───────────────────────┤
│ ad21c59c0840e6cb83a9c │ 8ab97904e6daea8866db │ delivered    │ 2018-02-13 21:18:39   │ 2018-02-13 22:20:29 │ 2018-02-14 19:46:34   │ 2018-02-16 18:17:02   │ 2018-02-26 00:00:00   │
│ eb5573f8159           │ dbc4fb7aad2c         │              │                       │                     │                       │                       │                       │
└───────────────────────┴──────────────────────┴──────────────┴───────────────────────┴─────────────────────┴───────────────────────┴───────────────────────┴───────────────────────┘
memory D CREATE TABLE customers AS
         SELECT * FROM read_csv_auto('olist_customers_dataset.csv');
memory D 
memory D CREATE TABLE order_items AS
         SELECT * FROM read_csv_auto('olist_order_items_dataset.csv');
memory D 
memory D CREATE TABLE payments AS
         SELECT * FROM read_csv_auto('olist_order_payments_dataset.csv');
memory D 
memory D CREATE TABLE reviews AS
         SELECT * FROM read_csv_auto('olist_order_reviews_dataset.csv');
memory D 
memory D CREATE TABLE products AS
         SELECT * FROM read_csv_auto('olist_products_dataset.csv');
memory D 
memory D CREATE TABLE sellers AS
         SELECT * FROM read_csv_auto('olist_sellers_dataset.csv');
memory D 
memory D CREATE TABLE category_translation AS
         SELECT * FROM read_csv_auto('product_category_name_translation.csv');
memory D SHOW TABLES;
┌──────────────────────┐
│         name         │
│       varchar        │
├──────────────────────┤
│ category_translation │
│ customers            │
│ order_items          │
│ orders               │
│ payments             │
│ products             │
│ reviews              │
│ sellers              │
└──────────────────────┘
memory D SELECT COUNT(*) FROM customers;
┌──────────────┐
│ count_star() │
│    int64     │
├──────────────┤
│        99441 │
└──────────────┘
memory D SELECT COUNT(*) FROM order_items;
┌──────────────┐
│ count_star() │
│    int64     │
├──────────────┤
│       112650 │
└──────────────┘
memory D SELECT COUNT(*) FROM payments;
┌──────────────┐
│ count_star() │
│    int64     │
├──────────────┤
│       103886 │
└──────────────┘
memory D SELECT COUNT(*) FROM products;
┌──────────────┐
│ count_star() │
│    int64     │
├──────────────┤
│        32951 │
└──────────────┘
memory D SELECT COUNT(*) FROM sellers;
┌──────────────┐
│ count_star() │
│    int64     │
├──────────────┤
│         3095 │
└──────────────┘
memory D SELECT COUNT(*) FROM category_translation;
┌──────────────┐
│ count_star() │
│    int64     │
├──────────────┤
│           71 │
└──────────────┘
memory D SELECT
             order_status,
             COUNT(*) AS total_orders,
             ROUND(
                 COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
                 2
             ) AS percentage
         FROM orders
         GROUP BY order_status
         ORDER BY total_orders DESC;
┌──────────────┬──────────────┬────────────┐
│ order_status │ total_orders │ percentage │
│   varchar    │    int64     │   double   │
├──────────────┼──────────────┼────────────┤
│ delivered    │        96478 │      97.02 │
│ shipped      │         1107 │       1.11 │
│ canceled     │          625 │       0.63 │
│ unavailable  │          609 │       0.61 │
│ invoiced     │          314 │       0.32 │
│ processing   │          301 │        0.3 │
│ created      │            5 │       0.01 │
│ approved     │            2 │        0.0 │
└──────────────┴──────────────┴────────────┘
memory D SELECT
             COUNT(*) AS total_orders,
             SUM(CASE WHEN order_purchase_timestamp IS NULL THEN 1 ELSE 0 END)
                 AS missing_purchase_date,
             SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END)
                 AS missing_delivery_date,
             SUM(CASE WHEN order_estimated_delivery_date IS NULL THEN 1 ELSE 0 END)
                 AS missing_estimated_date
         FROM orders;
┌──────────────┬───────────────────────┬───────────────────────┬────────────────────────┐
│ total_orders │ missing_purchase_date │ missing_delivery_date │ missing_estimated_date │
│    int64     │        int128         │        int128         │         int128         │
├──────────────┼───────────────────────┼───────────────────────┼────────────────────────┤
│        99441 │                     0 │                  2965 │                      0 │
└──────────────┴───────────────────────┴───────────────────────┴────────────────────────┘
memory D SELECT
             order_id,
             COUNT(*) AS duplicate_count
         FROM orders
         GROUP BY order_id
         HAVING COUNT(*) > 1;
┌──────────┬─────────────────┐
│ order_id │ duplicate_count │
│ varchar  │      int64      │
└──────────┴─────────────────┘
            0 rows          
memory D SELECT
             DATE_TRUNC('month', order_purchase_timestamp) AS order_month,
             COUNT(*) AS total_orders
         FROM orders
         GROUP BY order_month
         ORDER BY order_month;
┌─────────────────────┬──────────────┐
│     order_month     │ total_orders │
│      timestamp      │    int64     │
├─────────────────────┼──────────────┤
│ 2016-09-01 00:00:00 │            4 │
│ 2016-10-01 00:00:00 │          324 │
│ 2016-12-01 00:00:00 │            1 │
│ 2017-01-01 00:00:00 │          800 │
│ 2017-02-01 00:00:00 │         1780 │
│ 2017-03-01 00:00:00 │         2682 │
│ 2017-04-01 00:00:00 │         2404 │
│ 2017-05-01 00:00:00 │         3700 │
│ 2017-06-01 00:00:00 │         3245 │
│ 2017-07-01 00:00:00 │         4026 │
│ 2017-08-01 00:00:00 │         4331 │
│ 2017-09-01 00:00:00 │         4285 │
│ 2017-10-01 00:00:00 │         4631 │
│ 2017-11-01 00:00:00 │         7544 │
│ 2017-12-01 00:00:00 │         5673 │
│ 2018-01-01 00:00:00 │         7269 │
│ 2018-02-01 00:00:00 │         6728 │
│ 2018-03-01 00:00:00 │         7211 │
│ 2018-04-01 00:00:00 │         6939 │
│ 2018-05-01 00:00:00 │         6873 │
│ 2018-06-01 00:00:00 │         6167 │
│ 2018-07-01 00:00:00 │         6292 │
│ 2018-08-01 00:00:00 │         6512 │
│ 2018-09-01 00:00:00 │           16 │
│ 2018-10-01 00:00:00 │            4 │
└─────────────────────┴──────────────┘
  25 rows                  2 columns
memory D CREATE OR REPLACE VIEW delivered_orders AS
         SELECT
             o.order_id,
             c.customer_unique_id,
             c.customer_state,
             o.order_purchase_timestamp AS purchased_at,
             o.order_delivered_customer_date AS delivered_at,
             o.order_estimated_delivery_date AS estimated_at,
             i.items,
             i.revenue
         FROM orders o
         
         JOIN customers c
             ON o.customer_id = c.customer_id
         
         JOIN (
             SELECT
                 order_id,
                 COUNT(*) AS items,
                 SUM(price + freight_value) AS revenue
             FROM order_items
             GROUP BY order_id
         ) i
             ON o.order_id = i.order_id
         
         WHERE o.order_status = 'delivered';
memory D SELECT COUNT(*) FROM delivered_orders;
┌──────────────┐
│ count_star() │
│    int64     │
├──────────────┤
│        96478 │
└──────────────┘
memory D SELECT
             ROUND(SUM(revenue), 2) AS total_revenue
         FROM delivered_orders;
┌─────────────────┐
│  total_revenue  │
│     double      │
├─────────────────┤
│   15419773.75   │
│ (15.42 million) │
└─────────────────┘
memory D SELECT
             DATE_TRUNC('month', purchased_at) AS month,
             ROUND(SUM(revenue), 2) AS monthly_revenue,
             COUNT(*) AS total_orders,
             ROUND(AVG(revenue), 2) AS average_order_value
         FROM delivered_orders
         WHERE purchased_at >= TIMESTAMP '2017-01-01'
           AND purchased_at < TIMESTAMP '2018-09-01'
         GROUP BY month
         ORDER BY month;
┌─────────────────────┬─────────────────┬──────────────┬─────────────────────┐
│        month        │ monthly_revenue │ total_orders │ average_order_value │
│      timestamp      │     double      │    int64     │       double        │
├─────────────────────┼─────────────────┼──────────────┼─────────────────────┤
│ 2017-01-01 00:00:00 │       127482.37 │          750 │              169.98 │
│ 2017-02-01 00:00:00 │       271239.32 │         1653 │              164.09 │
│ 2017-03-01 00:00:00 │       414330.95 │         2546 │              162.74 │
│ 2017-04-01 00:00:00 │        390812.4 │         2303 │               169.7 │
│ 2017-05-01 00:00:00 │        566851.4 │         3546 │              159.86 │
│ 2017-06-01 00:00:00 │       490050.37 │         3135 │              156.32 │
│ 2017-07-01 00:00:00 │       566299.08 │         3872 │              146.25 │
│ 2017-08-01 00:00:00 │       645832.36 │         4193 │              154.03 │
│ 2017-09-01 00:00:00 │       701077.49 │         4150 │              168.93 │
│ 2017-10-01 00:00:00 │       751117.01 │         4478 │              167.73 │
│ 2017-11-01 00:00:00 │       1153364.2 │         7289 │              158.23 │
│ 2017-12-01 00:00:00 │       843078.29 │         5513 │              152.93 │
│ 2018-01-01 00:00:00 │      1077887.46 │         7069 │              152.48 │
│ 2018-02-01 00:00:00 │       966168.41 │         6555 │              147.39 │
│ 2018-03-01 00:00:00 │      1120598.24 │         7003 │              160.02 │
│ 2018-04-01 00:00:00 │      1132878.93 │         6798 │              166.65 │
│ 2018-05-01 00:00:00 │      1128774.52 │         6749 │              167.25 │
│ 2018-06-01 00:00:00 │      1011978.29 │         6099 │              165.93 │
│ 2018-07-01 00:00:00 │      1027807.28 │         6159 │              166.88 │
│ 2018-08-01 00:00:00 │       985491.64 │         6351 │              155.17 │
└─────────────────────┴─────────────────┴──────────────┴─────────────────────┘
  20 rows                                                          4 columns
memory D WITH monthly AS (
             SELECT
                 DATE_TRUNC('month', purchased_at) AS month,
                 SUM(revenue) AS revenue
             FROM delivered_orders
             WHERE purchased_at >= TIMESTAMP '2017-01-01'
               AND purchased_at < TIMESTAMP '2018-09-01'
             GROUP BY month
         )
         SELECT
             month,
             ROUND(revenue, 2) AS revenue,
             ROUND(
                 (revenue - LAG(revenue) OVER (ORDER BY month))
                 * 100.0
                 / NULLIF(LAG(revenue) OVER (ORDER BY month), 0),
                 2
             ) AS mom_growth_pct
         FROM monthly
         ORDER BY month;
┌─────────────────────┬────────────┬────────────────┐
│        month        │  revenue   │ mom_growth_pct │
│      timestamp      │   double   │     double     │
├─────────────────────┼────────────┼────────────────┤
│ 2017-01-01 00:00:00 │  127482.37 │           NULL │
│ 2017-02-01 00:00:00 │  271239.32 │         112.77 │
│ 2017-03-01 00:00:00 │  414330.95 │          52.75 │
│ 2017-04-01 00:00:00 │   390812.4 │          -5.68 │
│ 2017-05-01 00:00:00 │   566851.4 │          45.04 │
│ 2017-06-01 00:00:00 │  490050.37 │         -13.55 │
│ 2017-07-01 00:00:00 │  566299.08 │          15.56 │
│ 2017-08-01 00:00:00 │  645832.36 │          14.04 │
│ 2017-09-01 00:00:00 │  701077.49 │           8.55 │
│ 2017-10-01 00:00:00 │  751117.01 │           7.14 │
│ 2017-11-01 00:00:00 │  1153364.2 │          53.55 │
│ 2017-12-01 00:00:00 │  843078.29 │          -26.9 │
│ 2018-01-01 00:00:00 │ 1077887.46 │          27.85 │
│ 2018-02-01 00:00:00 │  966168.41 │         -10.36 │
│ 2018-03-01 00:00:00 │ 1120598.24 │          15.98 │
│ 2018-04-01 00:00:00 │ 1132878.93 │            1.1 │
│ 2018-05-01 00:00:00 │ 1128774.52 │          -0.36 │
│ 2018-06-01 00:00:00 │ 1011978.29 │         -10.35 │
│ 2018-07-01 00:00:00 │ 1027807.28 │           1.56 │
│ 2018-08-01 00:00:00 │  985491.64 │          -4.12 │
└─────────────────────┴────────────┴────────────────┘
  20 rows                                 3 columns
memory D SELECT
             YEAR(purchased_at) AS year,
             ROUND(SUM(revenue), 2) AS total_revenue,
             COUNT(*) AS total_orders,
             ROUND(AVG(revenue), 2) AS average_order_value
         FROM delivered_orders
         WHERE (
             purchased_at >= TIMESTAMP '2017-01-01'
             AND purchased_at < TIMESTAMP '2017-09-01'
         )
         OR (
             purchased_at >= TIMESTAMP '2018-01-01'
             AND purchased_at < TIMESTAMP '2018-09-01'
         )
         GROUP BY year
         ORDER BY year;
┌───────┬───────────────┬──────────────┬─────────────────────┐
│ year  │ total_revenue │ total_orders │ average_order_value │
│ int64 │    double     │    int64     │       double        │
├───────┼───────────────┼──────────────┼─────────────────────┤
│  2017 │    3472898.25 │        21998 │              157.87 │
│  2018 │    8451584.77 │        52783 │              160.12 │
└───────┴───────────────┴──────────────┴─────────────────────┘
memory D SELECT
             COALESCE(
                 t.product_category_name_english,
                 'Unknown'
             ) AS category,
             ROUND(SUM(oi.price + oi.freight_value), 2) AS revenue,
             COUNT(*) AS items_sold
         FROM order_items oi
         JOIN orders o
             ON oi.order_id = o.order_id
         JOIN products p
             ON oi.product_id = p.product_id
         LEFT JOIN category_translation t
             ON p.product_category_name = t.product_category_name
         WHERE o.order_status = 'delivered'
         GROUP BY category
         ORDER BY revenue DESC
         LIMIT 10;
┌───────────────────────┬────────────┬────────────┐
│       category        │  revenue   │ items_sold │
│        varchar        │   double   │   int64    │
├───────────────────────┼────────────┼────────────┤
│ health_beauty         │ 1412089.53 │       9465 │
│ watches_gifts         │ 1264333.12 │       5859 │
│ bed_bath_table        │ 1225209.26 │      10953 │
│ sports_leisure        │ 1118256.91 │       8431 │
│ computers_accessories │ 1032723.77 │       7644 │
│ furniture_decor       │  880329.92 │       8160 │
│ housewares            │  758392.25 │       6795 │
│ cool_stuff            │  691680.89 │       3718 │
│ auto                  │  669454.75 │       4140 │
│ garden_tools          │  567145.68 │       4268 │
└───────────────────────┴────────────┴────────────┘
  10 rows                               3 columns
memory D SELECT
             customer_state,
             ROUND(SUM(revenue), 2) AS total_revenue,
             COUNT(*) AS total_orders,
             ROUND(AVG(revenue), 2) AS average_order_value
         FROM delivered_orders
         GROUP BY customer_state
         ORDER BY total_revenue DESC;
┌────────────────┬───────────────┬──────────────┬─────────────────────┐
│ customer_state │ total_revenue │ total_orders │ average_order_value │
│    varchar     │    double     │    int64     │       double        │
├────────────────┼───────────────┼──────────────┼─────────────────────┤
│ SP             │    5769703.15 │        40501 │              142.46 │
│ RJ             │    2055401.57 │        12350 │              166.43 │
│ MG             │    1818891.67 │        11354 │               160.2 │
│ RS             │     861472.79 │         5345 │              161.17 │
│ PR             │      781708.8 │         4923 │              158.79 │
│ SC             │     595127.78 │         3546 │              167.83 │
│ BA             │     591137.81 │         3256 │              181.55 │
│ DF             │     346123.35 │         2080 │              166.41 │
│ GO             │     334212.35 │         1957 │              170.78 │
│ ES             │     317657.93 │         1995 │              159.23 │
│ PE             │     308972.05 │         1593 │              193.96 │
│ CE             │     266436.77 │         1279 │              208.32 │
│ PA             │     212023.57 │          946 │              224.13 │
│ MT             │     181224.42 │          886 │              204.54 │
│ MA             │     147803.55 │          717 │              206.14 │
│ PB             │     137838.55 │          517 │              266.61 │
│ MS             │     134367.55 │          701 │              191.68 │
│ PI             │     105178.19 │          476 │              220.96 │
│ RN             │     100714.78 │          474 │              212.48 │
│ AL             │      94172.49 │          397 │              237.21 │
│ SE             │      70289.13 │          335 │              209.82 │
│ TO             │      60007.37 │          274 │               219.0 │
│ RO             │       56966.0 │          243 │              234.43 │
│ AM             │      27585.47 │          145 │              190.24 │
│ AC             │      19575.33 │           80 │              244.69 │
│ AP             │      16141.81 │           67 │              240.92 │
│ RR             │       9039.52 │           41 │              220.48 │
└────────────────┴───────────────┴──────────────┴─────────────────────┘
  27 rows                                                   4 columns
memory D SELECT
             COUNT(*) AS total_delivered_orders,
             SUM(
                 CASE
                     WHEN CAST(delivered_at AS DATE) >
                          CAST(estimated_at AS DATE)
                     THEN 1 ELSE 0
                 END
             ) AS late_orders,
             ROUND(
                 AVG(
                     CASE
                         WHEN CAST(delivered_at AS DATE) >
                              CAST(estimated_at AS DATE)
                         THEN 1.0 ELSE 0.0
                     END
                 ) * 100,
                 2
             ) AS late_percentage
         FROM delivered_orders
         WHERE delivered_at IS NOT NULL
           AND estimated_at IS NOT NULL;
┌────────────────────────┬─────────────┬─────────────────┐
│ total_delivered_orders │ late_orders │ late_percentage │
│         int64          │   int128    │     double      │
├────────────────────────┼─────────────┼─────────────────┤
│                  96470 │        6534 │            6.77 │
└────────────────────────┴─────────────┴─────────────────┘
memory D CREATE OR REPLACE VIEW order_reviews AS
         SELECT
             order_id,
             AVG(review_score) AS average_review_score
         FROM reviews
         GROUP BY order_id;
memory D SELECT
             CASE
                 WHEN CAST(d.delivered_at AS DATE) >
                      CAST(d.estimated_at AS DATE)
                 THEN 'Late'
                 ELSE 'On Time'
             END AS delivery_status,
         
             COUNT(*) AS total_orders,
         
             ROUND(AVG(r.average_review_score), 2) AS average_rating,
         
             ROUND(
                 AVG(
                     CASE
                         WHEN r.average_review_score = 1
                         THEN 1.0 ELSE 0.0
                     END
                 ) * 100,
                 2
             ) AS one_star_percentage
         
         FROM delivered_orders d
         JOIN order_reviews r
             ON d.order_id = r.order_id
         WHERE d.delivered_at IS NOT NULL
           AND d.estimated_at IS NOT NULL
         GROUP BY delivery_status;
┌─────────────────┬──────────────┬────────────────┬─────────────────────┐
│ delivery_status │ total_orders │ average_rating │ one_star_percentage │
│     varchar     │    int64     │     double     │       double        │
├─────────────────┼──────────────┼────────────────┼─────────────────────┤
│ On Time         │        89443 │           4.29 │                6.58 │
│ Late            │         6381 │           2.27 │               53.69 │
└─────────────────┴──────────────┴────────────────┴─────────────────────┘











             SELECT DISTINCT
                 d.customer_unique_id,
                 f.cohort_month,
                 DATE_TRUNC('month', d.purchased_at) AS activity_month,
         
                 (
                     (YEAR(DATE_TRUNC('month', d.purchased_at))
                      - YEAR(f.cohort_month)) * 12
                     +
                     (MONTH(DATE_TRUNC('month', d.purchased_at))
                      - MONTH(f.cohort_month))
                 ) AS month_number
         
             FROM delivered_orders d
             JOIN customer_first_purchase f
                 ON d.customer_unique_id = f.customer_unique_id
         ),
         
         cohort_counts AS (
             SELECT
                 cohort_month,
                 month_number,
                 COUNT(DISTINCT customer_unique_id) AS active_customers
             FROM customer_activity
             GROUP BY cohort_month, month_number
         ),
         
         with_cohort_size AS (
             SELECT
                 cohort_month,
                 month_number,
                 active_customers,
                 FIRST_VALUE(active_customers) OVER (
                     PARTITION BY cohort_month
                     ORDER BY month_number
                 ) AS cohort_size
             FROM cohort_counts
         )
         
         SELECT
             cohort_month,
             month_number,
             active_customers,
             cohort_size,
             ROUND(
                 active_customers * 100.0 / cohort_size,
                 2
             ) AS retention_pct
         FROM with_cohort_size
         ORDER BY cohort_month, month_number;
┌─────────────────────┬──────────────┬──────────────────┬─────────────┬───────────────┐
│    cohort_month     │ month_number │ active_customers │ cohort_size │ retention_pct │
│      timestamp      │    int64     │      int64       │    int64    │    double     │
├─────────────────────┼──────────────┼──────────────────┼─────────────┼───────────────┤
│ 2016-09-01 00:00:00 │            0 │                1 │           1 │         100.0 │
│ 2016-10-01 00:00:00 │            0 │              262 │         262 │         100.0 │
│ 2016-10-01 00:00:00 │            6 │                1 │         262 │          0.38 │
│ 2016-10-01 00:00:00 │            9 │                1 │         262 │          0.38 │
│ 2016-10-01 00:00:00 │           11 │                1 │         262 │          0.38 │
│ 2016-10-01 00:00:00 │           13 │                1 │         262 │          0.38 │
│ 2016-10-01 00:00:00 │           15 │                1 │         262 │          0.38 │
│ 2016-10-01 00:00:00 │           17 │                1 │         262 │          0.38 │
│ 2016-10-01 00:00:00 │           19 │                2 │         262 │          0.76 │
│ 2016-10-01 00:00:00 │           20 │                2 │         262 │          0.76 │
│ 2016-12-01 00:00:00 │            0 │                1 │           1 │         100.0 │
│ 2016-12-01 00:00:00 │            1 │                1 │           1 │         100.0 │
│ 2017-01-01 00:00:00 │            0 │              717 │         717 │         100.0 │
│ 2017-01-01 00:00:00 │            1 │                2 │         717 │          0.28 │
│ 2017-01-01 00:00:00 │            2 │                2 │         717 │          0.28 │
│ 2017-01-01 00:00:00 │            3 │                1 │         717 │          0.14 │
│ 2017-01-01 00:00:00 │            4 │                3 │         717 │          0.42 │
│ 2017-01-01 00:00:00 │            5 │                1 │         717 │          0.14 │
│ 2017-01-01 00:00:00 │            6 │                3 │         717 │          0.42 │
│ 2017-01-01 00:00:00 │            7 │                1 │         717 │          0.14 │
│          ·          │            · │                · │          ·  │            ·  │
│          ·          │            · │                · │          ·  │            ·  │
│          ·          │            · │                · │          ·  │            ·  │
│ 2018-03-01 00:00:00 │            1 │               27 │        6774 │           0.4 │
│ 2018-03-01 00:00:00 │            2 │               20 │        6774 │           0.3 │
│ 2018-03-01 00:00:00 │            3 │               20 │        6774 │           0.3 │
│ 2018-03-01 00:00:00 │            4 │                8 │        6774 │          0.12 │
│ 2018-03-01 00:00:00 │            5 │                8 │        6774 │          0.12 │
│ 2018-04-01 00:00:00 │            0 │             6582 │        6582 │         100.0 │
│ 2018-04-01 00:00:00 │            1 │               39 │        6582 │          0.59 │
│ 2018-04-01 00:00:00 │            2 │               20 │        6582 │           0.3 │
│ 2018-04-01 00:00:00 │            3 │               16 │        6582 │          0.24 │
│ 2018-04-01 00:00:00 │            4 │                9 │        6582 │          0.14 │
│ 2018-05-01 00:00:00 │            0 │             6506 │        6506 │         100.0 │
│ 2018-05-01 00:00:00 │            1 │               34 │        6506 │          0.52 │
│ 2018-05-01 00:00:00 │            2 │               17 │        6506 │          0.26 │
│ 2018-05-01 00:00:00 │            3 │               12 │        6506 │          0.18 │
│ 2018-06-01 00:00:00 │            0 │             5878 │        5878 │         100.0 │
│ 2018-06-01 00:00:00 │            1 │               25 │        5878 │          0.43 │
│ 2018-06-01 00:00:00 │            2 │               16 │        5878 │          0.27 │
│ 2018-07-01 00:00:00 │            0 │             5949 │        5949 │         100.0 │
│ 2018-07-01 00:00:00 │            1 │               31 │        5949 │          0.52 │
│ 2018-08-01 00:00:00 │            0 │             6144 │        6144 │         100.0 │
└─────────────────────┴──────────────┴──────────────────┴─────────────┴───────────────┘
  219 rows (40 shown)                                                       5 columns
memory D WITH customer_orders AS (
             SELECT
                 customer_unique_id,
                 COUNT(*) AS total_orders
             FROM delivered_orders
             GROUP BY customer_unique_id
         )
         
         SELECT
             COUNT(*) AS total_customers,
         
             SUM(
                 CASE WHEN total_orders >= 2
                 THEN 1 ELSE 0 END
             ) AS repeat_customers,
         
             ROUND(
                 SUM(
                     CASE WHEN total_orders >= 2
                     THEN 1.0 ELSE 0.0 END
                 ) * 100 / COUNT(*),
                 2
             ) AS repeat_purchase_pct
         
         FROM customer_orders;
┌─────────────────┬──────────────────┬─────────────────────┐
│ total_customers │ repeat_customers │ repeat_purchase_pct │
│      int64      │      int128      │       double        │
├─────────────────┼──────────────────┼─────────────────────┤
│           93358 │             2801 │                 3.0 │
└─────────────────┴──────────────────┴─────────────────────┘






























                 *,
         
                 NTILE(5) OVER (
                     ORDER BY recency_days DESC
                 ) AS r_score,
         
                 CASE
                     WHEN frequency >= 3 THEN 5
                     WHEN frequency = 2 THEN 3
                     ELSE 1
                 END AS f_score,
         
                 NTILE(5) OVER (
                     ORDER BY monetary
                 ) AS m_score
         
             FROM rfm
         ),
         
         segmented AS (
             SELECT
                 *,
         
                 CASE
                     WHEN f_score >= 3 AND r_score >= 4
                         THEN 'Champions'
         
                     WHEN f_score >= 3
                         THEN 'Loyal'
         
                     WHEN r_score >= 4 AND m_score >= 4
                         THEN 'Recent High-Value'
         
                     WHEN r_score >= 4
                         THEN 'Recent Low-Value'
         
                     WHEN r_score <= 2 AND m_score >= 4
                         THEN 'At Risk High-Value'
         
                     WHEN r_score <= 2
                         THEN 'Hibernating'
         
                     ELSE 'Needs Attention'
                 END AS segment
         
             FROM scored
         )
         
         SELECT *
         FROM segmented;
memory D SELECT
             segment,
             COUNT(*) AS total_customers,
             ROUND(SUM(monetary), 2) AS total_revenue,
             ROUND(AVG(recency_days), 0) AS average_recency_days
         FROM rfm_customer_segments
         GROUP BY segment
         ORDER BY total_revenue DESC;
┌────────────────────┬─────────────────┬───────────────┬──────────────────────┐
│      segment       │ total_customers │ total_revenue │ average_recency_days │
│      varchar       │      int64      │    double     │        double        │
├────────────────────┼─────────────────┼───────────────┼──────────────────────┤
│ Recent High-Value  │           14414 │    4354888.67 │                 92.0 │
│ At Risk High-Value │           13784 │     4241508.9 │                394.0 │
│ Needs Attention    │           18068 │    2735009.78 │                220.0 │
│ Hibernating        │           22565 │    1640123.47 │                396.0 │
│ Recent Low-Value   │           21726 │    1584055.47 │                 90.0 │
│ Loyal              │            1599 │     476353.42 │                320.0 │
│ Champions          │            1202 │     387834.04 │                 89.0 │
└────────────────────┴─────────────────┴───────────────┴──────────────────────┘
memory D SELECT
             segment,
         
             COUNT(*) AS customers,
         
             ROUND(SUM(monetary), 2) AS revenue,
         
             ROUND(
                 SUM(monetary) * 100.0
                 / SUM(SUM(monetary)) OVER (),
                 2
             ) AS revenue_percentage
         
         FROM rfm_customer_segments
         GROUP BY segment
         ORDER BY revenue DESC;
┌────────────────────┬───────────┬────────────┬────────────────────┐
│      segment       │ customers │  revenue   │ revenue_percentage │
│      varchar       │   int64   │   double   │       double       │
├────────────────────┼───────────┼────────────┼────────────────────┤
│ Recent High-Value  │     14414 │ 4354888.67 │              28.24 │
│ At Risk High-Value │     13784 │  4241508.9 │              27.51 │
│ Needs Attention    │     18068 │ 2735009.78 │              17.74 │
│ Hibernating        │     22565 │ 1640123.47 │              10.64 │
│ Recent Low-Value   │     21726 │ 1584055.47 │              10.27 │
│ Loyal              │      1599 │  476353.42 │               3.09 │
│ Champions          │      1202 │  387834.04 │               2.52 │
└────────────────────┴───────────┴────────────┴────────────────────┘
memory D WITH customer_revenue AS (
             SELECT
                 customer_unique_id,
                 SUM(revenue) AS total_revenue
             FROM delivered_orders
             GROUP BY customer_unique_id
         ),
         
         ranked_customers AS (
             SELECT
                 *,
                 ROW_NUMBER() OVER (
                     ORDER BY total_revenue DESC
                 ) AS customer_rank,
         
                 COUNT(*) OVER () AS total_customers,
         
                 SUM(total_revenue) OVER () AS overall_revenue,
         
                 SUM(total_revenue) OVER (
                     ORDER BY total_revenue DESC
                     ROWS BETWEEN UNBOUNDED PRECEDING
                     AND CURRENT ROW
                 ) AS cumulative_revenue
         
             FROM customer_revenue
         )
         
         SELECT
             customer_unique_id,
             ROUND(total_revenue, 2) AS total_revenue,
             customer_rank,
         
             ROUND(
                 customer_rank * 100.0 / total_customers,
                 2
             ) AS customer_percentage,
         
             ROUND(
                 cumulative_revenue * 100.0 / overall_revenue,
                 2
             ) AS cumulative_revenue_percentage
         
         FROM ranked_customers
         ORDER BY customer_rank
         LIMIT 100;
┌──────────────────────────────────┬───────────────┬───────────────┬─────────────────────┬───────────────────────────────┐
│        customer_unique_id        │ total_revenue │ customer_rank │ customer_percentage │ cumulative_revenue_percentage │
│             varchar              │    double     │     int64     │       double        │            double             │
├──────────────────────────────────┼───────────────┼───────────────┼─────────────────────┼───────────────────────────────┤
│ 0a0a92112bd4c708ca5fde585afaa872 │      13664.08 │             1 │                 0.0 │                          0.09 │
│ da122df9eeddfedc1dc1f5349a1a690c │       7571.63 │             2 │                 0.0 │                          0.14 │
│ 763c8b1c9c68a0229c42c9fc6f662b93 │       7274.88 │             3 │                 0.0 │                          0.18 │
│ dc4802a71eae9be1dd28f5d788ceb526 │       6929.31 │             4 │                 0.0 │                          0.23 │
│ 459bef486812aa25204be022145caa62 │       6922.21 │             5 │                0.01 │                          0.27 │
│ ff4159b92c40ebe40454e3e6a7c35ed6 │       6726.66 │             6 │                0.01 │                          0.32 │
│ 4007669dec559734d6f53e029e360987 │       6081.54 │             7 │                0.01 │                          0.36 │
│ eebb5dda148d3893cdaf5b5ca3040ccb │       4764.34 │             8 │                0.01 │                          0.39 │
│ 48e1ac109decbb87765a3eade6854098 │       4681.78 │             9 │                0.01 │                          0.42 │
│ c8460e4251689ba205045f3ea17884a1 │       4655.88 │            10 │                0.01 │                          0.45 │
│ edde2314c6c30e864a128ac95d6b2112 │       4513.32 │            11 │                0.01 │                          0.48 │
│ a229eba70ec1c2abef51f04987deb7a5 │        4445.5 │            12 │                0.01 │                          0.51 │
│ edf81e1f3070b9dac83ec83dacdbb9bc │       4194.76 │            13 │                0.01 │                          0.53 │
│ fa562ef24d41361e476e748681810e1e │       4175.26 │            14 │                0.01 │                          0.56 │
│ ca27f3dac28fb1063faddd424c9d95fa │       4163.51 │            15 │                0.02 │                          0.59 │
│ 5e713be0853d8986528d7869a0811d2b │       4042.74 │            16 │                0.02 │                          0.61 │
│ 58483a1c055dfb600f57c5b867174542 │       4034.44 │            17 │                0.02 │                          0.64 │
│ 011875f0176909c5cf0b14a9138bb691 │       4016.91 │            18 │                0.02 │                          0.67 │
│ f0767ae738c3d90e7b737d7b8b8bb4d1 │       3979.55 │            19 │                0.02 │                          0.69 │
│ bc5e25094a7d51b6aee35236572e64f4 │        3826.8 │            20 │                0.02 │                          0.72 │
│                ·                 │           ·   │             · │                  ·  │                            ·  │
│                ·                 │           ·   │             · │                  ·  │                            ·  │
│                ·                 │           ·   │             · │                  ·  │                            ·  │
│ d8f1c3ed0de527caf0a7eceeb025b583 │       2574.38 │            81 │                0.09 │                           1.9 │
│ 0621cda5f3ee9a2e6f3ae6ebb5fcdbe1 │       2564.65 │            82 │                0.09 │                          1.92 │
│ 02ccceb879088a0253e1e46e0200bdb8 │       2512.53 │            83 │                0.09 │                          1.93 │
│ 84056c11d63b679a61f195ef043505f4 │       2487.24 │            84 │                0.09 │                          1.95 │
│ 575fa0cb05146c256ec1c9d348ec0305 │       2480.58 │            85 │                0.09 │                          1.97 │
│ 5dff3703f9d82688ab5a1c92df1e4b18 │       2467.33 │            86 │                0.09 │                          1.98 │
│ bef3ce10ea5715fbcbcbe3b266ee94c5 │       2467.17 │            87 │                0.09 │                           2.0 │
│ 0bec90ebca9ff4b2b830950bb052e52d │       2457.44 │            88 │                0.09 │                          2.01 │
│ 8e07cbdbbb24328ece74135e2a81405b │       2455.12 │            89 │                 0.1 │                          2.03 │
│ d3ef55d6de8e4be1d4b905e8169224b5 │       2452.12 │            90 │                 0.1 │                          2.05 │
│ d77aa95864ae5b42160937615628723a │        2450.1 │            91 │                 0.1 │                          2.06 │
│ 85475e754525d6d222d917dbc8251801 │       2438.51 │            92 │                 0.1 │                          2.08 │
│ 24c0598e5978021ede868fbf7526544a │       2429.68 │            93 │                 0.1 │                          2.09 │
│ 98133dfcdb0c24fa03c9eb4f0d69a6c4 │        2416.0 │            94 │                 0.1 │                          2.11 │
│ 86df00dc5fd68f4dd5d5945ca19f3ed6 │       2400.48 │            95 │                 0.1 │                          2.12 │
│ 87070b00f89fa49dd0b01ff4bf075b8c │       2389.78 │            96 │                 0.1 │                          2.14 │
│ e3e0e9112264452e4700d977ce02a4d1 │        2384.5 │            97 │                 0.1 │                          2.16 │
│ 7b0eaf68a16e4808e5388c67345033c9 │       2340.08 │            98 │                 0.1 │                          2.17 │
│ c53a15252bb69a238a59b79c58a84bcf │       2338.48 │            99 │                0.11 │                          2.19 │
│ 6963ee67570e4454bf00b3e5fe52f734 │        2337.4 │           100 │                0.11 │                           2.2 │
└──────────────────────────────────┴───────────────┴───────────────┴─────────────────────┴───────────────────────────────┘
  100 rows (40 shown)                                                                                          5 columns
memory D WITH customer_revenue AS (
             SELECT
                 customer_unique_id,
                 SUM(revenue) AS total_revenue
             FROM delivered_orders
             GROUP BY customer_unique_id
         ),
         
         ranked AS (
             SELECT
                 *,
                 ROW_NUMBER() OVER (
                     ORDER BY total_revenue DESC
                 ) AS rn,
                 COUNT(*) OVER () AS total_customers,
                 SUM(total_revenue) OVER () AS overall_revenue
             FROM customer_revenue
         )
         
         SELECT
             ROUND(SUM(total_revenue), 2) AS top_20_revenue,
         
             ROUND(
                 SUM(total_revenue) * 100.0
                 / MAX(overall_revenue),
                 2
             ) AS top_20_revenue_percentage
         
         FROM ranked
         WHERE rn <= CEIL(total_customers * 0.20);
┌────────────────┬───────────────────────────┐
│ top_20_revenue │ top_20_revenue_percentage │
│     double     │          double           │
├────────────────┼───────────────────────────┤
│     8253549.61 │                     53.53 │
└────────────────┴───────────────────────────┘
memory D SELECT
             seller_state,
             COUNT(*) AS total_sellers
         FROM sellers
         GROUP BY seller_state
         ORDER BY total_sellers DESC
         LIMIT 5;
┌──────────────┬───────────────┐
│ seller_state │ total_sellers │
│   varchar    │     int64     │
├──────────────┼───────────────┤
│ SP           │          1849 │
│ PR           │           349 │
│ MG           │           244 │
│ SC           │           190 │
│ RJ           │           171 │
└──────────────┴───────────────┘
memory D SELECT
             review_score,
             COUNT(*) AS total_reviews,
             ROUND(
                 COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
                 2
             ) AS review_percentage
         FROM reviews
         GROUP BY review_score
         ORDER BY review_score;
┌──────────────┬───────────────┬───────────────────┐
│ review_score │ total_reviews │ review_percentage │
│    int64     │     int64     │      double       │
├──────────────┼───────────────┼───────────────────┤
│            1 │         11424 │             11.51 │
│            2 │          3151 │              3.18 │
│            3 │          8179 │              8.24 │
│            4 │         19142 │             19.29 │
│            5 │         57328 │             57.78 │
└──────────────┴───────────────┴───────────────────┘
memory D SELECT
             COALESCE(t.product_category_name_english, 'Unknown') AS category,
             COUNT(*) AS items_sold
         FROM order_items oi
         JOIN products p
             ON oi.product_id = p.product_id
         LEFT JOIN category_translation t
             ON p.product_category_name = t.product_category_name
         GROUP BY category
         ORDER BY items_sold DESC
         LIMIT 5;
┌───────────────────────┬────────────┐
│       category        │ items_sold │
│        varchar        │   int64    │
├───────────────────────┼────────────┤
│ bed_bath_table        │      11115 │
│ health_beauty         │       9670 │
│ sports_leisure        │       8641 │
│ furniture_decor       │       8334 │
│ computers_accessories │       7827 │
└───────────────────────┴────────────┘
memory D SELECT
             DATE_TRUNC('month', purchased_at) AS month,
             COUNT(*) AS delivered_orders,
             ROUND(
                 AVG(DATE_DIFF('day', purchased_at, delivered_at)),
                 2
             ) AS avg_delivery_days
         FROM delivered_orders
         WHERE purchased_at >= TIMESTAMP '2018-01-01'
           AND purchased_at < TIMESTAMP '2018-09-01'
           AND delivered_at IS NOT NULL
         GROUP BY month
         ORDER BY month;
┌─────────────────────┬──────────────────┬───────────────────┐
│        month        │ delivered_orders │ avg_delivery_days │
│      timestamp      │      int64       │      double       │
├─────────────────────┼──────────────────┼───────────────────┤
│ 2018-01-01 00:00:00 │             7069 │             14.01 │
│ 2018-02-01 00:00:00 │             6555 │             16.87 │
│ 2018-03-01 00:00:00 │             7003 │             16.24 │
│ 2018-04-01 00:00:00 │             6798 │             11.42 │
│ 2018-05-01 00:00:00 │             6749 │             11.34 │
│ 2018-06-01 00:00:00 │             6096 │              9.16 │
│ 2018-07-01 00:00:00 │             6156 │              8.89 │
│ 2018-08-01 00:00:00 │             6351 │              7.66 │
└─────────────────────┴──────────────────┴───────────────────┘
memory D SELECT
             payment_type,
             COUNT(*) AS total_payments,
             ROUND(AVG(payment_value), 2) AS average_payment,
             ROUND(AVG(payment_installments), 2) AS average_installments
         FROM payments
         WHERE payment_type <> 'not_defined'
         GROUP BY payment_type
         ORDER BY total_payments DESC;
┌──────────────┬────────────────┬─────────────────┬──────────────────────┐
│ payment_type │ total_payments │ average_payment │ average_installments │
│   varchar    │     int64      │     double      │        double        │
├──────────────┼────────────────┼─────────────────┼──────────────────────┤
│ credit_card  │          76795 │          163.32 │                 3.51 │
│ boleto       │          19784 │          145.03 │                  1.0 │
│ voucher      │           5775 │            65.7 │                  1.0 │
│ debit_card   │           1529 │          142.57 │                  1.0 │
└──────────────┴────────────────┴─────────────────┴──────────────────────┘
memory D ecommerce-sql-project/
         │
         ├── dataset/
         │   └── Olist CSV files
         │
         ├── sql/
         │   ├── 01_data_quality.sql
         │   ├── 02_create_views.sql
         │   ├── 03_revenue_analysis.sql
         │   ├── 04_delivery_analysis.sql
         │   ├── 05_cohort_analysis.sql
         │   ├── 06_rfm_segmentation.sql
         │   └── 07_revenue_concentration.sql
         │
         ├── outputs/
         │   ├── monthly_revenue.csv
         │   ├── delivery_analysis.csv
         │   ├── cohort_retention.csv
         │   └── rfm_segments.csv
         │
         └── README.md
         
