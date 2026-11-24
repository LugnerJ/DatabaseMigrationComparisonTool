DROP DATABASE IF EXISTS enterprise_migration_db;
CREATE DATABASE enterprise_migration_db;

DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS data_analyst;
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS inventory_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_code VARCHAR(50) UNIQUE NOT NULL,
    department_name VARCHAR(150) NOT NULL,
    cost_center VARCHAR(50) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL,
    manager_id INTEGER,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(250) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    performance_rating INTEGER DEFAULT 3 NOT NULL,
    is_contractor BOOLEAN DEFAULT FALSE NOT NULL,
    metadata TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_employee_department FOREIGN KEY (department_id) REFERENCES departments (department_id),
    CONSTRAINT fk_employee_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200),
    contact_first_name VARCHAR(100) NOT NULL,
    contact_last_name VARCHAR(100) NOT NULL,
    email VARCHAR(250) UNIQUE NOT NULL,
    phone VARCHAR(50),
    address_line1 VARCHAR(250) NOT NULL,
    address_line2 VARCHAR(250),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    credit_limit NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    loyalty_tier VARCHAR(50) DEFAULT 'STANDARD' NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    shipped_date TIMESTAMP WITH TIME ZONE,
    order_status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    shipping_address VARCHAR(250) NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    discount_total NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    grand_total NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT fk_order_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id)
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    item_name VARCHAR(200) NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INTEGER DEFAULT 0 NOT NULL,
    reorder_level INTEGER DEFAULT 10 NOT NULL,
    warehouse_location VARCHAR(50) NOT NULL,
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    item_id INTEGER NOT NULL,
    quantity_ordered INTEGER NOT NULL,
    unit_price_at_purchase NUMERIC(10, 2) NOT NULL,
    line_total NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(5, 2) DEFAULT 0.00 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_order_item_order FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT fk_order_item_inventory FOREIGN KEY (item_id) REFERENCES inventory_items (item_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER NOT NULL,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    additional_details TEXT
);

INSERT INTO departments (department_code, department_name, cost_center, is_active) 
VALUES ('DIR-EXC', 'Executive Direction', 'CC-1000', TRUE);
INSERT INTO departments (department_code, department_name, cost_center, is_active) 
VALUES ('ENG-DEV', 'Software Engineering Development', 'CC-2000', TRUE);
INSERT INTO departments (department_code, department_name, cost_center, is_active) 
VALUES ('SAL-CORP', 'Corporate Sales', 'CC-3000', TRUE);
INSERT INTO departments (department_code, department_name, cost_center, is_active) 
VALUES ('LOG-WHS', 'Logistics and Warehouse', 'CC-4000', TRUE);
INSERT INTO departments (department_code, department_name, cost_center, is_active) 
VALUES ('FIN-ACC', 'Finance and Accounting', 'CC-5000', TRUE);

INSERT INTO employees (department_id, manager_id, first_name, last_name, email, hire_date, salary, performance_rating, is_contractor, metadata) 
VALUES (1, NULL, 'Eleanor', 'Vance', 'eleanor.vance@enterprise.local', '2015-03-01', 150000.00, 5, FALSE, 'CEO Office');
INSERT INTO employees (department_id, manager_id, first_name, last_name, email, hire_date, salary, performance_rating, is_contractor, metadata) 
VALUES (2, 1, 'Marcus', 'Brooke', 'marcus.brooke@enterprise.local', '2017-06-15', 120000.00, 4, FALSE, 'Head of Engineering');
INSERT INTO employees (department_id, manager_id, first_name, last_name, email, hire_date, salary, performance_rating, is_contractor, metadata) 
VALUES (3, 1, 'Sarah', 'Connor', 'sarah.connor@enterprise.local', '2018-01-10', 110000.00, 5, FALSE, 'Head of Sales');
INSERT INTO employees (department_id, manager_id, first_name, last_name, email, hire_date, salary, performance_rating, is_contractor, metadata) 
VALUES (4, 1, 'John', 'Matrix', 'john.matrix@enterprise.local', '2019-09-20', 95000.00, 3, FALSE, 'Warehouse Manager');
INSERT INTO employees (department_id, manager_id, first_name, last_name, email, hire_date, salary, performance_rating, is_contractor, metadata) 
VALUES (5, 1, 'Diana', 'Prince', 'diana.prince@enterprise.local', '2016-11-05', 130000.00, 5, FALSE, 'Chief Financial Officer');

INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, phone, address_line1, address_line2, city, state_province, postal_code, country, credit_limit, loyalty_tier) 
VALUES ('Acme Corp', 'Wile', 'Coyote', 'wile.coyote@acmecorp.test', '555-0100', '123 Desert Way', 'Suite 100', 'Phoenix', 'AZ', '85001', 'USA', 25000.00, 'GOLD');
INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, phone, address_line1, address_line2, city, state_province, postal_code, country, credit_limit, loyalty_tier) 
VALUES ('Stark Industries', 'Pepper', 'Potts', 'pepper@starkind.test', '555-0200', '10884 Malibu Point', NULL, 'Malibu', 'CA', '90265', 'USA', 100000.00, 'PLATINUM');
INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, phone, address_line1, address_line2, city, state_province, postal_code, country, credit_limit, loyalty_tier) 
VALUES ('Wayne Enterprises', 'Lucius', 'Fox', 'lfox@wayneent.test', '555-0300', '1004 Mountain Drive', 'Floor 42', 'Gotham', 'NY', '10001', 'USA', 75000.00, 'PLATINUM');
INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, phone, address_line1, address_line2, city, state_province, postal_code, country, credit_limit, loyalty_tier) 
VALUES ('Cyberdyne Systems', 'Miles', 'Dyson', 'miles@cyberdyne.test', '555-0400', '1814 Parmenter St', NULL, 'Sunnyvale', 'CA', '94085', 'USA', 15000.00, 'SILVER');
INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, phone, address_line1, address_line2, city, state_province, postal_code, country, credit_limit, loyalty_tier) 
VALUES ('Massive Dynamic', 'William', 'Bell', 'wbell@massivedynamic.test', '555-0500', '653 11th Ave', 'Building B', 'New York', 'NY', '10036', 'USA', 50000.00, 'GOLD');

INSERT INTO inventory_items (sku, item_name, description, unit_price, units_in_stock, reorder_level, warehouse_location, is_discontinued) 
VALUES ('SKU-SRV-001', 'Enterprise Rack Server', 'Dual Xeon, 128GB RAM, 2TB SSD', 2500.00, 45, 5, 'WH-A-01', FALSE);
INSERT INTO inventory_items (sku, item_name, description, unit_price, units_in_stock, reorder_level, warehouse_location, is_discontinued) 
VALUES ('SKU-NET-002', 'Managed 24-Port Switch', 'Gigabit Ethernet Layer 3 Switch', 450.00, 120, 15, 'WH-A-02', FALSE);
INSERT INTO inventory_items (sku, item_name, description, unit_price, units_in_stock, reorder_level, warehouse_location, is_discontinued) 
VALUES ('SKU-WKS-003', 'Developer Workstation', 'i9 Processor, 64GB RAM, RTX 4070', 1800.00, 30, 8, 'WH-B-01', FALSE);
INSERT INTO inventory_items (sku, item_name, description, unit_price, units_in_stock, reorder_level, warehouse_location, is_discontinued) 
VALUES ('SKU-PER-004', 'Ergonomic Mechanical Keyboard', 'Cherry MX Brown, RGB Backlit', 120.00, 250, 50, 'WH-C-01', FALSE);
INSERT INTO inventory_items (sku, item_name, description, unit_price, units_in_stock, reorder_level, warehouse_location, is_discontinued) 
VALUES ('SKU-PER-005', 'Wireless Precision Mouse', 'Ergonomic, Laser Sensor', 80.00, 300, 60, 'WH-C-02', FALSE);

INSERT INTO orders (customer_id, employee_id, order_date, shipped_date, order_status, shipping_address, shipping_city, shipping_postal_code, shipping_country, tax_amount, shipping_cost, discount_total, grand_total) 
VALUES (1, 3, '2023-01-10 10:00:00+00', '2023-01-12 14:00:00+00', 'COMPLETED', '123 Desert Way', 'Phoenix', '85001', 'USA', 200.00, 50.00, 0.00, 2750.00);
INSERT INTO orders (customer_id, employee_id, order_date, shipped_date, order_status, shipping_address, shipping_city, shipping_postal_code, shipping_country, tax_amount, shipping_cost, discount_total, grand_total) 
VALUES (2, 3, '2023-02-15 11:30:00+00', '2023-02-18 09:00:00+00', 'COMPLETED', '10884 Malibu Point', 'Malibu', '90265', 'USA', 450.00, 100.00, 200.00, 6850.00);
INSERT INTO orders (customer_id, employee_id, order_date, shipped_date, order_status, shipping_address, shipping_city, shipping_postal_code, shipping_country, tax_amount, shipping_cost, discount_total, grand_total) 
VALUES (3, 3, '2023-03-20 14:15:00+00', NULL, 'PROCESSING', '1004 Mountain Drive', 'Gotham', '10001', 'USA', 180.00, 75.00, 50.00, 2005.00);
INSERT INTO orders (customer_id, employee_id, order_date, shipped_date, order_status, shipping_address, shipping_city, shipping_postal_code, shipping_country, tax_amount, shipping_cost, discount_total, grand_total) 
VALUES (4, 3, '2023-04-05 09:45:00+00', '2023-04-06 16:30:00+00', 'COMPLETED', '1814 Parmenter St', 'Sunnyvale', '94085', 'USA', 90.00, 25.00, 10.00, 1225.00);
INSERT INTO orders (customer_id, employee_id, order_date, shipped_date, order_status, shipping_address, shipping_city, shipping_postal_code, shipping_country, tax_amount, shipping_cost, discount_total, grand_total) 
VALUES (5, 3, '2023-05-12 16:20:00+00', NULL, 'PENDING', '653 11th Ave', 'New York', '10036', 'USA', 350.00, 120.00, 150.00, 5120.00);

INSERT INTO order_items (order_id, item_id, quantity_ordered, unit_price_at_purchase, line_total, discount_applied) 
VALUES (1, 1, 1, 2500.00, 2500.00, 0.00);
INSERT INTO order_items (order_id, item_id, quantity_ordered, unit_price_at_purchase, line_total, discount_applied) 
VALUES (2, 1, 2, 2500.00, 5000.00, 100.00);
INSERT INTO order_items (order_id, item_id, quantity_ordered, unit_price_at_purchase, line_total, discount_applied) 
VALUES (2, 2, 3, 450.00, 1350.00, 100.00);
INSERT INTO order_items (order_id, item_id, quantity_ordered, unit_price_at_purchase, line_total, discount_applied) 
VALUES (3, 3, 1, 1800.00, 1800.00, 50.00);
INSERT INTO order_items (order_id, item_id, quantity_ordered, unit_price_at_purchase, line_total, discount_applied) 
VALUES (4, 4, 5, 120.00, 600.00, 10.00);
INSERT INTO order_items (order_id, item_id, quantity_ordered, unit_price_at_purchase, line_total, discount_applied) 
VALUES (4, 5, 7, 80.00, 560.00, 0.00);
INSERT INTO order_items (order_id, item_id, quantity_ordered, unit_price_at_purchase, line_total, discount_applied) 
VALUES (5, 1, 1, 2500.00, 2500.00, 50.00);
INSERT INTO order_items (order_id, item_id, quantity_ordered, unit_price_at_purchase, line_total, discount_applied) 
VALUES (5, 3, 1, 1800.00, 1800.00, 100.00);

INSERT INTO audit_logs (table_name, operation_type, record_id, additional_details) 
VALUES ('departments', 'INSERT', 1, 'Initial seeding of department data');
INSERT INTO audit_logs (table_name, operation_type, record_id, additional_details) 
VALUES ('employees', 'INSERT', 1, 'Initial seeding of employee data');
INSERT INTO audit_logs (table_name, operation_type, record_id, additional_details) 
VALUES ('customers', 'INSERT', 1, 'Initial seeding of customer data');
INSERT INTO audit_logs (table_name, operation_type, record_id, additional_details) 
VALUES ('inventory_items', 'INSERT', 1, 'Initial seeding of inventory items');
INSERT INTO audit_logs (table_name, operation_type, record_id, additional_details) 
VALUES ('orders', 'INSERT', 1, 'Initial seeding of order records');

GRANT CONNECT ON DATABASE enterprise_migration_db TO migration_admin;
GRANT CONNECT ON DATABASE enterprise_migration_db TO data_analyst;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

ALTER TABLE departments OWNER TO migration_admin;
ALTER TABLE employees OWNER TO migration_admin;
ALTER TABLE customers OWNER TO migration_admin;
ALTER TABLE orders OWNER TO migration_admin;
ALTER TABLE inventory_items OWNER TO migration_admin;
ALTER TABLE order_items OWNER TO migration_admin;
ALTER TABLE audit_logs OWNER TO migration_admin