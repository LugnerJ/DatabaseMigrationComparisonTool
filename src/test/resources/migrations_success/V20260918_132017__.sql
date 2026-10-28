DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;

DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS migration_read_user;

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    commission_pct NUMERIC(4, 2),
    department_name VARCHAR(50) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    contact_title VARCHAR(50),
    address VARCHAR(200) NOT NULL,
    city VARCHAR(50) NOT NULL,
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50) NOT NULL,
    phone VARCHAR(30) NOT NULL,
    fax VARCHAR(30),
    credit_limit NUMERIC(12, 2) NOT NULL DEFAULT 1000.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    picture_url VARCHAR(255),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    supplier_id INT,
    category_id INT NOT NULL,
    quantity_per_unit VARCHAR(50),
    unit_price NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    units_in_stock INT NOT NULL DEFAULT 0,
    units_on_order INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 0,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INT NOT NULL,
    employee_id INT NOT NULL,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    ship_via INT,
    freight NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    ship_name VARCHAR(100) NOT NULL,
    ship_address VARCHAR(200) NOT NULL,
    ship_city VARCHAR(50) NOT NULL,
    ship_region VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50) NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE order_items (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    discount NUMERIC(4, 2) NOT NULL DEFAULT 0.00,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE audit_logs (
    log_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation VARCHAR(10) NOT NULL,
    recorded_by VARCHAR(50) NOT NULL DEFAULT CURRENT_USER,
    recorded_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    payload TEXT
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT CONNECT ON DATABASE postgres TO migration_read_user;

GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_read_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_read_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_read_user;

ALTER TABLE employees OWNER TO migration_app_user;
ALTER TABLE customers OWNER TO migration_app_user;
ALTER TABLE categories OWNER TO migration_app_user;
ALTER TABLE products OWNER TO migration_app_user;
ALTER TABLE orders OWNER TO migration_app_user;
ALTER TABLE order_items OWNER TO migration_app_user;
ALTER TABLE audit_logs OWNER TO migration_app_user;

INSERT INTO employees (first_name, last_name, email, salary, department_name) 
VALUES ('John', 'Doe', 'john.doe@example.com', 75000.00, 'Sales');

INSERT INTO customers (company_name, contact_name, address, city, country, phone) 
VALUES ('Acme Corp', 'Jane Smith', '123 Main St', 'Metropolis', 'USA', '555-0100');

INSERT INTO categories (category_name, description) 
VALUES ('Electronics', 'Devices and gadgets');

INSERT INTO products (product_name, category_id, unit_price, units_in_stock) 
VALUES ('Smartphone', 1, 699.99, 50);

INSERT INTO orders (customer_id, employee_id, ship_name, ship_address, ship_city, ship_country) 
VALUES (1, 1, 'Acme Corp', '123 Main St', 'Metropolis', 'USA');

INSERT INTO order_items (order_id, product_id, unit_price, quantity) 
VALUES (1, 1, 699.99, 2);

INSERT INTO audit_logs (table_name, operation, payload) 
VALUES ('orders', 'INSERT', 'Initial data seed executed successfully');