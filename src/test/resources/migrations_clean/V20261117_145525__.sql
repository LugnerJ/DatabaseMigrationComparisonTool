DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) NOT NULL,
    status VARCHAR(50),
    payment_method VARCHAR(50),
    shipping_address TEXT,
    tracking_number VARCHAR(100)
);

CREATE TABLE product_inventory (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL,
    reorder_level INTEGER,
    supplier_name VARCHAR(255),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(10),
    record_id INTEGER,
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON categories TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE ON product_inventory TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;

GRANT SELECT ON categories TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON product_inventory TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(255);
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE customers ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE customers ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN tax_amount NUMERIC(12, 2);
ALTER TABLE orders ADD COLUMN shipping_cost NUMERIC(12, 2);
ALTER TABLE orders ADD COLUMN estimated_delivery_date DATE;
ALTER TABLE orders ADD COLUMN gift_message TEXT;
ALTER TABLE orders ADD COLUMN is_priority BOOLEAN DEFAULT FALSE;
ALTER TABLE product_inventory ADD COLUMN weight NUMERIC(8, 2);
ALTER TABLE product_inventory ADD COLUMN dimensions VARCHAR(100);
ALTER TABLE product_inventory ADD COLUMN manufacturer VARCHAR(255);
ALTER TABLE product_inventory ADD COLUMN warranty_period_months INTEGER;
ALTER TABLE product_inventory ADD COLUMN country_of_origin VARCHAR(100);
ALTER TABLE product_inventory ADD COLUMN storage_temperature NUMERIC(5, 2);

INSERT INTO categories (name, description) VALUES ('Electronics', 'Devices and gadgets'), ('Furniture', 'Office and home furniture'), ('Stationery', 'Writing and office supplies'), ('Software', 'Applications and licenses'), ('Hardware', 'Computer components');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department) VALUES ('John', 'Doe', 'jdoe@company.com', '2020-01-15', 75000.00, 'IT'), ('Jane', 'Smith', 'jsmith@company.com', '2019-03-22', 85000.00, 'Finance');