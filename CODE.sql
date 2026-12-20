select * from `workspace`.`default`.`fnb_database` limit 100;


-- view all records
SELECT *
FROM `workspace`.`default`.`fnb_database` 
ORDER BY Date
LIMIT 20;

--check number of records
SELECT COUNT(*) AS total_records
FROM `workspace`.`default`.`fnb_database`;

--check data range
SELECT
    MIN(Date) AS first_date,
    MAX(Date) AS last_date
FROM `workspace`.`default`.`fnb_database`;


SELECT
    COUNT(*) AS total_records,

    COUNT_IF(Date IS NULL) AS missing_dates,

    COUNT_IF(Sales IS NULL) AS missing_sales,

    COUNT_IF(`Cost Of Sales` IS NULL) AS missing_costs,

    COUNT_IF(`Quantity Sold` IS NULL) AS missing_quantity,

    COUNT(DISTINCT Date) AS unique_dates,

    COUNT(*) - COUNT(DISTINCT Date) AS duplicate_dates,

    COUNT_IF(Sales <= 0) AS invalid_sales,

    COUNT_IF(`Cost Of Sales` <= 0) AS invalid_costs,

    COUNT_IF(`Quantity Sold` <= 0) AS invalid_quantity

FROM `workspace`.`default`.`fnb_database`;



-creating a clean dataset

CREATE OR REPLACE TABLE `workspace`.`default`.`fnb_database_cleaned` AS

SELECT
    CAST(Date AS DATE) AS sales_date,

    CAST(Sales AS DOUBLE) AS sales,

    CAST(`Cost Of Sales` AS DOUBLE) AS cost_of_sales,

    CAST(`Quantity Sold` AS BIGINT) AS quantity_sold

FROM  `workspace`.`default`.`fnb_database`

WHERE
    Date IS NOT NULL
    AND Sales IS NOT NULL
    AND `Cost Of Sales` IS NOT NULL
    AND `Quantity Sold` IS NOT NULL
    AND Sales > 0
    AND `Cost Of Sales` > 0
    AND `Quantity Sold` > 0;

SELECT *
FROM `workspace`.`default`.`fnb_database_cleaned`
ORDER BY sales_date;

--calculating the metrics

CREATE OR REPLACE TABLE `workspace`.`default`.`fnb_database_cleaned` AS

SELECT

    sales_date,

    sales,

    cost_of_sales,

    quantity_sold,

    -- 1. Daily selling price per unit
    ROUND(
        sales / quantity_sold, 2
    ) AS selling_price_per_unit,

    -- 2. Daily gross profit
    ROUND(
        sales - cost_of_sales, 2
    ) AS gross_profit,

    -- 3. Daily gross profit percentage
    ROUND(
        ((sales - cost_of_sales) / sales) * 100, 2
    ) AS gross_profit_percentage,

    -- Cost per unit
    ROUND(
        cost_of_sales / quantity_sold, 2
    ) AS cost_per_unit,

    -- 4. Gross profit per unit
    ROUND(
        (sales - cost_of_sales) / quantity_sold, 2
    ) AS gross_profit_per_unit,

    -- 5. Gross profit percentage per unit
    ROUND(
        (
            ((sales - cost_of_sales) / quantity_sold)
            /
            (sales / quantity_sold)
        ) * 100, 2
    ) AS gross_profit_percentage_per_unit

FROM `workspace`.`default`.`fnb_database_cleaned`;

SELECT *
FROM `workspace`.`default`.`fnb_database_cleaned`
ORDER BY sales_date;


--calculating the average unit selling price


CREATE OR REPLACE TABLE `workspace`.`default`.`fnb_database_summary` AS

SELECT 

    ROUND(SUM(sales), 2) AS total_sales,

    SUM(quantity_sold) AS total_units_sold,

    ROUND(
        SUM(sales) / SUM(quantity_sold), 2
    ) AS average_unit_selling_price,

    ROUND(SUM(cost_of_sales), 2) AS total_cost_of_sales,

    ROUND(
        SUM(sales) - SUM(cost_of_sales), 2
    ) AS total_gross_profit,

    ROUND(
        (
            SUM(sales) - SUM(cost_of_sales)
        ) / SUM(sales) * 100, 2
    ) AS overall_gross_profit_percentage

FROM `workspace`.`default`.`fnb_database_cleaned`;

CREATE OR REPLACE TABLE `workspace`.`default`.`fnb_monthly_summary` AS
SELECT

    YEAR(sales_date) AS sales_year,

    MONTH(sales_date) AS sales_month,

    ROUND(SUM(sales), 2) AS monthly_sales,

    SUM(quantity_sold) AS monthly_quantity,

    ROUND(
        SUM(sales) - SUM(cost_of_sales), 2
    ) AS monthly_gross_profit,

    ROUND(
        (
            SUM(sales) - SUM(cost_of_sales)
        ) / SUM(sales) * 100, 2
    ) AS gross_profit_margin

FROM `workspace`.`default`.`fnb_database_cleaned`

GROUP BY
    YEAR(sales_date),
    MONTH(sales_date)

ORDER BY
    sales_year,
    sales_month;

SELECT *
FROM `workspace`.`default`.`fnb_monthly_summary`
ORDER BY sales_year, sales_month;


--HIGHEST PERFORMING SALES DAYS

SELECT

    sales_date,

    sales,

    quantity_sold,

    selling_price_per_unit,

    gross_profit

FROM `workspace`.`default`.`fnb_database_cleaned`

ORDER BY sales DESC

LIMIT 10;

-- MOST PROFITABLE DAYS

SELECT

    sales_date,

    sales,

    cost_of_sales,

    gross_profit,

    gross_profit_percentage

FROM `workspace`.`default`.`fnb_database_cleaned`

ORDER BY gross_profit DESC

LIMIT 10;

--SALES PERFORMANCE BY THE DAY OF THE WEEK

SELECT

    DAYNAME(sales_date) AS day_of_week,

    ROUND(AVG(sales), 2) AS average_daily_sales,

    ROUND(AVG(quantity_sold), 2) AS average_quantity_sold,

    ROUND(AVG(gross_profit), 2) AS average_gross_profit

FROM `workspace`.`default`.`fnb_database_cleaned`

GROUP BY DAYOFWEEK(sales_date), DAYNAME(sales_date)

ORDER BY DAYOFWEEK(sales_date);

--SELLING PRICE VS QUANTITY SOLD

SELECT

    ROUND(selling_price_per_unit, 0) AS price_band,

    COUNT(*) AS number_of_days,

    ROUND(AVG(quantity_sold), 2) AS average_quantity_sold,

    ROUND(AVG(sales), 2) AS average_sales,

    ROUND(AVG(gross_profit), 2) AS average_gross_profit

FROM `workspace`.`default`.`fnb_database_cleaned`

GROUP BY ROUND(selling_price_per_unit, 0)

ORDER BY price_band;

SELECT *
FROM `workspace`.`default`.`fnb_database_cleaned`;

select * from `workspace`.`default`.`FNB_ANOJE` limit 100;

CREATE OR REPLACE TABLE final_table AS
WITH base AS (
    SELECT
        *,
        LAG(quantity_sold)          OVER (ORDER BY sales_date) AS prev_quantity,
        LAG(selling_price_per_unit) OVER (ORDER BY sales_date) AS prev_price
    FROM `workspace`.`default`.`FNB_ANOJE`
)
SELECT
    sales_date, sales, cost_of_sales, quantity_sold, selling_price_per_unit,
    gross_profit, gross_profit_percentage, cost_per_unit,
    gross_profit_per_unit, gross_profit_percentage_per_unit,

    -- calendar columns
    YEAR(sales_date)                 AS sales_year,
    QUARTER(sales_date)              AS sales_quarter,
    MONTH(sales_date)                AS month_number,
    DATE_FORMAT(sales_date, 'MMMM')  AS month_name,
    DATE_FORMAT(sales_date, 'EEEE')  AS day_name,
    CASE WHEN DAYOFWEEK(sales_date) IN (1, 7)
         THEN 'Weekend' ELSE 'Weekday' END AS day_type,

    -- profit flag
    CASE WHEN gross_profit > 0 THEN 'Profit'
         WHEN gross_profit < 0 THEN 'Loss'
         ELSE 'Break-even' END AS profit_status,

    -- running total and 7-record moving average
    SUM(sales) OVER (ORDER BY sales_date) AS running_total_sales,
    AVG(sales) OVER (ORDER BY sales_date
                     ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS avg_sales_7_records,

    -- change from the previous record
    ROUND((selling_price_per_unit - prev_price) * 100.0
          / NULLIF(prev_price, 0), 2) AS price_change_pct,
    ROUND((quantity_sold - prev_quantity) * 100.0
          / NULLIF(prev_quantity, 0), 2) AS quantity_change_pct
FROM base;

SELECT *
FROM `workspace`.`default`.`FNB_ANOJE`;

CREATE OR REPLACE TABLE final_summary AS
SELECT
    CASE WHEN GROUPING(sales_year) = 1   THEN 'Grand total'
         WHEN GROUPING(month_number) = 1 THEN 'Year total'
         ELSE 'Month total' END AS row_type,
    sales_year,
    month_number,
    SUM(sales)         AS total_sales,
    SUM(cost_of_sales) AS total_cost,
    SUM(quantity_sold) AS total_quantity,
    SUM(gross_profit)  AS total_gross_profit,
    ROUND(SUM(gross_profit) * 100.0 / NULLIF(SUM(sales), 0), 2) AS gross_profit_pct,
    ROUND(SUM(sales) / NULLIF(SUM(quantity_sold), 0), 2)        AS avg_price_per_unit
FROM `workspace`.`default`.`final_table`
GROUP BY ROLLUP (sales_year, month_number)
ORDER BY sales_year, month_number;

SELECT *
FROM `workspace`.`default`.`final_table`;


CREATE OR REPLACE TABLE final_summar AS
WITH daily AS (
    SELECT
        *,
        CASE WHEN selling_price_per_unit < 34 THEN 'Low'
             WHEN selling_price_per_unit < 39 THEN 'Medium'
             ELSE 'High' END AS price_band,
        SUM(gross_profit) OVER (ORDER BY sales_date) AS running_total_profit,
        SUM(sales) OVER (PARTITION BY sales_year, month_number
                         ORDER BY sales_date) AS month_to_date_sales,
        RANK() OVER (PARTITION BY sales_year, month_number
                     ORDER BY sales DESC) AS sales_rank_in_month,
        LAG(sales) OVER (ORDER BY sales_date) AS previous_day_sales,
        ROUND(quantity_change_pct / NULLIF(price_change_pct, 0), 2) AS price_elasticity
    FROM `workspace`.`default`.`final_table`
),
totals AS (
    SELECT
        CASE WHEN GROUPING(sales_quarter) = 0 THEN 'Quarter total'
             ELSE 'Year total' END AS row_type,
        sales_year,
        sales_quarter,
        SUM(sales)         AS sales,
        SUM(cost_of_sales) AS cost_of_sales,
        SUM(quantity_sold) AS quantity_sold,
        SUM(gross_profit)  AS gross_profit
    FROM `workspace`.`default`.`final_table`
    GROUP BY ROLLUP (sales_year, sales_quarter)
    HAVING GROUPING(sales_year) = 0
)
SELECT
    'Day' AS row_type, sales_year, sales_quarter, sales_date,
    sales, cost_of_sales, quantity_sold, gross_profit,
    gross_profit_percentage, price_band, running_total_profit,
    month_to_date_sales, sales_rank_in_month, previous_day_sales,
    price_elasticity
FROM daily
UNION ALL
SELECT
    row_type, sales_year, sales_quarter, NULL AS sales_date,
    sales, cost_of_sales, quantity_sold, gross_profit,
    NULL AS gross_profit_percentage, NULL AS price_band,
    NULL AS running_total_profit, NULL AS month_to_date_sales,
    NULL AS sales_rank_in_month, NULL AS previous_day_sales,
    NULL AS price_elasticity
FROM totals;

SELECT *
FROM `workspace`.`default`.`final_table`;
