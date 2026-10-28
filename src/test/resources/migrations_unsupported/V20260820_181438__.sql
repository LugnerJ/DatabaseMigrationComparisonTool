DO
$do$
BEGIN
  IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'migration_admin') THEN
    CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
  END IF;
  IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'data_analyst') THEN
    CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
  END IF;
  IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'app_user') THEN
    CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
  END IF;
END
$do$;

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS shipment_items CASCADE;
DROP TABLE IF EXISTS shipments CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    budget NUMERIC(12, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2),
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    contact_email VARCHAR(100) UNIQUE NOT NULL,
    address_line1 VARCHAR(200) NOT NULL,
    address_line2 VARCHAR(200),
    city VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    credit_limit NUMERIC(12, 2) DEFAULT 10000.00,
    is_preferred BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'Pending',
    freight_charge NUMERIC(10, 2) DEFAULT 0.00,
    shipping_address VARCHAR(255) NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    supplier_info JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    warehouse_code VARCHAR(20) NOT NULL,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    last_audit_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE NOT NULL,
    dispatch_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    estimated_arrival TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipment_items (
    shipment_item_id SERIAL PRIMARY KEY,
    shipment_id INTEGER REFERENCES shipments(shipment_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity_shipped INTEGER NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    payload JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (department_name, location, budget) 
VALUES 
('Executive', 'New York', 1500000.00),
('Research and Development', 'Boston', 800000.00),
('Sales and Marketing', 'Chicago', 1200000.00),
('Human Resources', 'San Francisco', 400000.00),
('Information Technology', 'Seattle', 950000.00);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, salary, department_id, is_active, metadata) 
VALUES 
('Jane', 'Doe', 'jane.doe@enterprise.com', '555-0101', '2020-01-15', 120000.00, 1, TRUE, '{"level": "Senior", "office": "NY-1"}'),
('John', 'Smith', 'john.smith@enterprise.com', '555-0102', '2019-03-20', 95000.00, 2, TRUE, '{"level": "Mid", "office": "BOS-3"}'),
('Alice', 'Johnson', 'alice.johnson@enterprise.com', '555-0103', '2021-06-01', 85000.00, 3, TRUE, '{"level": "Junior", "office": "CHI-2"}'),
('Bob', 'Brown', 'bob.brown@enterprise.com', '555-0104', '2018-11-10', 105000.00, 5, TRUE, '{"level": "Senior", "office": "SEA-4"}');

INSERT INTO customers (company_name, contact_name, contact_email, address_line1, address_line2, city, postal_code, country, credit_limit, is_preferred) 
VALUES 
('Acme Corporation', 'Wile Coyote', 'wile@acme.com', '123 Desert Road', 'Suite 100', 'Phoenix', '85001', 'USA', 25000.00, TRUE),
('Globex Corporation', 'Hank Scorpio', 'hank@globex.com', '742 Evergreen Terrace', NULL, 'Springfield', '97477', 'USA', 50000.00, TRUE),
('Initech', 'Bill Lumbergh', 'bill@initech.com', '4120 Freemont Ave', 'Floor 3', 'Austin', '78701', 'USA', 15000.00, FALSE),
('Umbrella Corporation', 'Albert Wesker', 'wesker@umbrella.com', 'Racoon City Center', 'Building 7', 'Raccoon City', '65432', 'USA', 100000.00, TRUE);

INSERT INTO products (product_name, sku, unit_price, units_in_stock, reorder_level, discontinued, supplier_info) 
VALUES 
('Anvil 50kg', 'ACME-ANV-50', 149.99, 45, 10, FALSE, '{"supplier": "Acme Foundry", "lead_time_days": 5}'),
('Rocket Skates', 'ACME-RS-01', 299.99, 12, 5, FALSE, '{"supplier": "Acme Kinetics", "lead_time_days": 3}'),
('Dehydrated Boulder', 'ACME-DHB-99', 49.99, 100, 25, FALSE, '{"supplier": "Acme Minerals", "lead_time_days": 10}'),
('Quantum Server Blade', 'IT-QS-01', 2499.99, 8, 2, FALSE, '{"supplier": "Dell Enterprise", "lead_time_days": 14}');

INSERT INTO orders (customer_id, employee_id, required_date, status, freight_charge, shipping_address, shipping_city, shipping_country, notes) 
VALUES 
(1, 3, '2023-12-31 00:00:00+00', 'Processing', 50.00, '123 Desert Road', 'Phoenix', 'USA', 'Urgent delivery requested'),
(2, 3, '2024-01-15 00:00:00+00', 'Pending', 120.00, '742 Evergreen Terrace', 'Springfield', 'USA', 'Leave at loading dock'),
(4, 1, '2024-02-01 00:00:00+00', 'Shipped', 450.00, 'Racoon City Center', 'Raccoon City', 'USA', 'Handle with extreme care');

INSERT INTO inventory (product_id, warehouse_code, quantity_on_hand, last_audit_date) 
VALUES 
(1, 'WH-PHX-01', 45, CURRENT_TIMESTAMP),
(2, 'WH-PHX-01', 12, CURRENT_TIMESTAMP),
(3, 'WH-PHX-02', 100, CURRENT_TIMESTAMP),
(4, 'WH-SEA-01', 8, CURRENT_TIMESTAMP);

INSERT INTO shipments (order_id, carrier_name, tracking_number, estimated_arrival) 
VALUES 
(3, 'FedEx Express', 'TRK987654321', '2024-02-05 00:00:00+00');

INSERT INTO shipment_items (shipment_id, product_id, quantity_shipped) 
VALUES 
(1, 4, 2);

INSERT INTO audit_logs (table_name, operation_type, record_id, payload) 
VALUES 
('orders', 'INSERT', 3, '{"status": "Shipped", "customer_id": 4}')