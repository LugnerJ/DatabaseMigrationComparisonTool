DROP TABLE IF EXISTS product_suppliers;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS app_reporter;

CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_budget CHECK (budget > 0.00)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) NOT NULL,
    dept_id INT REFERENCES departments(dept_id) ON DELETE CASCADE,
    CONSTRAINT chk_salary CHECK (salary > 0.00)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    status VARCHAR(20) DEFAULT 'active',
    CONSTRAINT chk_customer_status CHECK (status IN ('active', 'inactive', 'suspended'))
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    warehouse_location VARCHAR(100) NOT NULL,
    total_capacity INT NOT NULL,
    current_capacity INT NOT NULL,
    CONSTRAINT chk_capacity CHECK (current_capacity <= total_capacity AND current_capacity >= 0)
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(150) NOT NULL UNIQUE,
    contact_email VARCHAR(100) NOT NULL,
    country VARCHAR(100) DEFAULT 'United States',
    active_status BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    inventory_id INT REFERENCES inventory(inventory_id) ON DELETE CASCADE,
    CONSTRAINT chk_prices CHECK (unit_price >= cost_price AND cost_price > 0)
);

CREATE TABLE product_suppliers (
    product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
    supplier_id INT REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    lead_time_days INT NOT NULL,
    supply_cost NUMERIC(10, 2) NOT NULL,
    PRIMARY KEY (product_id, supplier_id),
    CONSTRAINT chk_lead_time CHECK (lead_time_days > 0)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    customer_id INT REFERENCES customers(customer_id) ON DELETE CASCADE,
    sales_rep_id INT REFERENCES employees(emp_id) ON DELETE CASCADE,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    order_status VARCHAR(50) DEFAULT 'Pending',
    CONSTRAINT chk_order_status CHECK (order_status IN ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled'))
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00,
    CONSTRAINT chk_quantity CHECK (quantity > 0),
    CONSTRAINT chk_discount CHECK (discount >= 0.00 AND discount <= 100.00)
);

ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE orders ADD COLUMN shipping_cost NUMERIC(10, 2) DEFAULT 0.00;

INSERT INTO departments (dept_name, budget) VALUES
('Executive Management', 1500000.00),
('Research and Development', 2500000.00 + (500000.00 * 0.15)),
('Global Sales and Marketing', 3000000.00 - (100000.00 / 2)),
('Customer Success and Support', 800000.00),
('Logistics and Supply Chain', 1200000.00 + 45000.50);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES
('Alexander', 'Hamilton', 'a.hamilton@enterprise.com', '2020-01-15', 120000.00 + (120000.00 * 0.08), 1),
('Elizabeth', 'Schuyler', 'e.schuyler@enterprise.com', '2020-02-10', 95000.00, 2),
('Thomas', 'Jefferson', 't.jefferson@enterprise.com', '2021-03-01', 110000.00 + 5000.00, 3),
('James', 'Madison', 'j.madison@enterprise.com', '2021-05-12', 85000.00, 4),
('Marquis', 'Lafayette', 'm.lafayette@enterprise.com', '2019-11-20', 105000.00 * 1.05, 5),
('Angelica', 'Church', 'a.church@enterprise.com', '2022-06-15', 90000.00, 3),
('Aaron', 'Burr', 'a.burr@enterprise.com', '2020-08-01', 115000.00, 1),
('George', 'Washington', 'g.washington@enterprise.com', '2018-01-01', 180000.00, 1);

INSERT INTO customers (company_name, contact_name, email, phone, status) VALUES
('Acme Corporation', 'John Wile', 'j.wile@acme.com', '+1-555-0199', 'active'),
('Globex Corporation', 'Hank Scorpio', 'h.scorpio@globex.com', '+1-555-0144', 'active'),
('Initech LLC', 'Peter Gibbons', 'p.gibbons@initech.com', '+1-555-0172', 'active'),
('Umbrella Corp', 'Albert Wesker', 'a.wesker@umbrella.com', '+1-555-0166', 'suspended'),
('Soylent Green Co', 'Robert Thorn', 'r.thorn@soylent.com', '+1-555-0123', 'active'),
('Hooli Inc', 'Gavin Belson', 'g.belson@hooli.com', '+1-555-0188', 'active');

INSERT INTO inventory (warehouse_location, total_capacity, current_capacity) VALUES
('North Warehouse - Row A', 5000, 1200),
('North Warehouse - Row B', 5000, 850),
('South Warehouse - Row C', 8000, 3200),
('East Logistics Hub', 10000, 4500),
('West Distribution Center', 6000, 1500);

INSERT INTO suppliers (supplier_name, contact_email, country, active_status) VALUES
('Global Tech Wholesalers', 'orders@globaltech.com', 'United States', TRUE),
('Shenzhen Electronics Partners', 'export@shenzhenep.cn', 'China', TRUE),
('EuroNetwork Components', 'sales@euronetwork.de', 'Germany', TRUE);

INSERT INTO products (sku, name, description, unit_price, cost_price, inventory_id) VALUES
('PROD-001', 'Enterprise Cloud Router X1', 'High-throughput enterprise-grade backbone router with advanced security capabilities', 1299.99, 1299.99 * 0.45, 1),
('PROD-002', 'Secure NAS Storage 10TB', 'Network attached storage with redundant power supply and dual hot-swappable drive bays', 899.50, 899.50 * 0.50, 2),
('PROD-003', 'Fiber Optic Cable 50m', 'High-speed multi-mode fiber optic cable patch lead LC to LC', 45.00, 45.00 * 0.30, 3),
('PROD-004', 'Managed PoE Switch 24-Port', 'Layer 2 managed switch with 24 Power-over-Ethernet gigabit ports and 4 SFP slots', 649.99, 649.99 * 0.40, 1),
('PROD-005', 'Uninterruptible Power Supply 1500VA', 'Line-interactive UPS with LCD interface and active PFC compatibility for server racks', 299.00, 299.00 * 0.55, 4),
('PROD-006', 'Cat6 Ethernet Cable 1000ft', 'Bulk spool of solid copper UTP Cat6 network cable rated for plenum installations', 189.99, 189.99 * 0.35, 5);

INSERT INTO product_suppliers (product_id, supplier_id, lead_time_days, supply_cost) VALUES
(1, 1, 5 + 2, 1299.99 * 0.35),
(1, 2, 10 - 2, 1299.99 * 0.38),
(2, 2, 14, 899.50 * 0.42),
(3, 3, 3, 45.00 * 0.22),
(4, 1, 7, 649.99 * 0.33),
(5, 3, 15, 299.00 * 0.48),
(6, 3, 5, 189.99 * 0.28);

INSERT INTO orders (customer_id, sales_rep_id, total_amount, order_status, shipping_cost) VALUES
(1, 3, (1299.99 * 2) + (45.00 * 10), 'Processing', 25.00),
(2, 3, (899.50 * 5) + (649.99 * 2), 'Shipped', 120.00),
(3, 6, (299.00 * 3) + (189.99 * 1), 'Delivered', 45.50),
(5, 6, (1299.99 * 1) + (649.99 * 1) + (299.00 * 1), 'Pending', 75.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 2, 1299.99, 5.00),
(1, 3, 10, 45.00, 0.00),
(2, 2, 5, 899.50, 10.00),
(2, 4, 2, 649.99, 7.50),
(3, 5, 3, 299.00, 0.00),
(3, 6, 1, 189.99, 0.00),
(4, 1, 1, 1299.99, 0.00),
(4, 4, 1, 649.99, 5.00),
(4, 5, 1, 299.00, 2.50);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_developer;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporter;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_developer;