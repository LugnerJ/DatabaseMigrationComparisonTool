DROP TABLE IF EXISTS employee_history;
DROP TABLE IF EXISTS inventory_transactions;
DROP TABLE IF EXISTS order_details;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    description TEXT,
    status VARCHAR(50) DEFAULT 'ACTIVE' NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_department_budget CHECK (budget >= 0),
    CONSTRAINT chk_department_status CHECK (status IN ('ACTIVE', 'INACTIVE', 'ARCHIVED'))
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    job_title VARCHAR(150) NOT NULL,
    performance_rating INT,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    metadata JSONB,
    CONSTRAINT chk_employee_salary CHECK (salary > 0),
    CONSTRAINT chk_employee_rating CHECK (performance_rating BETWEEN 1 AND 5)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(200) NOT NULL,
    contact_email VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    address VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    credit_limit NUMERIC(12, 2) NOT NULL DEFAULT 1000.00,
    account_status VARCHAR(50) DEFAULT 'STANDARD',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_customer_credit CHECK (credit_limit >= 0),
    CONSTRAINT chk_customer_status CHECK (account_status IN ('STANDARD', 'PREMIUM', 'SUSPENDED', 'BLOCKED'))
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT NOT NULL DEFAULT 0,
    units_on_order INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    category VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_product_price CHECK (unit_price > 0),
    CONSTRAINT chk_product_stock CHECK (units_in_stock >= 0),
    CONSTRAINT chk_product_order CHECK (units_on_order >= 0),
    CONSTRAINT chk_product_reorder CHECK (reorder_level >= 0)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    employee_id INT NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    ship_via VARCHAR(100),
    freight NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    ship_name VARCHAR(200),
    ship_address VARCHAR(255),
    ship_city VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100),
    status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    CONSTRAINT chk_order_freight CHECK (freight >= 0),
    CONSTRAINT chk_order_dates CHECK (shipped_date IS NULL OR shipped_date >= order_date),
    CONSTRAINT chk_order_status CHECK (status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED'))
);

CREATE TABLE order_details (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4, 3) NOT NULL DEFAULT 0.000,
    tax_rate NUMERIC(4, 3) NOT NULL DEFAULT 0.000,
    notes TEXT,
    PRIMARY KEY (order_id, product_id),
    CONSTRAINT chk_detail_price CHECK (unit_price >= 0),
    CONSTRAINT chk_detail_qty CHECK (quantity > 0),
    CONSTRAINT chk_detail_discount CHECK (discount BETWEEN 0.000 AND 1.000),
    CONSTRAINT chk_detail_tax CHECK (tax_rate BETWEEN 0.000 AND 1.000)
);

CREATE TABLE inventory_transactions (
    transaction_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL,
    transaction_type VARCHAR(50) NOT NULL,
    quantity INT NOT NULL,
    transaction_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    reference_id INT,
    remarks TEXT,
    CONSTRAINT chk_trans_qty CHECK (quantity <> 0),
    CONSTRAINT chk_trans_type CHECK (transaction_type IN ('INCOMING', 'OUTGOING', 'ADJUSTMENT', 'RETURN'))
);

CREATE TABLE employee_history (
    history_id SERIAL PRIMARY KEY,
    employee_id INT NOT NULL,
    change_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_salary NUMERIC(12, 2),
    new_salary NUMERIC(12, 2) NOT NULL,
    old_dept_id INT,
    new_dept_id INT NOT NULL,
    change_reason VARCHAR(255),
    CONSTRAINT chk_hist_salaries CHECK (old_salary IS NULL OR old_salary > 0),
    CONSTRAINT chk_hist_new_salary CHECK (new_salary > 0)
);

ALTER TABLE employees ADD CONSTRAINT fk_emp_dept FOREIGN KEY (dept_id) REFERENCES departments(dept_id) ON DELETE CASCADE;
ALTER TABLE orders ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE;
ALTER TABLE orders ADD CONSTRAINT fk_orders_employee FOREIGN KEY (employee_id) REFERENCES employees(emp_id) ON DELETE CASCADE;
ALTER TABLE order_details ADD CONSTRAINT fk_details_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE;
ALTER TABLE order_details ADD CONSTRAINT fk_details_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE;
ALTER TABLE inventory_transactions ADD CONSTRAINT fk_trans_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE;
ALTER TABLE employee_history ADD CONSTRAINT fk_hist_emp FOREIGN KEY (employee_id) REFERENCES employees(emp_id) ON DELETE CASCADE;

INSERT INTO departments (name, budget, description, status) VALUES
('Executive Leadership', 1200000.00, 'Top level steering and corporate leadership team focusing on long-term strategy.', 'ACTIVE'),
('Research and Development', 4500000.00, 'Core technology product development, engineering, innovation, and prototyping.', 'ACTIVE'),
('Global Sales and Marketing', 3200000.00, 'International and domestic customer acquisition, branding, ads, and key accounts.', 'ACTIVE'),
('Human Resources', 600000.00, 'Talent acquisition, employee relations, onboarding, benefits, and development.', 'ACTIVE'),
('Customer Success and Support', 1100000.00, 'Post-sales client support, high-touch account management, and retention.', 'ACTIVE'),
('Finance and Accounting', 800000.00, 'Corporate treasury, payroll, financial auditing, reporting, and fiscal compliance.', 'ACTIVE'),
('Legal and Compliance', 750000.00, 'Contracts, IP protection, regulatory compliance, risk management, and litigation.', 'ACTIVE'),
('Operations and Logistics', 1800000.00, 'Supply chain coordination, warehousing, shipping, and physical distribution.', 'ACTIVE');

INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title, performance_rating, is_active, metadata) VALUES
(1, 'John', 'Doe', 'john.doe@company.internal', '2015-03-12', 195000.00, 'Chief Executive Officer', 5, TRUE, '{"security_clearance": "Level 5", "parking_spot": 1}'),
(1, 'Jane', 'Smith', 'jane.smith@company.internal', '2016-07-22', 175000.00, 'Chief Operating Officer', 5, TRUE, '{"security_clearance": "Level 5", "parking_spot": 2}'),
(2, 'Robert', 'Johnson', 'robert.johnson@company.internal', '2018-11-01', 145000.00, 'VP of Engineering', 4, TRUE, '{"github_handle": "rob_j", "tech_stack": ["C++", "Rust", "Go"]}'),
(2, 'Emily', 'Davis', 'emily.davis@company.internal', '2019-02-15', 115000.00, 'Principal Software Architect', 5, TRUE, '{"github_handle": "em_davis", "tech_stack": ["PostgreSQL", "Java"]}'),
(2, 'Michael', 'Wilson', 'michael.wilson@company.internal', '2020-06-01', 95000.00, 'Senior Database Administrator', 4, TRUE, '{"tech_stack": ["Oracle", "PostgreSQL", "MSSQL"]}'),
(3, 'Sarah', 'Brown', 'sarah.brown@company.internal', '2017-09-10', 130000.00, 'VP of Sales', 4, TRUE, '{"territory": "North America", "sales_target": 5000000}'),
(3, 'David', 'Miller', 'david.miller@company.internal', '2021-01-20', 85000.00, 'Senior Account Executive', 3, TRUE, '{"territory": "EMEA", "sales_target": 2000000}'),
(4, 'Jessica', 'Taylor', 'jessica.taylor@company.internal', '2018-05-18', 90000.00, 'HR Director', 4, TRUE, '{"certifications": ["SHRM-SCP"]}'),
(5, 'James', 'Anderson', 'james.anderson@company.internal', '2021-08-11', 75000.00, 'Customer Success Lead', 5, TRUE, '{"languages": ["English", "Spanish"]}'),
(6, 'Patricia', 'Thomas', 'patricia.thomas@company.internal', '2019-10-05', 110000.00, 'Finance Controller', 4, TRUE, '{"cpa_certified": true}'),
(7, 'Charles', 'Jackson', 'charles.jackson@company.internal', '2020-04-12', 125000.00, 'General Counsel', 4, TRUE, '{"bar_membership": ["NY", "CA"]}'),
(8, 'Elizabeth', 'White', 'elizabeth.white@company.internal', '2022-02-28', 80000.00, 'Logistics Manager', 3, TRUE, '{"certifications": ["APICS"]}');

INSERT INTO customers (company_name, contact_name, contact_email, phone, address, city, postal_code, country, credit_limit, account_status) VALUES
('Acme Corporation', 'Wile E. Coyote', 'coyote@acme.com', '555-0100', '123 Desert Road', 'Phoenix', '85001', 'USA', 50000.00, 'PREMIUM'),
('Globex Corporation', 'Hank Scorpio', 'scorpio@globex.com', '555-0200', '100 Cypress Creek Way', 'Cypress Creek', '97401', 'USA', 250000.00, 'PREMIUM'),
('Initech LLC', 'Peter Gibbons', 'peter@initech.com', '555-0300', '4120 Freemont Ave', 'Austin', '78701', 'USA', 15000.00, 'STANDARD'),
('Umbrella Corp', 'Albert Wesker', 'awesker@umbrella.corp', '555-0400', 'Raccoon City Blvd 4', 'Raccoon City', '40201', 'USA', 100000.00, 'SUSPENDED'),
('Soylent Green Co', 'Robert Thorn', 'thorn@soylent.com', '555-0500', '77 Industrial Way', 'New York', '10001', 'USA', 8000.00, 'STANDARD'),
('Tyrell Corporation', 'Eldon Tyrell', 'tyrell@tyrell.io', '555-0600', 'Pyramid Plaza 1', 'Los Angeles', '90012', 'USA', 500000.00, 'PREMIUM'),
('Wayne Enterprises', 'Bruce Wayne', 'bwayne@waynecorp.com', '555-0700', '1007 Mountain Drive', 'Gotham City', '07001', 'USA', 1000000.00, 'PREMIUM'),
('Cyberdyne Systems', 'Miles Dyson', 'mdyson@cyberdyne.com', '555-0800', '18111 Von Karman Ave', 'Irvine', '92612', 'USA', 75000.00, 'BLOCKED');

INSERT INTO products (product_name, sku, description, unit_price, units_in_stock, units_on_order, reorder_level, discontinued, category) VALUES
('Quantum Server Rack v4', 'SRV-QTY-004', 'High-performance computing quantum-entangled node server rack.', 14999.99, 12, 5, 2, FALSE, 'Hardware'),
('Enterprise Database License', 'LIC-DB-ENT', 'Perpetual multi-core production cluster relational database license.', 4999.00, 9999, 0, 10, FALSE, 'Software'),
('Fiber Optic Transceiver 100G', 'NET-FIB-100G', 'Ultra-low latency single-mode fiber optic transceiver.', 249.50, 150, 50, 20, FALSE, 'Networking'),
('Managed Network Switch 48-Port', 'NET-SW-48P', 'Layer 3 managed switch with PoE+ support and 10G SFP+ uplinks.', 1250.00, 45, 10, 5, FALSE, 'Networking'),
('Developer Workstation Pro', 'SYS-DEV-PRO', 'Threadripper 64-core workstation with 128GB RAM and NVMe RAID.', 4200.00, 8, 3, 2, FALSE, 'Hardware'),
('Cloud Storage Enterprise (TB/Mo)', 'CLD-STG-ENT', 'Secure, geographically redundant object storage subscription.', 15.00, 100000, 0, 100, FALSE, 'Cloud Services'),
('AI Model Training API Access', 'CLD-AI-TRAIN', 'Token-based REST endpoint access to LLM training pipeline.', 0.05, 1000000, 0, 1000, FALSE, 'Cloud Services'),
('Cybersecurity Endpoint Agent', 'SEC-AGT-01', 'Real-time behavior analysis and threat detection local agent.', 89.00, 5000, 0, 100, FALSE, 'Software');

INSERT INTO orders (customer_id, employee_id, order_date, required_date, shipped_date, ship_via, freight, ship_name, ship_address, ship_city, ship_postal_code, ship_country, status) VALUES
(1, 6, '2023-10-01 10:30:00+00', '2023-10-15 17:00:00+00', '2023-10-03 14:20:00+00', 'FedEx', 150.00, 'Acme Corporation', '123 Desert Road', 'Phoenix', '85001', 'USA', 'DELIVERED'),
(2, 6, '2023-10-05 09:15:00+00', '2023-10-20 17:00:00+00', '2023-10-07 11:00:00+00', 'DHL', 450.00, 'Globex Corporation', '100 Cypress Creek Way', 'Cypress Creek', '97401', 'USA', 'DELIVERED'),
(3, 7, '2023-10-10 14:00:00+00', '2023-10-24 17:00:00+00', NULL, 'UPS', 45.00, 'Initech LLC', '4120 Freemont Ave', 'Austin', '78701', 'USA', 'PROCESSING'),
(6, 7, '2023-10-12 11:45:00+00', '2023-10-26 17:00:00+00', NULL, 'DHL', 980.00, 'Tyrell Corporation', 'Pyramid Plaza 1', 'Los Angeles', '90012', 'USA', 'PENDING'),
(7, 6, '2023-10-14 16:30:00+00', '2023-10-28 17:00:00+00', '2023-10-15 10:00:00+00', 'Private Carrier', 1200.00, 'Wayne Enterprises', '1007 Mountain Drive', 'Gotham City', '07001', 'USA', 'SHIPPED');

INSERT INTO order_details (order_id, product_id, unit_price, quantity, discount, tax_rate, notes) VALUES
(1, 3, 249.50, 10, 0.050, 0.080, 'Apply promotional bundle discount'),
(1, 4, 1250.00, 2, 0.000, 0.080, NULL),
(2, 1, 14999.99, 2, 0.100, 0.075, 'VIP high-volume order client'),
(2, 5, 4200.00, 5, 0.050, 0.075, 'Pre-configured OS install request'),
(3, 2, 4999.00, 1, 0.000, 0.0825, 'Standard software tier'),
(3, 8, 89.00, 50, 0.120, 0.0825, 'Corporate endpoint license volume pricing'),
(4, 1, 14999.99, 4, 0.000, 0.0725, 'High priority deployment'),
(5, 5, 4200.00, 10, 0.150, 0.060, 'Gotham main frame terminal replacement package');

INSERT INTO inventory_transactions (product_id, transaction_type, quantity, reference_id, remarks) VALUES
(1, 'INCOMING', 15, NULL, 'Initial manufacturing intake shipment'),
(1, 'OUTGOING', -2, 2, 'Fulfillment for Globex Order #2'),
(3, 'INCOMING', 200, NULL, 'Import from primary production site'),
(3, 'OUTGOING', -10, 1, 'Fulfillment for Acme Order #1'),
(4, 'OUTGOING', -2, 1, 'Fulfillment for Acme Order #1'),
(5, 'INCOMING', 25, NULL, 'Restock delivery'),
(5, 'OUTGOING', -5, 2, 'Fulfillment for Globex Order #2'),
(8, 'OUTGOING', -50, 3, 'Fulfillment for Initech Order #3');

INSERT INTO employee_history (employee_id, old_salary, new_salary, old_dept_id, new_dept_id, change_reason) VALUES
(3, 135000.00, 145000.00, 2, 2, 'Annual performance-based raise'),
(4, 105000.00, 115000.00, 2, 2, 'Promoted to Principal Software Architect'),
(7, 80000.00, 85000.00, 3, 3, 'Market adjustment criteria'),
(9, 70000.00, 75000.00, 5, 5, 'Consistent high CSAT performance award');

REVOKE ALL PRIVILEGES ON TABLE departments, employees, customers, products, orders, order_details, inventory_transactions, employee_history FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_admin;

GRANT SELECT ON TABLE departments TO migration_readonly;
GRANT SELECT ON TABLE employees TO migration_readonly;
GRANT SELECT ON TABLE customers TO migration_readonly;
GRANT SELECT ON TABLE products TO migration_readonly;
GRANT SELECT ON TABLE orders TO migration_readonly;
GRANT SELECT ON TABLE order_details TO migration_readonly;
GRANT SELECT ON TABLE inventory_transactions TO migration_readonly;
GRANT SELECT ON TABLE employee_history TO migration_readonly;

GRANT ALL PRIVILEGES ON TABLE departments TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE customers TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE products TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE order_details TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE inventory_transactions TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE employee_history TO migration_admin;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE departments_dept_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE employees_emp_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE customers_customer_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE products_product_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE orders_order_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE inventory_transactions_transaction_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE employee_history_history_id_seq TO migration_admin;