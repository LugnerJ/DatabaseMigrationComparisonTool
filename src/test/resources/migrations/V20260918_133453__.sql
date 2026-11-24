DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS store_manager;
DROP USER IF EXISTS inventory_clerk;
DROP USER IF EXISTS auditor;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER store_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_clerk WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSON,
    PRIMARY KEY (category_id)
);

CREATE TABLE products (
    product_id INT GENERATED ALWAYS AS IDENTITY,
    category_id INT NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    weight_grams NUMERIC(10, 2),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    specs JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE inventory (
    inventory_id INT GENERATED ALWAYS AS IDENTITY,
    product_id INT UNIQUE NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    reorder_threshold INT NOT NULL DEFAULT 10,
    warehouse_location VARCHAR(100),
    last_restocked_at TIMESTAMP WITH TIME ZONE,
    PRIMARY KEY (inventory_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone_number VARCHAR(30),
    loyalty_points INT DEFAULT 0,
    preferences JSON,
    registered_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (customer_id)
);

CREATE TABLE employees (
    employee_id INT GENERATED ALWAYS AS IDENTITY,
    manager_id INT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    department VARCHAR(50) NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    PRIMARY KEY (employee_id),
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY,
    customer_id INT NOT NULL,
    employee_id INT,
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    PRIMARY KEY (order_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE order_items (
    order_item_id INT GENERATED ALWAYS AS IDENTITY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    subtotal NUMERIC(14, 2) NOT NULL,
    PRIMARY KEY (order_item_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE audit_logs (
    log_id INT GENERATED ALWAYS AS IDENTITY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    record_id INT NOT NULL,
    old_data JSON,
    new_data JSON,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (log_id)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON categories, products, customers, orders, order_items TO store_manager;
GRANT SELECT, UPDATE ON inventory, products TO inventory_clerk;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor;

ALTER TABLE categories OWNER TO migration_admin;
ALTER TABLE products OWNER TO migration_admin;
ALTER TABLE inventory OWNER TO migration_admin;
ALTER TABLE customers OWNER TO migration_admin;
ALTER TABLE employees OWNER TO migration_admin;
ALTER TABLE orders OWNER TO migration_admin;
ALTER TABLE order_items OWNER TO migration_admin;
ALTER TABLE audit_logs OWNER TO migration_admin;

INSERT INTO categories (category_name, description, metadata) 
VALUES ('Electronics', 'Devices, gadgets and electronic supplies', '{"department": "Tech", "floor": 2}');

INSERT INTO categories (category_name, description, metadata) 
VALUES ('Books', 'Paperbacks, hardcovers, and educational literature', '{"department": "Media", "floor": 1}');

INSERT INTO products (category_id, sku, product_name, unit_price, weight_grams, dimensions, specs) 
VALUES (1, 'ELEC-LAP-001', 'High Performance Laptop 15 inch', 1299.99, 1850.00, '35x24x2 cm', '{"ram": "16GB", "cpu": "Octa-Core", "storage": "512GB SSD"}');

INSERT INTO products (category_id, sku, product_name, unit_price, weight_grams, dimensions, specs) 
VALUES (1, 'ELEC-MOU-002', 'Wireless Ergonomic Mouse', 49.99, 120.00, '12x7x4 cm', '{"dpi": 4000, "battery": "AA"}');

INSERT INTO products (category_id, sku, product_name, unit_price, weight_grams, dimensions, specs) 
VALUES (2, 'BOOK-SQL-101', 'Mastering PostgreSQL 16', 59.99, 750.00, '24x18x4 cm', '{"pages": 650, "publisher": "TechPress"}');

INSERT INTO inventory (product_id, stock_quantity, reorder_threshold, warehouse_location, last_restocked_at) 
VALUES (1, 45, 5, 'WH-A-ZONE-1', CURRENT_TIMESTAMP);

INSERT INTO inventory (product_id, stock_quantity, reorder_threshold, warehouse_location, last_restocked_at) 
VALUES (2, 150, 20, 'WH-A-ZONE-2', CURRENT_TIMESTAMP);

INSERT INTO inventory (product_id, stock_quantity, reorder_threshold, warehouse_location, last_restocked_at) 
VALUES (3, 80, 10, 'WH-B-ZONE-1', CURRENT_TIMESTAMP);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, preferences) 
VALUES ('Alice', 'Smith', 'alice.smith@example.com', '555-0101', 120, '{"newsletter": true, "theme": "dark"}');

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, preferences) 
VALUES ('Bob', 'Jones', 'bob.jones@example.com', '555-0202', 45, '{"newsletter": false, "theme": "light"}');

INSERT INTO employees (manager_id, first_name, last_name, department, hire_date, salary) 
VALUES (NULL, 'Sarah', 'Connor', 'Management', '2020-01-15', 85000.00);

INSERT INTO employees (manager_id, first_name, last_name, department, hire_date, salary) 
VALUES (1, 'John', 'Doe', 'Sales', '2022-05-10', 55000.00);

INSERT INTO orders (customer_id, employee_id, order_status, shipping_address, billing_address, total_amount, discount_applied) 
VALUES (1, 2, 'COMPLETED', '123 Main St, Cityville', '123 Main St, Cityville', 1349.98, 0.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) 
VALUES (1, 1, 1, 1299.99, 1299.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) 
VALUES (1, 2, 1, 49.99, 49.99);

INSERT INTO audit_logs (table_name, operation, record_id, old_data, new_data) 
VALUES ('orders', 'INSERT', 1, NULL, '{"order_id": 1, "status": "COMPLETED", "total": 1349.98}');

SELECT c.category_name, p.product_name, p.unit_price, i.stock_quantity 
FROM categories c 
JOIN products p ON c.category_id = p.category_id 
JOIN inventory i ON p.product_id = i.product_id;

SELECT cu.first_name, cu.last_name, SUM(o.total_amount) AS total_spent 
FROM customers cu 
JOIN orders o ON cu.customer_id = o.customer_id 
GROUP BY cu.customer_id, cu.first_name, cu.last_name;