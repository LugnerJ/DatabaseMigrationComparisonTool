DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP VIEW IF EXISTS inventory_valuation_report;
DROP VIEW IF EXISTS monthly_sales_performance;

DROP ROLE IF EXISTS logistics_admin;
DROP ROLE IF EXISTS logistics_analyst;
DROP ROLE IF EXISTS logistics_read_only;

CREATE ROLE logistics_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE logistics_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE logistics_read_only WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    code VARCHAR(10) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    description TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_budget_positive CHECK (budget >= 0.00),
    CONSTRAINT check_dept_code_length CHECK (LENGTH(code) >= 2)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    custom_notes TEXT,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    performance_score INTEGER DEFAULT 3,
    CONSTRAINT fk_employee_department FOREIGN KEY (dept_id) REFERENCES departments(dept_id) ON DELETE CASCADE,
    CONSTRAINT check_salary_min CHECK (salary >= 20000.00),
    CONSTRAINT check_email_format CHECK (email LIKE '%@%.%'),
    CONSTRAINT check_performance_range CHECK (performance_score BETWEEN 1 AND 5)
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    location_address VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    capacity_cubic_meters NUMERIC(10, 2) NOT NULL,
    manager_id INTEGER,
    is_refrigerated BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_warehouse_manager FOREIGN KEY (manager_id) REFERENCES employees(emp_id) ON DELETE CASCADE,
    CONSTRAINT check_capacity_positive CHECK (capacity_cubic_meters > 0)
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL UNIQUE,
    contact_name VARCHAR(150),
    contact_email VARCHAR(255) NOT NULL,
    phone VARCHAR(50) NOT NULL,
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    address_country VARCHAR(100) NOT NULL,
    reliability_index NUMERIC(3, 2) DEFAULT 1.00,
    is_preferred BOOLEAN DEFAULT FALSE,
    CONSTRAINT check_reliability_range CHECK (reliability_index BETWEEN 0.00 AND 1.00)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    category VARCHAR(100) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    weight_kg NUMERIC(8, 3) DEFAULT 0.100,
    supplier_id INTEGER NOT NULL,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_product_supplier FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    CONSTRAINT check_prices CHECK (unit_price >= cost_price),
    CONSTRAINT check_cost_positive CHECK (cost_price > 0.00),
    CONSTRAINT check_weight_positive CHECK (weight_kg > 0.000)
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    warehouse_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    safety_stock INTEGER NOT NULL DEFAULT 5,
    last_stock_take TIMESTAMP,
    CONSTRAINT fk_inventory_warehouse FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE,
    CONSTRAINT check_quantity_non_negative CHECK (quantity_on_hand >= 0),
    CONSTRAINT check_reorder_level_non_negative CHECK (reorder_level >= 0),
    CONSTRAINT check_safety_stock_non_negative CHECK (safety_stock >= 0),
    CONSTRAINT unique_warehouse_product UNIQUE (warehouse_id, product_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'Draft',
    total_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    shipping_cost NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    notes TEXT,
    CONSTRAINT fk_order_employee FOREIGN KEY (employee_id) REFERENCES employees(emp_id) ON DELETE CASCADE,
    CONSTRAINT check_total_amount_non_negative CHECK (total_amount >= 0.00),
    CONSTRAINT check_order_status CHECK (status IN ('Draft', 'Pending', 'Approved', 'Processing', 'Shipped', 'Delivered', 'Cancelled'))
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity_ordered INTEGER NOT NULL,
    unit_price_at_sale NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(5, 2) DEFAULT 0.00,
    CONSTRAINT fk_item_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT fk_item_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE,
    CONSTRAINT check_quantity_ordered_positive CHECK (quantity_ordered > 0),
    CONSTRAINT check_unit_price_positive CHECK (unit_price_at_sale >= 0.00),
    CONSTRAINT check_discount_range CHECK (discount_applied BETWEEN 0.00 AND 100.00)
);

CREATE TABLE shipping_details (
    shipping_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL UNIQUE,
    carrier_name VARCHAR(150) NOT NULL,
    tracking_number VARCHAR(100) NOT NULL UNIQUE,
    shipment_status VARCHAR(50) NOT NULL DEFAULT 'In Transit',
    estimated_delivery_date DATE,
    actual_delivery_date DATE,
    shipping_weight_kg NUMERIC(10, 3),
    CONSTRAINT fk_shipping_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT check_shipment_dates CHECK (actual_delivery_date IS NULL OR actual_delivery_date >= estimated_delivery_date)
);

CREATE VIEW inventory_valuation_report AS
SELECT
    w.warehouse_id,
    w.name AS warehouse_name,
    w.city AS warehouse_city,
    p.product_id,
    p.sku AS product_sku,
    p.name AS product_name,
    p.category AS product_category,
    i.quantity_on_hand,
    p.cost_price,
    p.unit_price,
    (i.quantity_on_hand * p.cost_price) AS total_cost_value,
    (i.quantity_on_hand * p.unit_price) AS total_retail_value,
    ((i.quantity_on_hand * p.unit_price) - (i.quantity_on_hand * p.cost_price)) AS potential_profit,
    CASE
        WHEN i.quantity_on_hand = 0 THEN 'OUT OF STOCK'
        WHEN i.quantity_on_hand <= i.safety_stock THEN 'CRITICAL STOCK'
        WHEN i.quantity_on_hand <= i.reorder_level THEN 'REORDER REQUIRED'
        ELSE 'HEALTHY'
    END AS stock_status,
    s.company_name AS supplier_name,
    s.reliability_index AS supplier_reliability
FROM inventory i
JOIN warehouses w ON i.warehouse_id = w.warehouse_id
JOIN products p ON i.product_id = p.product_id
JOIN suppliers s ON p.supplier_id = s.supplier_id;

CREATE VIEW monthly_sales_performance AS
SELECT
    EXTRACT(YEAR FROM o.order_date) AS sales_year,
    EXTRACT(MONTH FROM o.order_date) AS sales_month,
    d.name AS department_name,
    e.first_name || ' ' || e.last_name AS salesperson_name,
    COUNT(DISTINCT o.order_id) AS total_orders_processed,
    SUM(oi.quantity_ordered) AS total_items_sold,
    SUM(oi.quantity_ordered * oi.unit_price_at_sale) AS gross_sales,
    SUM((oi.quantity_ordered * oi.unit_price_at_sale) * (oi.discount_applied / 100.00)) AS total_discounts_given,
    SUM((oi.quantity_ordered * oi.unit_price_at_sale) * (1.00 - (oi.discount_applied / 100.00))) AS net_sales,
    AVG(o.total_amount) AS average_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN employees e ON o.employee_id = e.emp_id
JOIN departments d ON e.dept_id = d.dept_id
WHERE o.status NOT IN ('Cancelled', 'Draft')
GROUP BY
    EXTRACT(YEAR FROM o.order_date),
    EXTRACT(MONTH FROM o.order_date),
    d.name,
    e.first_name,
    e.last_name;

INSERT INTO departments (name, code, budget, description) VALUES
('Logistics and Shipping', 'LOG-01', 750000.00, 'Responsible for warehouse management, tracking shipments, and handling order fulfillment pipelines.'),
('Procurement and Sourcing', 'PRO-02', 1200000.00, 'Handles supplier relationships, contract negotiation, and material/product acquisitions.'),
('Sales and Accounts', 'SAL-03', 500000.00, 'Drives revenue through client acquisition, order entry, and corporate account management.'),
('Quality Assurance', 'QAC-04', 250000.00, 'Ensures stock levels, product freshness, and warehouse conditions adhere to regulatory guidelines.');

INSERT INTO employees (dept_id, first_name, last_name, email, phone_number, hire_date, salary, job_title, is_active, performance_score) VALUES
(1, 'Alice', 'Smith', 'alice.smith@logistics.corp', '+1-555-0101', '2020-03-15', 85000.00, 'Logistics Director', TRUE, 5),
(1, 'Bob', 'Johnson', 'bob.johnson@logistics.corp', '+1-555-0102', '2021-06-20', 55000.00, 'Warehouse Manager', TRUE, 4),
(2, 'Charlie', 'Brown', 'charlie.brown@logistics.corp', '+1-555-0103', '2019-01-10', 95000.00, 'Procurement Chief', TRUE, 4),
(2, 'Diana', 'Prince', 'diana.prince@logistics.corp', '+1-555-0104', '2022-11-01', 62000.00, 'Sourcing Specialist', TRUE, 3),
(3, 'Evan', 'Wright', 'evan.wright@logistics.corp', '+1-555-0105', '2021-08-14', 70000.00, 'Senior Sales Associate', TRUE, 5),
(4, 'Fiona', 'Gallagher', 'fiona.gallagher@logistics.corp', '+1-555-0106', '2023-02-28', 48000.00, 'QA Inspector', TRUE, 3);

INSERT INTO warehouses (name, location_address, city, state, postal_code, capacity_cubic_meters, manager_id, is_refrigerated) VALUES
('Central Distribution Hub', '100 Industrial Pkwy', 'Chicago', 'IL', '60601', 250000.00, 2, FALSE),
('Cold Storage Facility A', '500 Icehouse Rd', 'St. Paul', 'MN', '55101', 75000.00, 2, TRUE),
('East Coast Logistics Center', '12 Warehousing Way', 'Newark', 'NJ', '07101', 180000.00, 2, FALSE);

INSERT INTO suppliers (company_name, contact_name, contact_email, phone, address_street, address_city, address_country, reliability_index, is_preferred) VALUES
('Global Tech Components', 'Sarah Jenkins', 'sjenkins@globaltech.com', '+1-800-555-0199', '123 Silicon Blvd', 'San Jose', 'USA', 0.98, TRUE),
('Apex Packaging Solutions', 'Michael Scott', 'mscott@apexpack.com', '+1-800-555-0123', '1725 Slough Ave', 'Scranton', 'USA', 0.85, FALSE),
('Nordic Cold Logistics', 'Freja Lind', 'freja@nordiccold.se', '+46-8-123-4567', '45 Fjord Way', 'Stockholm', 'Sweden', 0.95, TRUE);

INSERT INTO products (sku, name, description, category, unit_price, cost_price, weight_kg, supplier_id, is_discontinued) VALUES
('TECH-001', 'Microcontroller Unit V1', 'High-performance processing unit for IoT systems', 'Electronics', 45.00, 15.50, 0.050, 1, FALSE),
('TECH-002', 'Sensor Array Module', 'Multi-channel temperature and humidity sensor array', 'Electronics', 25.00, 8.00, 0.020, 1, FALSE),
('PACK-101', 'Heavy Duty Shipping Box', 'Double-walled corrugated cardboard box, pack of 50', 'Packaging', 35.00, 12.00, 12.500, 2, FALSE),
('COLD-201', 'Cryo-Preservation Gel Pack', 'Reusable sub-zero temperature maintenance gel pack', 'Cold Chain', 15.00, 4.50, 1.200, 3, FALSE),
('COLD-202', 'Insulated Shipping Container', 'EPS insulated thermal shipper box, medium', 'Cold Chain', 85.00, 30.00, 3.400, 3, FALSE);

INSERT INTO inventory (warehouse_id, product_id, quantity_on_hand, reorder_level, safety_stock) VALUES
(1, 1, 1500, 300, 100),
(1, 2, 2200, 400, 150),
(1, 3, 500, 100, 30),
(2, 4, 1200, 200, 80),
(2, 5, 450, 100, 40),
(3, 1, 800, 200, 50),
(3, 3, 350, 80, 25);

INSERT INTO orders (employee_id, order_date, status, total_amount, tax_amount, shipping_cost, notes) VALUES
(5, '2023-10-01 10:30:00', 'Delivered', 5450.00, 450.00, 150.00, 'Standard commercial order for electronic parts'),
(5, '2023-10-05 14:15:00', 'Shipped', 1350.00, 100.00, 50.00, 'Rush delivery for cold chain packaging supplies'),
(5, '2023-10-10 09:00:00', 'Processing', 315.00, 25.00, 15.00, 'Routine office restocking order');

INSERT INTO order_items (order_id, product_id, quantity_ordered, unit_price_at_sale, discount_applied) VALUES
(1, 1, 100, 45.00, 10.00),
(1, 2, 50, 25.00, 5.00),
(2, 4, 50, 15.00, 0.00),
(2, 5, 10, 85.00, 12.00),
(3, 3, 10, 35.00, 0.00);

INSERT INTO shipping_details (order_id, carrier_name, tracking_number, shipment_status, estimated_delivery_date, actual_delivery_date, shipping_weight_kg) VALUES
(1, 'FedEx Logistics', 'FTX-99882211-US', 'Delivered', '2023-10-05', '2023-10-05', 6.000),
(2, 'DHL Express', 'DHL-33445566-GBL', 'In Transit', '2023-10-08', NULL, 94.000);

GRANT USAGE ON SCHEMA public TO logistics_read_only;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO logistics_read_only;

GRANT USAGE ON SCHEMA public TO logistics_analyst;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO logistics_analyst;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO logistics_analyst;

GRANT ALL PRIVILEGES ON SCHEMA public TO logistics_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO logistics_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO logistics_admin;