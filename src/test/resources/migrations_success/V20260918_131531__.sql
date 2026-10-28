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
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) NOT NULL,
    commission_pct NUMERIC(3, 2),
    department VARCHAR(50) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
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
    credit_limit NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT REFERENCES categories(category_id),
    quantity_per_unit VARCHAR(50),
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT DEFAULT 0 NOT NULL,
    units_on_order INT DEFAULT 0 NOT NULL,
    reorder_level INT DEFAULT 0 NOT NULL,
    discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date DATE DEFAULT CURRENT_DATE NOT NULL,
    required_date DATE NOT NULL,
    shipped_date DATE,
    freight NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    ship_name VARCHAR(100) NOT NULL,
    ship_address VARCHAR(200) NOT NULL,
    ship_city VARCHAR(50) NOT NULL,
    ship_region VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50) NOT NULL,
    status VARCHAR(20) DEFAULT 'Pending' NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE order_items (
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT DEFAULT 1 NOT NULL,
    discount NUMERIC(3, 2) DEFAULT 0.00 NOT NULL,
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE audit_logs (
    log_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(50) DEFAULT CURRENT_USER NOT NULL,
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    details TEXT
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT CONNECT ON DATABASE postgres TO migration_read_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_read_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_read_user;

INSERT INTO employees (first_name, last_name, email, hire_date, salary, commission_pct, department) 
VALUES ('John', 'Doe', 'john.doe@example.com', '2021-01-15', 75000.00, 0.05, 'Sales');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, commission_pct, department) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-05-22', 92000.00, 0.10, 'Management');

INSERT INTO categories (category_name, description) 
VALUES ('Beverages', 'Soft drinks, coffees, teas, beers, and ales');

INSERT INTO categories (category_name, description) 
VALUES ('Condiments', 'Sweet and savory sauces, relishes, spreads, and seasonings');

INSERT INTO products (product_name, category_id, quantity_per_unit, unit_price, units_in_stock, reorder_level) 
VALUES ('Chai', 1, '10 boxes x 20 bags', 18.00, 39, 10);

INSERT INTO products (product_name, category_id, quantity_per_unit, unit_price, units_in_stock, reorder_level) 
VALUES ('Chang', 1, '24 - 12 oz bottles', 19.00, 17, 25);

INSERT INTO customers (company_name, contact_name, contact_title, address, city, country, phone, credit_limit) 
VALUES ('Acme Corporation', 'Alice Johnson', 'Procurement Manager', '123 Main St', 'Metropolis', 'USA', '555-0100', 50000.00);

INSERT INTO orders (customer_id, employee_id, order_date, required_date, ship_name, ship_address, ship_city, ship_country, status) 
VALUES (1, 1, CURRENT_DATE, CURRENT_DATE + INTERVAL '7 days', 'Acme Corporation', '123 Main St', 'Metropolis', 'USA', 'Processing');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) 
VALUES (1, 1, 18.00, 2, 0.00);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) 
VALUES (1, 2, 19.00, 1, 0.05);

INSERT INTO audit_logs (table_name, operation, record_id, details) 
VALUES ('orders', 'INSERT', 1, 'Initial order creation via migration script');