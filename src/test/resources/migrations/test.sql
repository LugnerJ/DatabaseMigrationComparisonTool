CREATE TABLE droppable_customers (
                                     customer_id SERIAL,
                                     first_name VARCHAR(100),
                                     last_name VARCHAR(100),
                                     email VARCHAR(255)
);
CREATE TABLE droppable_orders (
                                  order_id SERIAL,
                                  customer_id INTEGER,
                                  order_date TIMESTAMP WITH TIME ZONE,
                                  shipping_cost NUMERIC(10, 2),
                                  total_amount NUMERIC(12, 2)
);
CREATE TABLE droppable_order_items (
                                       order_item_id SERIAL,
                                       order_id INTEGER,
                                       quantity INTEGER,
                                       unit_price NUMERIC(12, 2),
                                       discount_amount NUMERIC(12, 2),
                                       tax_rate NUMERIC(5, 4)
);
CREATE OR REPLACE VIEW droppable_sales_report_view AS
SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_full_name,
    c.email AS customer_email,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(oi.order_item_id) AS total_items_purchased,
    SUM(oi.quantity * oi.unit_price) AS gross_sales_amount,
    SUM(oi.quantity * oi.discount_amount) AS total_discounts_applied,
    SUM((oi.quantity * (oi.unit_price - oi.discount_amount)) * oi.tax_rate) AS total_tax_collected,
    SUM((oi.quantity * (oi.unit_price - oi.discount_amount)) * (1.0000 + oi.tax_rate)) + SUM(DISTINCT o.shipping_cost) AS net_sales_including_shipping,
    AVG(o.total_amount) AS average_order_value,
    MAX(o.order_date) AS most_recent_purchase_date
FROM droppable_customers c
         JOIN droppable_orders o ON c.customer_id = o.customer_id
         JOIN droppable_order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email;
