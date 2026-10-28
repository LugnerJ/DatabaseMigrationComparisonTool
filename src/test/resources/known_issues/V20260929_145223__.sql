CREATE OR REPLACE FUNCTION public.safe_drop_users() RETURNS void AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'app_admin') THEN
        REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_admin;
        REVOKE ALL PRIVILEGES ON SCHEMA public FROM app_admin;
    END IF;
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'app_developer') THEN
        REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_developer;
        REVOKE ALL PRIVILEGES ON SCHEMA public FROM app_developer;
    END IF;
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'app_reporter') THEN
        REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_reporter;
        REVOKE ALL PRIVILEGES ON SCHEMA public FROM app_reporter;
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT public.safe_drop_users();

DROP FUNCTION public.safe_drop_users();

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS app_reporter;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL DEFAULT (100000.00 * (1.0 + (RANDOM() * 0.5))),
    location_code VARCHAR(10) DEFAULT (SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 5)),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC'),
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC')
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(100) DEFAULT 'Junior Associate',
    salary NUMERIC(12, 2) NOT NULL CHECK (salary >= 30000.00 AND salary <= 500000.00),
    department_id INT REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INT CHECK (performance_score >= 1 AND performance_score <= 5),
    internal_code VARCHAR(50) DEFAULT ('EMP-' || TO_CHAR(CURRENT_DATE, 'YYYY') || '-' || SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 8)),
    notes TEXT DEFAULT ('Profile initialized on ' || CURRENT_DATE::TEXT),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC')
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(50),
    address VARCHAR(255),
    city VARCHAR(100),
    region VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) DEFAULT 'USA',
    phone VARCHAR(30),
    fax VARCHAR(30),
    loyalty_points INT DEFAULT (FLOOR(RANDOM() * 100)::INT),
    account_balance NUMERIC(12, 2) DEFAULT (0.00 + (RANDOM() * 1000.00)),
    is_preferred BOOLEAN DEFAULT FALSE,
    registration_date DATE DEFAULT (CURRENT_DATE - (RANDOM() * 365)::INT),
    last_activity TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(50),
    address VARCHAR(255),
    city VARCHAR(100),
    region VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) DEFAULT 'Germany',
    phone VARCHAR(30),
    homepage TEXT,
    payment_terms VARCHAR(100) DEFAULT 'Net 30',
    rating INT DEFAULT 3 CHECK (rating >= 1 AND rating <= 5),
    supplier_code VARCHAR(20) DEFAULT ('SUPP-' || SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 6))
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    supplier_id INT REFERENCES suppliers(supplier_id),
    category_id INT NOT NULL,
    quantity_per_unit VARCHAR(50),
    unit_price NUMERIC(10, 2) DEFAULT 0.00,
    units_in_stock INT DEFAULT 0,
    units_on_order INT DEFAULT 0,
    reorder_level INT DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    product_description TEXT,
    weight_kg NUMERIC(8, 3) CHECK (weight_kg > 0.000),
    dimensions VARCHAR(50),
    sku_code VARCHAR(50) DEFAULT ('SKU-' || SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 10)),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC')
);

CREATE TABLE inventory (
    inventory_id INT PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    warehouse_location VARCHAR(100) NOT NULL,
    aisle_number INT CHECK (aisle_number > 0 AND aisle_number < 100),
    shelf_number INT CHECK (shelf_number > 0 AND shelf_number < 20),
    bin_number INT CHECK (bin_number > 0 AND bin_number < 1000),
    last_count_date DATE DEFAULT (CURRENT_DATE - (RANDOM() * 30)::INT),
    quantity_counted INT DEFAULT 0 CHECK (quantity_counted >= 0),
    difference_reason TEXT,
    is_locked BOOLEAN DEFAULT FALSE
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP + INTERVAL '14 days'),
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    ship_via INT,
    freight NUMERIC(10, 2) DEFAULT (5.00 + (RANDOM() * 95.00)),
    ship_name VARCHAR(150),
    ship_address VARCHAR(255),
    ship_city VARCHAR(100),
    ship_region VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100) DEFAULT 'USA',
    order_status VARCHAR(50) DEFAULT 'Pending' CHECK (order_status IN ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled')),
    tax_rate NUMERIC(4, 2) DEFAULT 0.05,
    tracking_number VARCHAR(100) DEFAULT ('TRK-' || TO_CHAR(CURRENT_DATE, 'YYYYMMDD') || '-' || SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 8))
);

CREATE TABLE order_items (
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    discount NUMERIC(4, 2) DEFAULT 0.00 CHECK (discount >= 0.00 AND discount <= 1.00),
    notes VARCHAR(255) DEFAULT 'Standard Delivery',
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE audit_logs (
    log_id INT PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(10) NOT NULL,
    action_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    old_value TEXT,
    new_value TEXT,
    client_ip VARCHAR(45) DEFAULT '127.0.0.1',
    severity_level VARCHAR(20) DEFAULT 'INFO',
    log_hash VARCHAR(64) DEFAULT (MD5(CURRENT_TIMESTAMP::TEXT || RANDOM()::TEXT))
);

ALTER TABLE audit_logs ADD COLUMN transaction_signature VARCHAR(256) DEFAULT (MD5(RANDOM()::TEXT || NOW()::TEXT));

INSERT INTO departments (department_id, department_name, budget) VALUES
(1, 'Executive', 750000.00 * (1.0 + (RANDOM() * 0.25))),
(2, 'Human Resources', 150000.00 * (1.0 + (RANDOM() * 0.25))),
(3, 'Engineering', 1200000.00 * (1.0 + (RANDOM() * 0.25))),
(4, 'Sales & Marketing', 850000.00 * (1.0 + (RANDOM() * 0.25))),
(5, 'Customer Support', 300000.00 * (1.0 + (RANDOM() * 0.25)));

INSERT INTO employees (employee_id, first_name, last_name, email, phone_number, salary, department_id, performance_score) VALUES
(101, 'Alice', 'Smith', 'alice.smith@enterprise-corp.com', '+1-555-0101', 185000.00, 1, 5),
(102, 'Bob', 'Jones', 'bob.jones@enterprise-corp.com', '+1-555-0102', 95000.00, 2, 4),
(103, 'Charlie', 'Brown', 'charlie.brown@enterprise-corp.com', '+1-555-0103', 145000.00, 3, 5),
(104, 'Diana', 'Prince', 'diana.prince@enterprise-corp.com', '+1-555-0104', 110000.00, 4, 3),
(105, 'Evan', 'Wright', 'evan.wright@enterprise-corp.com', '+1-555-0105', 75000.00, 5, 4);

INSERT INTO customers (customer_id, company_name, contact_name, contact_title, address, city, country) VALUES
(201, 'Global Trade Inc.', 'John Doe', 'Purchasing Director', '100 Broadway', 'New York', 'USA'),
(202, 'EuroTech Ltd.', 'Marie Dupont', 'Operations Manager', '45 Rue de la Paix', 'Paris', 'France'),
(203, 'Asia Ventures', 'Kenji Tanaka', 'CEO', '1-2-3 Marunouchi', 'Tokyo', 'Japan'),
(204, 'Pacific Logistics', 'Sarah Connor', 'Supply Chain Manager', '88 Pitt St', 'Sydney', 'Australia'),
(205, 'Andean Coffee Corp.', 'Carlos Gomez', 'Logistics Lead', 'Av. Amazonas 500', 'Quito', 'Ecuador');

INSERT INTO suppliers (supplier_id, company_name, contact_name, address, city, country, rating) VALUES
(301, 'Acme Components', 'Wile E. Coyote', '1 Desert Road', 'Phoenix', 'USA', 4),
(302, 'Bayerische Werkzeuge', 'Hans Mueller', 'Kaiserstrasse 12', 'Munich', 'Germany', 5),
(303, 'Nippon Electronics', 'Yuki Sato', 'Chiyoda-ku 4', 'Tokyo', 'Japan', 5),
(304, 'Shenzhen Manufacturing', 'Li Wei', 'High-Tech Park 88', 'Shenzhen', 'China', 3),
(305, 'London Logistics Group', 'Arthur Dent', '42 Cottington Lane', 'London', 'UK', 4);

INSERT INTO products (product_id, product_name, supplier_id, category_id, unit_price, weight_kg) VALUES
(401, 'Titanium Micro Screw', 301, 10, 1.25, 0.005),
(402, 'Heavy Duty Drill Bit', 302, 12, 45.99, 1.250),
(403, 'Sensor Hub Module v4', 303, 15, 129.50, 0.150),
(404, 'Aluminium Alloy Panel', 304, 20, 89.00, 5.400),
(405, 'Precision Calibration Unit', 305, 15, 599.99, 12.800);

INSERT INTO inventory (inventory_id, product_id, warehouse_location, aisle_number, shelf_number, bin_number, quantity_counted) VALUES
(501, 401, 'North Wing Warehouse', 5, 2, 45, 12500),
(502, 402, 'North Wing Warehouse', 12, 4, 110, 450),
(503, 403, 'South Wing Warehouse', 3, 1, 9, 850),
(504, 404, 'East Wing Warehouse', 1, 15, 2, 120),
(505, 405, 'Specialized Instruments Depot', 8, 3, 1, 15);

INSERT INTO orders (order_id, customer_id, employee_id, ship_via, ship_name, ship_city, ship_country) VALUES
(601, 201, 104, 2, 'Global Trade Inc.', 'New York', 'USA'),
(602, 202, 104, 1, 'EuroTech Ltd.', 'Paris', 'France'),
(603, 203, 105, 3, 'Asia Ventures', 'Tokyo', 'Japan'),
(604, 204, 105, 2, 'Pacific Logistics', 'Sydney', 'Australia'),
(605, 205, 104, 3, 'Andean Coffee Corp.', 'Quito', 'Ecuador');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES
(601, 401, 1.25, 2000, 0.10),
(601, 403, 129.50, 10, 0.00),
(602, 402, 45.99, 50, 0.05),
(603, 403, 129.50, 150, 0.15),
(603, 405, 599.99, 2, 0.00),
(604, 404, 89.00, 80, 0.05),
(605, 401, 1.25, 5000, 0.20);

INSERT INTO audit_logs (log_id, table_name, action_type, old_value, new_value) VALUES
(701, 'departments', 'INSERT', NULL, 'New department Executive created dynamically'),
(702, 'employees', 'INSERT', NULL, 'Initial load of corporate employee directory completed successfully'),
(703, 'customers', 'INSERT', NULL, 'Registration completed for 5 international corporate key accounts'),
(704, 'products', 'INSERT', NULL, 'Catalogue updated with standard high precision hardware inventory items');

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_developer;
GRANT USAGE ON SCHEMA public TO app_reporter;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE suppliers TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_developer;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_developer;
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_developer;
GRANT SELECT, INSERT, UPDATE ON TABLE suppliers TO app_developer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_developer;
GRANT SELECT, INSERT, UPDATE ON TABLE inventory TO app_developer;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO app_developer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_developer;
GRANT SELECT ON TABLE audit_logs TO app_developer;

GRANT SELECT ON TABLE departments TO app_reporter;
GRANT SELECT ON TABLE employees TO app_reporter;
GRANT SELECT ON TABLE customers TO app_reporter;
GRANT SELECT ON TABLE suppliers TO app_reporter;
GRANT SELECT ON TABLE products TO app_reporter;
GRANT SELECT ON TABLE inventory TO app_reporter;
GRANT SELECT ON TABLE orders TO app_reporter;
GRANT SELECT ON TABLE order_items TO app_reporter;
GRANT SELECT ON TABLE audit_logs TO app_reporter;