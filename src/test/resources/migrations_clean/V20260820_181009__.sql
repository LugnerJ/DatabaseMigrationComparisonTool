DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS data_analyst;
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) CHECK (salary > 0),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100),
    contact_name VARCHAR(100) NOT NULL,
    contact_title VARCHAR(50),
    address VARCHAR(200),
    city VARCHAR(50),
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50) NOT NULL,
    phone VARCHAR(30),
    fax VARCHAR(30),
    credit_limit NUMERIC(12, 2) DEFAULT 0.00,
    registration_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    picture BYTEA
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    supplier_id INTEGER,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE RESTRICT,
    quantity_per_unit VARCHAR(50),
    unit_price NUMERIC(10, 2) DEFAULT 0.00,
    units_in_stock INTEGER DEFAULT 0,
    units_on_order INTEGER DEFAULT 0,
    reorder_level INTEGER DEFAULT 0,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT chk_unit_price CHECK (unit_price >= 0),
    CONSTRAINT chk_stock CHECK (units_in_stock >= 0)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE RESTRICT,
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    ship_via INTEGER,
    freight NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(100),
    ship_address VARCHAR(200),
    ship_city VARCHAR(50),
    ship_region VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50)
);

CREATE TABLE order_items (
    order_id INTEGER REFERENCES orders(order_id) ON DELETE RESTRICT,
    product_id INTEGER REFERENCES products(product_id) ON DELETE RESTRICT,
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INTEGER NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    PRIMARY KEY (order_id, product_id),
    CONSTRAINT chk_quantity CHECK (quantity > 0),
    CONSTRAINT chk_discount CHECK (discount >= 0.00 AND discount <= 1.00)
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) ON DELETE RESTRICT,
    warehouse_code VARCHAR(20) NOT NULL,
    stock_count INTEGER NOT NULL,
    last_audited TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(50) DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload JSON DEFAULT '{}'::json
);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_admin, data_analyst, app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO employees (first_name, last_name, email, salary, metadata) VALUES
('John', 'Doe', 'john.doe@example.com', 75000.00, '{"department": "Engineering", "level": 3}'::json),
('Jane', 'Smith', 'jane.smith@example.com', 82000.00, '{"department": "Management", "level": 4}'::json),
('Alice', 'Johnson', 'alice.johnson@example.com', 64000.00, '{"department": "Sales", "level": 2}'::json),
('Bob', 'Brown', 'bob.brown@example.com', 95000.00, '{"department": "Executive", "level": 5}'::json);

INSERT INTO customers (contact_name, country, city, credit_limit) VALUES
('Acme Corp', 'USA', 'New York', 50000.00),
('Globex Corporation', 'USA', 'Chicago', 75000.00),
('Soylent Green', 'Canada', 'Toronto', 30000.00),
('Initech', 'UK', 'London', 45000.00);

INSERT INTO categories (category_name, description) VALUES
('Beverages', 'Soft drinks, coffees, teas, beers, and ales'),
('Condiments', 'Sweet and savory sauces, relishes, spreads, and seasonings'),
('Confections', 'Desserts, candies, and sweet breads'),
('Dairy Products', 'Cheeses, butter, and milk-based products');

INSERT INTO products (product_name, category_id, unit_price, units_in_stock, reorder_level) VALUES
('Chai', 1, 18.00, 39, 10),
('Chang', 1, 19.00, 17, 25),
('Aniseed Syrup', 2, 10.00, 13, 25),
('Chef Anton Seasoning', 2, 22.00, 53, 10),
('Uncle Bob Organic Dried Pears', 3, 30.00, 15, 10),
('Queso Cabrales', 4, 21.00, 22, 30);

INSERT INTO orders (customer_id, employee_id, freight, ship_name, ship_country) VALUES
(1, 1, 32.50, 'Acme Corp Shipping', 'USA'),
(2, 2, 12.00, 'Globex Logistics', 'USA'),
(3, 3, 45.00, 'Soylent Warehouse', 'Canada'),
(4, 1, 8.50, 'Initech Depot', 'UK');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES
(1, 1, 18.00, 10, 0.00),
(1, 2, 19.00, 5, 0.05),
(2, 3, 10.00, 20, 0.10),
(3, 4, 22.00, 2, 0.00),
(4, 5, 30.00, 7, 0.15);

INSERT INTO inventory (product_id, warehouse_code, stock_count) VALUES
(1, 'WH-NORTH', 39),
(2, 'WH-NORTH', 17),
(3, 'WH-SOUTH', 13),
(4, 'WH-EAST', 53),
(5, 'WH-WEST', 15),
(6, 'WH-SOUTH', 22);

INSERT INTO audit_logs (table_name, action_type, record_id, payload) VALUES
('employees', 'INSERT', 1, '{"status": "created"}'::json),
('employees', 'INSERT', 2, '{"status": "created"}'::json),
('products', 'INSERT', 1, '{"status": "initial_stock"}'::json),
('orders', 'INSERT', 1, '{"status": "placed"}'::json);

SELECT 
    e.employee_id,
    e.first_name || ' ' || e.last_name AS full_name,
    COUNT(o.order_id) AS total_orders_handled,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS total_revenue_generated
FROM employees e
LEFT JOIN orders o ON e.employee_id = o.employee_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY e.employee_id, e.first_name, e.last_name
ORDER BY total_revenue_generated DESC;

SELECT 
    c.category_name,
    COUNT(p.product_id) AS product_count,
    AVG(p.unit_price) AS average_price,
    SUM(p.units_in_stock) AS total_stock
FROM categories c
JOIN products p ON c.category_id = p.category_id
WHERE p.discontinued = FALSE
GROUP BY c.category_name
HAVING COUNT(p.product_id) > 0
ORDER BY product_count DESC;

SELECT 
    cust.customer_id,
    cust.contact_name,
    cust.country,
    ord.order_id,
    ord.order_date,
    prod.product_name,
    item.quantity,
    item.unit_price,
    (item.quantity * item.unit_price * (1 - item.discount)) AS final_item_cost
FROM customers cust
INNER JOIN orders ord ON cust.customer_id = ord.customer_id
INNER JOIN order_items item ON ord.order_id = item.order_id
INNER JOIN products prod ON item.product_id = prod.product_id
WHERE cust.credit_limit > 10000.00
ORDER BY ord.order_date DESC;

SELECT 
    inv.warehouse_code,
    p.product_name,
    inv.stock_count,
    p.reorder_level,
    CASE 
        WHEN inv.stock_count <= p.reorder_level THEN 'CRITICAL - REORDER NEEDED'
        WHEN inv.stock_count <= (p.reorder_level * 1.5) THEN 'WARNING - LOW STOCK'
        ELSE 'SUFFICIENT'
    END AS stock_health_status
FROM inventory inv
JOIN products p ON inv.product_id = p.product_id
ORDER BY inv.stock_count ASC