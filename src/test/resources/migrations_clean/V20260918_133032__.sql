DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department VARCHAR(50) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100),
    contact_name VARCHAR(100) NOT NULL,
    contact_title VARCHAR(50),
    address VARCHAR(200) NOT NULL,
    city VARCHAR(50) NOT NULL,
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50) NOT NULL,
    phone VARCHAR(30) NOT NULL,
    fax VARCHAR(30),
    credit_limit NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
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
    supplier_id INT,
    category_id INT REFERENCES categories(category_id),
    quantity_per_unit VARCHAR(50),
    unit_price NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    units_in_stock INT DEFAULT 0 NOT NULL,
    units_on_order INT DEFAULT 0 NOT NULL,
    reorder_level INT DEFAULT 0 NOT NULL,
    discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    ship_via INT,
    freight NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    ship_name VARCHAR(100),
    ship_address VARCHAR(200),
    ship_city VARCHAR(50),
    ship_region VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50) NOT NULL,
    status VARCHAR(20) DEFAULT 'Pending' NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT DEFAULT 1 NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00 NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation VARCHAR(10) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(50) DEFAULT CURRENT_USER NOT NULL,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    old_values TEXT,
    new_values TEXT
);

GRANT CONNECT ON DATABASE postgres TO migration_admin;
GRANT CONNECT ON DATABASE postgres TO data_analyst;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEges ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON customers TO data_analyst;
GRANT SELECT ON products TO data_analyst;
GRANT SELECT ON categories TO data_analyst;
GRANT SELECT ON orders TO data_analyst;
GRANT SELECT ON order_items TO data_analyst;

REVOKE INSERT, UPDATE, DELETE ON employees FROM data_analyst;
REVOKE ALL PRIVILEGES ON audit_logs FROM data_analyst;

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department) 
VALUES ('John', 'Doe', 'john.doe@example.com', '2021-01-15', 75000.00, 'Engineering');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2022-05-20', 82000.00, 'Management');

INSERT INTO categories (category_name, description) 
VALUES ('Beverages', 'Soft drinks, coffees, teas, beers, and ales');

INSERT INTO categories (category_name, description) 
VALUES ('Condiments', 'Sweet and savory sauces, relishes, spreads, and seasonings');

INSERT INTO products (product_name, supplier_id, category_id, quantity_per_unit, unit_price, units_in_stock, units_on_order, reorder_level, discontinued) 
VALUES ('Chai', 1, 1, '10 boxes x 20 bags', 18.00, 39, 0, 10, FALSE);

INSERT INTO products (product_name, supplier_id, category_id, quantity_per_unit, unit_price, units_in_stock, units_on_order, reorder_level, discontinued) 
VALUES ('Aniseed Syrup', 1, 2, '12 - 550 ml bottles', 10.00, 13, 70, 25, FALSE);

INSERT INTO customers (company_name, contact_name, contact_title, address, city, region, postal_code, country, phone, credit_limit) 
VALUES ('Alfreds Futterkiste', 'Maria Anders', 'Sales Representative', 'Obere Str. 57', 'Berlin', NULL, '12209', 'Germany', '030-0074321', 50000.00);

INSERT INTO customers (company_name, contact_name, contact_title, address, city, region, postal_code, country, phone, credit_limit) 
VALUES ('Ana Trujillo Emparedados y helados', 'Ana Trujillo', 'Owner', 'Avda. de la Constitución 2222', 'México D.F.', NULL, '05021', 'Mexico', '(5) 555-4729', 30000.00);

INSERT INTO orders (customer_id, employee_id, order_date, required_date, shipped_date, ship_via, freight, ship_name, ship_address, ship_city, ship_country, status) 
VALUES (1, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP + INTERVAL '7 days', CURRENT_TIMESTAMP + INTERVAL '2 days', 1, 32.38, 'Alfreds Futterkiste', 'Obere Str. 57', 'Berlin', 'Germany', 'Completed');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) 
VALUES (1, 1, 18.00, 10, 0.00);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) 
VALUES (1, 2, 10.00, 5, 0.05);

INSERT INTO audit_logs (table_name, operation, record_id, old_values, new_values) 
VALUES ('products', 'INSERT', 1, NULL, 'Product Chai added with price 18.00');

INSERT INTO audit_logs (table_name, operation, record_id, old_values, new_values) 
VALUES ('products', 'INSERT', 2, NULL, 'Product Aniseed Syrup added with price 10.00')