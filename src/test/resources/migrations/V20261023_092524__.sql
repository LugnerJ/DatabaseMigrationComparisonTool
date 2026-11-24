DROP VIEW IF EXISTS analytics_sales_summary;
DROP VIEW IF EXISTS warehouse_stock_valuation;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS erp_read_user;
DROP USER IF EXISTS erp_write_user;
DROP USER IF EXISTS erp_admin_user;

CREATE USER erp_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    dept_id INT
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(200),
    phone VARCHAR(50),
    email VARCHAR(255),
    status VARCHAR(50) DEFAULT 'Active',
    credit_limit NUMERIC(12, 2) DEFAULT 5000.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id INT PRIMARY KEY,
    location_name VARCHAR(200) NOT NULL,
    capacity_sqft INT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    unit_price NUMERIC(10, 2) NOT NULL,
    cost NUMERIC(10, 2) NOT NULL,
    weight NUMERIC(8, 2),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id INT PRIMARY KEY,
    warehouse_id INT NOT NULL,
    product_id INT NOT NULL,
    stock_level INT NOT NULL,
    reorder_point INT DEFAULT 10,
    last_updated TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_date TIMESTAMP WITHOUT TIME ZONE,
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    tax_rate NUMERIC(4, 2) DEFAULT 0.08,
    status VARCHAR(50) DEFAULT 'Pending'
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00
);

ALTER TABLE employees ADD CONSTRAINT fk_employees_departments FOREIGN KEY (dept_id) REFERENCES departments(dept_id) ON DELETE CASCADE;
ALTER TABLE inventory ADD CONSTRAINT fk_inventory_warehouses FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id) ON DELETE CASCADE;
ALTER TABLE inventory ADD CONSTRAINT fk_inventory_products FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE;
ALTER TABLE orders ADD CONSTRAINT fk_orders_customers FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE;
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_orders FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE;
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_products FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE;

INSERT INTO departments (dept_id, dept_name, budget) VALUES
(1, 'Executive', 1500000.00),
(2, 'Sales and Marketing', 850000.00),
(3, 'Logistics and Supply Chain', 1200000.00),
(4, 'Product Development', 2000000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES
(101, 'Alice', 'Smith', 'alice.smith@enterprise.corp', '2020-01-15', 125000.00, 1),
(102, 'Bob', 'Jones', 'bob.jones@enterprise.corp', '2021-03-22', 85000.00, 2),
(103, 'Charlie', 'Brown', 'charlie.brown@enterprise.corp', '2019-11-01', 95000.00, 3),
(104, 'Diana', 'Prince', 'diana.prince@enterprise.corp', '2022-06-10', 140000.00, 4);

INSERT INTO customers (customer_id, company_name, contact_name, phone, email, status, credit_limit) VALUES
(501, 'Global Industries Ltd', 'John Doe', '+1-555-0199', 'jdoe@globalind.com', 'Active', 50000.00),
(502, 'Apex Solutions', 'Jane Wright', '+1-555-0142', 'jwright@apexsol.com', 'Active', 25000.00),
(503, 'Delta Logistics', 'Bob Miller', '+1-555-0111', 'bmiller@deltalog.com', 'Suspended', 0.00);

INSERT INTO warehouses (warehouse_id, location_name, capacity_sqft, is_active) VALUES
(10, 'North-East Logistics Hub', 150000, TRUE),
(20, 'Pacific Distribution Center', 250000, TRUE),
(30, 'Midwest Sorting Facility', 80000, FALSE);

INSERT INTO products (product_id, sku, product_name, category, unit_price, cost, weight) VALUES
(1001, 'SKU-COMP-001', 'Enterprise Server Rack Pro', 'Hardware', 2499.99, 1500.00, 45.50),
(1002, 'SKU-COMP-002', 'High-Speed Fiber Switch 24P', 'Networking', 899.00, 450.00, 8.20),
(1003, 'SKU-OFF-001', 'Ergonomic Mesh Office Chair', 'Furniture', 349.99, 180.00, 15.00),
(1004, 'SKU-OFF-002', 'Smart LED Desk Lamp Pro', 'Furniture', 89.95, 40.00, 2.50);

INSERT INTO inventory (inventory_id, warehouse_id, product_id, stock_level, reorder_point) VALUES
(2001, 10, 1001, 45, 10),
(2002, 10, 1002, 120, 20),
(2003, 20, 1001, 15, 5),
(2004, 20, 1003, 300, 50),
(2005, 20, 1004, 500, 100);

INSERT INTO orders (order_id, customer_id, order_date, shipping_date, total_amount, tax_rate, status) VALUES
(9001, 501, '2023-10-01 10:30:00', '2023-10-02 14:00:00', 5899.98, 0.08, 'Shipped'),
(9002, 502, '2023-10-03 11:15:00', NULL, 1249.94, 0.08, 'Processing'),
(9003, 501, '2023-10-05 09:00:00', NULL, 0.00, 0.08, 'Pending');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, discount) VALUES
(8001, 9001, 1001, 2, 2499.99, 0.05),
(8002, 9001, 1002, 1, 899.00, 0.00),
(8003, 9002, 1003, 3, 349.99, 0.10),
(8004, 9002, 1004, 2, 89.95, 0.00);

CREATE VIEW warehouse_stock_valuation AS
SELECT 
    w.warehouse_id,
    w.location_name,
    w.capacity_sqft,
    COUNT(DISTINCT i.product_id) AS total_unique_products,
    SUM(i.stock_level) AS total_physical_items,
    SUM(i.stock_level * p.unit_price) AS total_valuation_at_retail,
    SUM(i.stock_level * p.cost) AS total_valuation_at_cost,
    SUM(i.stock_level * (p.unit_price - p.cost)) AS potential_profit,
    ROUND((SUM(i.stock_level * (p.unit_price - p.cost)) / NULLIF(SUM(i.stock_level * p.unit_price), 0)) * 100, 2) AS gross_margin_percentage,
    CASE 
        WHEN SUM(i.stock_level) = 0 THEN 'Empty'
        WHEN SUM(i.stock_level) < 100 THEN 'Critical Low Stock'
        WHEN SUM(i.stock_level) >= 100 AND SUM(i.stock_level) < 500 THEN 'Optimal Stock'
        ELSE 'Overstocked'
    END AS stocking_status,
    (w.capacity_sqft / NULLIF(SUM(i.stock_level * COALESCE(p.weight, 1.0)), 0)) AS space_efficiency_ratio
FROM warehouses w
LEFT JOIN inventory i ON w.warehouse_id = i.warehouse_id
LEFT JOIN products p ON i.product_id = p.product_id
GROUP BY w.warehouse_id, w.location_name, w.capacity_sqft;

CREATE VIEW analytics_sales_summary AS
SELECT 
    c.customer_id,
    UPPER(c.company_name) AS formatted_company_name,
    c.status AS customer_status,
    COUNT(DISTINCT o.order_id) AS total_orders_placed,
    COALESCE(SUM(oi.quantity), 0) AS total_units_ordered,
    COALESCE(SUM((oi.quantity * oi.unit_price) * (1.00 - oi.discount)), 0) AS gross_revenue,
    COALESCE(SUM((oi.quantity * oi.unit_price) * (1.00 - oi.discount)), 0) * (1.00 + COALESCE(AVG(o.tax_rate), 0.08)) AS total_revenue_including_tax,
    COALESCE(SUM(oi.quantity * p.cost), 0) AS cost_of_goods_sold,
    COALESCE(SUM((oi.quantity * oi.unit_price) * (1.00 - oi.discount)), 0) - COALESCE(SUM(oi.quantity * p.cost), 0) AS net_profit,
    CASE 
        WHEN COALESCE(SUM((oi.quantity * oi.unit_price) * (1.00 - oi.discount)), 0) > 10000 THEN 'Platinum Tier'
        WHEN COALESCE(SUM((oi.quantity * oi.unit_price) * (1.00 - oi.discount)), 0) BETWEEN 5000 AND 10000 THEN 'Gold Tier'
        WHEN COALESCE(SUM((oi.quantity * oi.unit_price) * (1.00 - oi.discount)), 0) BETWEEN 1 AND 4999 THEN 'Silver Tier'
        ELSE 'No Orders / Inactive'
    END AS customer_value_segment,
    STRING_AGG(DISTINCT p.category, ', ') AS purchased_categories,
    AVG(oi.discount) * 100 AS average_applied_discount_percentage
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.company_name, c.status;

GRANT SELECT ON departments TO erp_read_user;
GRANT SELECT ON employees TO erp_read_user;
GRANT SELECT ON customers TO erp_read_user;
GRANT SELECT ON warehouses TO erp_read_user;
GRANT SELECT ON products TO erp_read_user;
GRANT SELECT ON inventory TO erp_read_user;
GRANT SELECT ON orders TO erp_read_user;
GRANT SELECT ON order_items TO erp_read_user;
GRANT SELECT ON warehouse_stock_valuation TO erp_read_user;
GRANT SELECT ON analytics_sales_summary TO erp_read_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO erp_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO erp_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO erp_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouses TO erp_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO erp_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory TO erp_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO erp_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO erp_write_user;
GRANT SELECT ON warehouse_stock_valuation TO erp_write_user;
GRANT SELECT ON analytics_sales_summary TO erp_write_user;

GRANT ALL PRIVILEGES ON departments TO erp_admin_user;
GRANT ALL PRIVILEGES ON employees TO erp_admin_user;
GRANT ALL PRIVILEGES ON customers TO erp_admin_user;
GRANT ALL PRIVILEGES ON warehouses TO erp_admin_user;
GRANT ALL PRIVILEGES ON products TO erp_admin_user;
GRANT ALL PRIVILEGES ON inventory TO erp_admin_user;
GRANT ALL PRIVILEGES ON orders TO erp_admin_user;
GRANT ALL PRIVILEGES ON order_items TO erp_admin_user;
GRANT ALL PRIVILEGES ON warehouse_stock_valuation TO erp_admin_user;
GRANT ALL PRIVILEGES ON analytics_sales_summary TO erp_admin_user;