-- Reproducer for state_mismatch__infoschemacolumns__value_diff__numeric_precision_radix__3e40ef8a
-- Signature: STATE_MISMATCH|infoSchemaColumns|VALUE_DIFF|numeric_precision_radix
-- Reduced from V20260929_133254__.sql: 54 -> 6 statements, 376 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE departments (
    department_id SERIAL,
    department_name VARCHAR(150)
);

CREATE TABLE employees (
    employee_id SERIAL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INT
);

CREATE TABLE customers (
    customer_id SERIAL,
    company_name VARCHAR(200),
    credit_limit NUMERIC(12, 2)
);

CREATE TABLE orders (
    order_id SERIAL,
    customer_id INT,
    employee_id INT,
    order_date TIMESTAMP WITHOUT TIME ZONE,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    freight_charge NUMERIC(10, 2)
);

CREATE TABLE order_items (
    order_item_id SERIAL,
    order_id INT,
    quantity INT,
    unit_price NUMERIC(10, 2),
    discount_percentage NUMERIC(5, 2),
    tax_rate NUMERIC(5, 2)
);

CREATE VIEW order_details_summary AS
SELECT 
    o.order_id,
    o.order_date,
    c.company_name AS customer_name,
    c.credit_limit,
    e.first_name || ' ' || e.last_name AS sales_representative,
    d.department_name,
    COUNT(oi.order_item_id) AS total_distinct_items,
    SUM(oi.quantity) AS total_quantity_ordered,
    SUM(oi.quantity * oi.unit_price) AS gross_amount,
    SUM((oi.quantity * oi.unit_price) * (oi.discount_percentage / 100.00)) AS total_discount,
    SUM((oi.quantity * oi.unit_price) * (1.00 - (oi.discount_percentage / 100.00)) * (1.00 + (oi.tax_rate / 100.00))) + COALESCE(o.freight_charge, 0.00) AS net_amount_with_tax,
    COALESCE(
        CASE 
            WHEN o.shipped_date IS NULL THEN 'Not Shipped'
            WHEN o.shipped_date <= o.required_date THEN 'On Time'
            ELSE 'Delayed'
        END, 'Unknown'
    ) AS shipping_status_classification,
    EXTRACT(DAY FROM (o.shipped_date - o.order_date)) AS processing_days
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN employees e ON o.employee_id = e.employee_id
LEFT JOIN departments d ON e.department_id = d.department_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_date, c.company_name, c.credit_limit, e.first_name, e.last_name, d.department_name, o.shipped_date, o.required_date, o.freight_charge;
