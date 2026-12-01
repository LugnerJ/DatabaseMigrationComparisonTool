-- Reproducer for state_mismatch__infoschemacolumns__value_diff__numeric_precision__e1ce1fcc
-- Signature: STATE_MISMATCH|infoSchemaColumns|VALUE_DIFF|numeric_precision
-- Reduced from V20260720_161509__.sql: 49 -> 4 statements, 168 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE departments (
    department_id SERIAL,
    name VARCHAR(150)
);

CREATE TABLE employees (
    employee_id SERIAL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INT
);

CREATE TABLE orders (
    order_id SERIAL,
    employee_id INT,
    total_amount NUMERIC(15, 2)
);

CREATE VIEW sales_performance_summary AS
WITH sales_metrics AS (
    SELECT
        e.employee_id,
        e.first_name || ' ' || e.last_name AS employee_name,
        d.name AS department_name,
        COUNT(DISTINCT o.order_id) AS total_orders_handled,
        COALESCE(SUM(o.total_amount), 0) AS gross_sales_value,
        COALESCE(AVG(o.total_amount), 0) AS average_order_value,
        RANK() OVER (PARTITION BY d.department_id ORDER BY COALESCE(SUM(o.total_amount), 0) DESC) AS sales_rank_in_dept
    FROM employees e
    INNER JOIN departments d ON e.department_id = d.department_id
    LEFT JOIN orders o ON e.employee_id = o.employee_id
    GROUP BY e.employee_id, e.first_name, e.last_name, d.name, d.department_id
)
SELECT
    employee_id,
    employee_name,
    department_name,
    total_orders_handled,
    gross_sales_value,
    average_order_value,
    sales_rank_in_dept,
    CASE
        WHEN gross_sales_value > 5000 THEN 'Elite Performer'
        WHEN gross_sales_value BETWEEN 2000 AND 5000 THEN 'Solid Performer'
        ELSE 'Needs Support/Onboarding'
    END AS performance_bracket
FROM sales_metrics;
