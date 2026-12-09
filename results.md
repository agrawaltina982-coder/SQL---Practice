# Query results

## Q1: Total revenue, order count and average order value (aggregation)

| orders | revenue | avg_order_value |
|---|---|---|
| 362 | 3566415.0 | 9851.98 |

## Q2: Revenue by product category (JOIN + GROUP BY)

| category | units_sold | revenue |
|---|---|---|
| Electronics | 542 | 1864258.0 |
| Clothing | 357 | 542643.0 |
| Home | 323 | 524227.0 |
| Sports | 339 | 429361.0 |
| Books | 274 | 205926.0 |

## Q3: Top 5 customers by spend (JOIN, GROUP BY, ORDER BY, LIMIT)

| customer_id | name | city | total_spent |
|---|---|---|---|
| 169 | Sneha Verma | Bengaluru | 73774.0 |
| 180 | Diya Reddy | Mumbai | 68449.0 |
| 77 | Sahil Nair | Hyderabad | 68373.0 |
| 70 | Rahul Verma | Bengaluru | 66369.0 |
| 1 | Isha Sharma | Bengaluru | 64582.0 |

## Q4: Monthly revenue (date functions)

| month | revenue |
|---|---|
| 2025-01 | 19494.0 |
| 2025-02 | 33481.0 |
| 2025-03 | 51315.0 |
| 2025-04 | 87121.0 |
| 2025-05 | 109744.0 |
| 2025-06 | 93461.0 |
| 2025-07 | 103730.0 |
| 2025-08 | 201211.0 |
| 2025-09 | 184248.0 |
| 2025-10 | 209407.0 |
| 2025-11 | 227917.0 |
| 2025-12 | 273461.0 |

## Q5: Customers who never placed an order (LEFT JOIN + IS NULL)

| customer_id | name | city |
|---|---|---|
| 5 | Sahil Verma | Bengaluru |
| 8 | Kabir Verma | Pune |
| 13 | Tara Verma | Nagpur |
| 17 | Nikhil Nair | Mumbai |
| 26 | Kabir Reddy | Pune |
| 28 | Arjun Khan | Kochi |
| 33 | Riya Deshmukh | Pune |
| 41 | Riya Khan | Bengaluru |
| 51 | Isha Patil | Delhi |
| 52 | Arjun Gupta | Nagpur |

## Q6: Customers who spent more than the average customer (subquery)

| name | spent |
|---|---|
| Sneha Verma | 73774.0 |
| Diya Reddy | 68449.0 |
| Sahil Nair | 68373.0 |
| Rahul Verma | 66369.0 |
| Isha Sharma | 64582.0 |
| Kabir Sharma | 59484.0 |
| Sneha Khan | 56877.0 |
| Aarav Verma | 52375.0 |
| Anaya Nair | 51373.0 |
| Meera Reddy | 50274.0 |

## Q7: Rank products by revenue inside each category (RANK window function)

| category | name | revenue | rank_in_category |
|---|---|---|---|
| Books | Data Science Handbook | 83524.0 | 1 |
| Books | Deep Learning Basics | 57536.0 | 2 |
| Books | Python Crash Course | 34143.0 | 3 |
| Books | SQL in 10 Minutes | 30723.0 | 4 |
| Clothing | Running Shoes | 242919.0 | 1 |
| Clothing | Denim Jeans | 134316.0 | 2 |
| Clothing | Hoodie | 113013.0 | 3 |
| Clothing | Cotton T-Shirt | 52395.0 | 4 |
| Electronics | Noise Cancelling Headphones | 935883.0 | 1 |
| Electronics | Mechanical Keyboard | 332405.0 | 2 |
| Electronics | USB-C Hub | 206885.0 | 3 |
| Electronics | Bluetooth Speaker | 177429.0 | 4 |

## Q8: Running total of monthly revenue (SUM OVER)

| month | revenue | running_total |
|---|---|---|
| 2025-01 | 19494.0 | 19494.0 |
| 2025-02 | 33481.0 | 52975.0 |
| 2025-03 | 51315.0 | 104290.0 |
| 2025-04 | 87121.0 | 191411.0 |
| 2025-05 | 109744.0 | 301155.0 |
| 2025-06 | 93461.0 | 394616.0 |
| 2025-07 | 103730.0 | 498346.0 |
| 2025-08 | 201211.0 | 699557.0 |
| 2025-09 | 184248.0 | 883805.0 |
| 2025-10 | 209407.0 | 1093212.0 |
| 2025-11 | 227917.0 | 1321129.0 |
| 2025-12 | 273461.0 | 1594590.0 |

## Q9: Month-over-month revenue growth % (LAG)

| month | revenue | prev_month | growth_pct |
|---|---|---|---|
| 2025-01 | 19494.0 | None | None |
| 2025-02 | 33481.0 | 19494.0 | 71.8 |
| 2025-03 | 51315.0 | 33481.0 | 53.3 |
| 2025-04 | 87121.0 | 51315.0 | 69.8 |
| 2025-05 | 109744.0 | 87121.0 | 26.0 |
| 2025-06 | 93461.0 | 109744.0 | -14.8 |
| 2025-07 | 103730.0 | 93461.0 | 11.0 |
| 2025-08 | 201211.0 | 103730.0 | 94.0 |
| 2025-09 | 184248.0 | 201211.0 | -8.4 |
| 2025-10 | 209407.0 | 184248.0 | 13.7 |
| 2025-11 | 227917.0 | 209407.0 | 8.8 |
| 2025-12 | 273461.0 | 227917.0 | 20.0 |

## Q10: Customer segments by lifetime value (CTE + CASE)

| segment | customers | avg_spent |
|---|---|---|
| High | 72 | 37396.14 |
| Medium | 54 | 13681.78 |
| Low | 31 | 4357.32 |

## Q11: Best-selling product per category (ROW_NUMBER)

| category | name | units |
|---|---|---|
| Books | SQL in 10 Minutes | 77 |
| Clothing | Cotton T-Shirt | 105 |
| Electronics | Noise Cancelling Headphones | 117 |
| Home | Notebook Pack | 105 |
| Sports | Badminton Racket | 90 |

## Q12: Repeat customers with 3+ delivered orders (HAVING)

| name | delivered_orders |
|---|---|
| Sahil Nair | 7 |
| Sneha Verma | 7 |
| Diya Patil | 6 |
| Diya Reddy | 6 |
| Rahul Verma | 6 |
| Vikram Deshmukh | 6 |
| Anaya Iyer | 5 |
| Sneha Khan | 5 |
| Aarav Gupta | 4 |
| Aarav Verma | 4 |

## Q13: Average order value by city (multi-table JOIN)

| city | orders | avg_order_value |
|---|---|---|
| Bengaluru | 58 | 11006.78 |
| Kochi | 30 | 10652.83 |
| Delhi | 50 | 10328.08 |
| Pune | 40 | 9767.55 |
| Nagpur | 61 | 9761.13 |
| Hyderabad | 33 | 9593.88 |
| Mumbai | 42 | 9418.86 |
| Chennai | 48 | 8202.33 |

## Q14: Products that were never sold (NOT EXISTS)

| product_id | name | category |
|---|---|---|
| 23 | Smart Watch (discontinued) | Electronics |
| 24 | Gift Card Holder | Home |

## Q15: Cancellation rate per category (conditional aggregation)

| category | orders | cancelled_lines | cancel_pct |
|---|---|---|---|
| Books | 135 | 26 | 16.3 |
| Electronics | 247 | 47 | 14.8 |
| Sports | 155 | 23 | 12.1 |
| Clothing | 162 | 23 | 11.7 |
| Home | 162 | 16 | 8.8 |
