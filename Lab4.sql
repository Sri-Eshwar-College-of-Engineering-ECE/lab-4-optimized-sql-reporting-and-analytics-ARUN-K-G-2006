-- Create base tables for reporting
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    category VARCHAR(100),
    subcategory VARCHAR(100),
    unit_price DECIMAL(10,2) NOT NULL,
    cost DECIMAL(10,2),
    launch_date DATE
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(200),
    city VARCHAR(100),
    state VARCHAR(50),
    country VARCHAR(50),
    registration_date DATE,
    customer_segment VARCHAR(50)
);

CREATE TABLE sales (
    sale_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    customer_id INTEGER REFERENCES customers(customer_id),
    sale_date DATE NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    discount DECIMAL(5,2) DEFAULT 0,
    total_amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50)
);

-- Insert sample data
INSERT INTO products (product_name, category, subcategory, unit_price, cost, launch_date) VALUES
    ('Smartphone X', 'Electronics', 'Mobiles', 699.99, 450.00, '2024-01-15'),
    ('Laptop Pro', 'Electronics', 'Computers', 1299.99, 850.00, '2024-02-01'),
    ('Wireless Earbuds', 'Electronics', 'Audio', 149.99, 75.00, '2024-01-10'),
    ('Running Shoes', 'Sports', 'Footwear', 89.99, 45.00, '2024-01-20'),
    ('Yoga Mat', 'Sports', 'Fitness', 29.99, 12.00, '2024-02-05'),
    ('Coffee Maker', 'Home', 'Appliances', 79.99, 40.00, '2024-01-25'),
    ('Desk Chair', 'Furniture', 'Office', 199.99, 110.00, '2024-02-10'),
    ('LED TV 55"', 'Electronics', 'TV', 549.99, 380.00, '2024-01-05'),
    ('Backpack', 'Fashion', 'Accessories', 49.99, 22.00, '2024-02-15'),
    ('Watch', 'Fashion', 'Accessories', 199.99, 85.00, '2024-01-30');

INSERT INTO customers (first_name, last_name, email, city, state, country, registration_date, customer_segment) VALUES
    ('John', 'Smith', 'john.smith@email.com', 'New York', 'NY', 'USA', '2023-01-15', 'Premium'),
    ('Emma', 'Johnson', 'emma.j@email.com', 'Los Angeles', 'CA', 'USA', '2023-02-20', 'Regular'),
    ('Michael', 'Brown', 'michael.b@email.com', 'Chicago', 'IL', 'USA', '2023-03-10', 'Premium'),
    ('Sarah', 'Davis', 'sarah.d@email.com', 'Houston', 'TX', 'USA', '2023-04-05', 'Regular'),
    ('James', 'Wilson', 'james.w@email.com', 'Phoenix', 'AZ', 'USA', '2023-05-12', 'Budget'),
    ('Lisa', 'Anderson', 'lisa.a@email.com', 'Philadelphia', 'PA', 'USA', '2023-06-18', 'Regular'),
    ('Robert', 'Taylor', 'robert.t@email.com', 'San Antonio', 'TX', 'USA', '2023-07-22', 'Premium'),
    ('Mary', 'Thomas', 'mary.t@email.com', 'San Diego', 'CA', 'USA', '2023-08-30', 'Budget'),
    ('David', 'Jackson', 'david.j@email.com', 'Dallas', 'TX', 'USA', '2023-09-14', 'Regular'),
    ('Patricia', 'White', 'patricia.w@email.com', 'San Jose', 'CA', 'USA', '2023-10-25', 'Premium');

INSERT INTO sales (product_id, customer_id, sale_date, quantity, unit_price, discount, total_amount, payment_method) VALUES
    (1, 1, '2024-02-01', 2, 699.99, 0, 1399.98, 'Credit Card'),
    (2, 2, '2024-02-01', 1, 1299.99, 50.00, 1249.99, 'PayPal'),
    (3, 3, '2024-02-02', 3, 149.99, 10.00, 439.97, 'Credit Card'),
    (4, 4, '2024-02-02', 2, 89.99, 0, 179.98, 'Debit Card'),
    (5, 5, '2024-02-03', 5, 29.99, 0, 149.95, 'Cash'),
    (6, 6, '2024-02-03', 1, 79.99, 5.00, 74.99, 'Credit Card'),
    (7, 7, '2024-02-04', 2, 199.99, 20.00, 379.98, 'PayPal'),
    (8, 8, '2024-02-04', 1, 549.99, 0, 549.99, 'Credit Card'),
    (9, 9, '2024-02-05', 3, 49.99, 0, 149.97, 'Debit Card'),
    (10, 10, '2024-02-05', 1, 199.99, 15.00, 184.99, 'Credit Card'),
    (1, 2, '2024-02-06', 1, 699.99, 0, 699.99, 'PayPal'),
    (3, 4, '2024-02-06', 2, 149.99, 5.00, 294.98, 'Credit Card'),
    (2, 6, '2024-02-07', 1, 1299.99, 100.00, 1199.99, 'Credit Card'),
    (5, 8, '2024-02-07', 3, 29.99, 0, 89.97, 'Cash'),
    (8, 10, '2024-02-08', 1, 549.99, 25.00, 524.99, 'PayPal'),
    (4, 1, '2024-02-08', 2, 89.99, 0, 179.98, 'Debit Card'),
    (7, 3, '2024-02-09', 1, 199.99, 0, 199.99, 'Credit Card'),
    (10, 5, '2024-02-09', 2, 199.99, 30.00, 369.98, 'PayPal'),
    (6, 7, '2024-02-10', 2, 79.99, 0, 159.98, 'Credit Card'),
    (9, 9, '2024-02-10', 1, 49.99, 0, 49.99, 'Debit Card');

-- REPORT 1: Sales Trends with Moving Averages and YoY Comparison
WITH daily_sales AS (
    SELECT 
        sale_date,
        SUM(total_amount) AS daily_revenue,
        COUNT(DISTINCT customer_id) AS unique_customers,
        COUNT(*) AS transaction_count
    FROM sales
    GROUP BY sale_date
),
sales_with_metrics AS (
    SELECT 
        sale_date,
        daily_revenue,
        unique_customers,
        transaction_count,
        AVG(daily_revenue) OVER (ORDER BY sale_date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS moving_avg_7day,
        AVG(daily_revenue) OVER (ORDER BY sale_date ROWS BETWEEN 29 PRECEDING AND CURRENT ROW) AS moving_avg_30day,
        LAG(daily_revenue, 7) OVER (ORDER BY sale_date) AS revenue_7days_ago,
        LAG(daily_revenue, 30) OVER (ORDER BY sale_date) AS revenue_30days_ago
    FROM daily_sales
)
SELECT 
    sale_date,
    daily_revenue,
    unique_customers,
    transaction_count,
    ROUND(moving_avg_7day, 2) AS moving_avg_7day,
    ROUND(moving_avg_30day, 2) AS moving_avg_30day,
    ROUND(((daily_revenue - revenue_7days_ago) / NULLIF(revenue_7days_ago, 0)) * 100, 2) AS week_over_week_growth,
    ROUND(((daily_revenue - revenue_30days_ago) / NULLIF(revenue_30days_ago, 0)) * 100, 2) AS month_over_month_growth
FROM sales_with_metrics
ORDER BY sale_date;

-- REPORT 2: Top Performing Products with Rankings
WITH product_performance AS (
    SELECT 
        p.product_id,
        p.product_name,
        p.category,
        p.subcategory,
        SUM(s.quantity) AS total_quantity_sold,
        SUM(s.total_amount) AS total_revenue,
        SUM(s.total_amount - (s.quantity * p.cost)) AS total_profit,
        COUNT(DISTINCT s.customer_id) AS unique_buyers,
        AVG(s.discount) AS avg_discount_given
    FROM products p
    JOIN sales s ON p.product_id = s.product_id
    GROUP BY p.product_id, p.product_name, p.category, p.subcategory
),
ranked_products AS (
    SELECT 
        *,
        RANK() OVER (ORDER BY total_revenue DESC) AS revenue_rank,
        RANK() OVER (ORDER BY total_quantity_sold DESC) AS volume_rank,
        RANK() OVER (ORDER BY total_profit DESC) AS profit_rank,
        RANK() OVER (PARTITION BY category ORDER BY total_revenue DESC) AS category_rank,
        PERCENT_RANK() OVER (ORDER BY total_revenue) AS revenue_percentile,
        SUM(total_revenue) OVER (PARTITION BY category) AS category_total_revenue,
        SUM(total_revenue) OVER () AS grand_total_revenue
    FROM product_performance
)
SELECT 
    product_name,
    category,
    subcategory,
    total_quantity_sold,
    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(total_profit, 2) AS total_profit,
    ROUND((total_profit / NULLIF(total_revenue, 0)) * 100, 2) AS profit_margin_percent,
    unique_buyers,
    revenue_rank,
    volume_rank,
    profit_rank,
    category_rank,
    ROUND((total_revenue / category_total_revenue) * 100, 2) AS category_share_percent,
    ROUND((total_revenue / grand_total_revenue) * 100, 2) AS overall_share_percent,
    CASE 
        WHEN revenue_rank <= 3 THEN 'Top Performer'
        WHEN revenue_rank <= 6 THEN 'Good Performer'
        ELSE 'Needs Improvement'
    END AS performance_category
FROM ranked_products
ORDER BY revenue_rank;

-- REPORT 3: Customer Behavior Insights with RFM Analysis
WITH customer_metrics AS (
    SELECT 
        c.customer_id,
        c.first_name || ' ' || c.last_name AS customer_name,
        c.customer_segment,
        c.city,
        c.state,
        COUNT(DISTINCT s.sale_id) AS total_transactions,
        SUM(s.total_amount) AS total_spent,
        AVG(s.total_amount) AS avg_transaction_value,
        MAX(s.sale_date) AS last_purchase_date,
        MIN(s.sale_date) AS first_purchase_date,
        COUNT(DISTINCT s.product_id) AS unique_products_bought,
        SUM(s.quantity) AS total_items_purchased
    FROM customers c
    LEFT JOIN sales s ON c.customer_id = s.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name, c.customer_segment, c.city, c.state
),
rfm_scores AS (
    SELECT 
        *,
        -- Recency: Days since last purchase
        EXTRACT(DAY FROM (CURRENT_DATE - last_purchase_date)) AS days_since_last_purchase,
        -- Frequency: Total transactions
        total_transactions,
        -- Monetary: Total spent
        total_spent,
        -- NTILE scores (1-5, where 5 is best)
        NTILE(5) OVER (ORDER BY EXTRACT(DAY FROM (CURRENT_DATE - last_purchase_date)) DESC) AS recency_score,
        NTILE(5) OVER (ORDER BY total_transactions) AS frequency_score,
        NTILE(5) OVER (ORDER BY total_spent) AS monetary_score
    FROM customer_metrics
    WHERE last_purchase_date IS NOT NULL
),
rfm_segments AS (
    SELECT 
        *,
        (recency_score + frequency_score + monetary_score) AS rfm_total,
        CASE 
            WHEN (recency_score >= 4 AND frequency_score >= 4 AND monetary_score >= 4) THEN 'Champions'
            WHEN (recency_score >= 4 AND frequency_score >= 3 AND monetary_score >= 3) THEN 'Loyal Customers'
            WHEN (recency_score >= 4 AND frequency_score <= 2 AND monetary_score <= 2) THEN 'New Customers'
            WHEN (recency_score <= 2 AND frequency_score >= 4 AND monetary_score >= 4) THEN 'At Risk'
            WHEN (recency_score <= 2 AND frequency_score <= 2 AND monetary_score <= 2) THEN 'Lost'
            WHEN (recency_score >= 3 AND frequency_score <= 2 AND monetary_score >= 3) THEN 'Potential Loyalists'
            ELSE 'Regular Customers'
        END AS rfm_segment
    FROM rfm_scores
)
SELECT 
    customer_name,
    customer_segment,
    city,
    state,
    total_transactions,
    ROUND(total_spent, 2) AS total_spent,
    ROUND(avg_transaction_value, 2) AS avg_transaction_value,
    last_purchase_date,
    days_since_last_purchase,
    unique_products_bought,
    total_items_purchased,
    recency_score,
    frequency_score,
    monetary_score,
    rfm_segment,
    CASE 
        WHEN rfm_segment IN ('Champions', 'Loyal Customers') THEN 'High Value'
        WHEN rfm_segment IN ('Potential Loyalists', 'Regular Customers') THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_value_tier
FROM rfm_segments
ORDER BY rfm_total DESC, total_spent DESC;

-- REPORT 4: Sales Analytics Dashboard with Multiple Metrics
WITH date_range AS (
    SELECT GENERATE_SERIES('2024-02-01'::DATE, '2024-02-10'::DATE, '1 day'::INTERVAL) AS sale_date
),
daily_kpis AS (
    SELECT 
        d.sale_date,
        COALESCE(SUM(s.total_amount), 0) AS revenue,
        COALESCE(COUNT(DISTINCT s.customer_id), 0) AS active_customers,
        COALESCE(COUNT(s.sale_id), 0) AS transactions,
        COALESCE(SUM(s.quantity), 0) AS items_sold,
        COALESCE(AVG(s.total_amount), 0) AS avg_order_value
    FROM date_range d
    LEFT JOIN sales s ON d.sale_date = s.sale_date
    GROUP BY d.sale_date
),
category_performance AS (
    SELECT 
        s.sale_date,
        p.category,
        SUM(s.total_amount) AS category_revenue,
        RANK() OVER (PARTITION BY s.sale_date ORDER BY SUM(s.total_amount) DESC) AS category_rank
    FROM sales s
    JOIN products p ON s.product_id = p.product_id
    GROUP BY s.sale_date, p.category
),
top_categories AS (
    SELECT 
        sale_date,
        MAX(CASE WHEN category_rank = 1 THEN category END) AS top_category,
        MAX(CASE WHEN category_rank = 1 THEN category_revenue END) AS top_category_revenue
    FROM category_performance
    GROUP BY sale_date
)
SELECT 
    d.sale_date,
    d.revenue,
    d.transactions,
    d.active_customers,
    d.items_sold,
    ROUND(d.avg_order_value, 2) AS avg_order_value,
    ROUND(d.revenue / NULLIF(d.active_customers, 0), 2) AS revenue_per_customer,
    t.top_category,
    ROUND(t.top_category_revenue, 2) AS top_category_revenue,
    ROUND((t.top_category_revenue / NULLIF(d.revenue, 0)) * 100, 2) AS top_category_share_percent,
    SUM(d.revenue) OVER (ORDER BY d.sale_date) AS cumulative_revenue,
    ROUND(AVG(d.revenue) OVER (ORDER BY d.sale_date ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2) AS revenue_trend_3day
FROM daily_kpis d
LEFT JOIN top_categories t ON d.sale_date = t.sale_date
ORDER BY d.sale_date;

-- REPORT 5: Cohort Analysis - Customer Retention
WITH customer_cohorts AS (
    SELECT 
        customer_id,
        DATE_TRUNC('month', MIN(sale_date)) AS cohort_month,
        EXTRACT(MONTH FROM AGE(sale_date, MIN(sale_date) OVER (PARTITION BY customer_id))) AS months_since_first_purchase
    FROM sales
    GROUP BY customer_id, sale_date
),
cohort_size AS (
    SELECT 
        cohort_month,
        COUNT(DISTINCT customer_id) AS cohort_customers
    FROM customer_cohorts
    GROUP BY cohort_month
),
cohort_retention AS (
    SELECT 
        cc.cohort_month,
        cc.months_since_first_purchase,
        COUNT(DISTINCT cc.customer_id) AS retained_customers
    FROM customer_cohorts cc
    GROUP BY cc.cohort_month, cc.months_since_first_purchase
)
SELECT 
    cr.cohort_month,
    cr.months_since_first_purchase,
    cr.retained_customers,
    cs.cohort_customers,
    ROUND((cr.retained_customers::DECIMAL / cs.cohort_customers) * 100, 2) AS retention_rate
FROM cohort_retention cr
JOIN cohort_size cs ON cr.cohort_month = cs.cohort_month
WHERE cr.months_since_first_purchase IS NOT NULL
ORDER BY cr.cohort_month, cr.months_since_first_purchase;

-- Display all base tables
SELECT '=== PRODUCTS TABLE ===' AS table_header;
SELECT * FROM products;

SELECT '=== CUSTOMERS TABLE ===' AS table_header;
SELECT * FROM customers;

SELECT '=== SALES TABLE ===' AS table_header;
SELECT * FROM sales ORDER BY sale_date;