DROP TABLE IF EXISTS product_suppliers;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS admin_user;

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER NOT NULL,
    department_name VARCHAR(150) NOT NULL,
    budget NUMERIC(15, 4) NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD' NOT NULL,
    manager_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_departments PRIMARY KEY (department_id)
);

CREATE TABLE employees (
    employee_id INTEGER NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    commission_pct NUMERIC(5, 2) DEFAULT 0.00 NOT NULL,
    department_id INTEGER,
    job_title VARCHAR(100) NOT NULL,
    birth_date DATE,
    status VARCHAR(20) DEFAULT 'ACTIVE' NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_employees PRIMARY KEY (employee_id),
    CONSTRAINT uq_employee_email UNIQUE (email)
);

CREATE TABLE customers (
    customer_id INTEGER NOT NULL,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(150) NOT NULL,
    contact_title VARCHAR(100),
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    fax VARCHAR(50),
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    credit_limit NUMERIC(12, 2) DEFAULT 5000.00 NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_customers PRIMARY KEY (customer_id),
    CONSTRAINT uq_customer_email UNIQUE (email)
);

CREATE TABLE products (
    product_id INTEGER NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    sku VARCHAR(50) NOT NULL,
    upc VARCHAR(50),
    category_id INTEGER NOT NULL,
    quantity_per_unit VARCHAR(100),
    unit_price NUMERIC(12, 2) NOT NULL,
    units_in_stock INTEGER DEFAULT 0 NOT NULL,
    units_on_order INTEGER DEFAULT 0 NOT NULL,
    reorder_level INTEGER DEFAULT 10 NOT NULL,
    discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_products PRIMARY KEY (product_id),
    CONSTRAINT uq_product_sku UNIQUE (sku)
);

CREATE TABLE orders (
    order_id INTEGER NOT NULL,
    customer_id INTEGER NOT NULL,
    employee_id INTEGER,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    ship_via VARCHAR(100),
    freight_charges NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    ship_name VARCHAR(150),
    ship_address VARCHAR(255),
    ship_city VARCHAR(100),
    ship_region VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100),
    status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_orders PRIMARY KEY (order_id)
);

CREATE TABLE order_items (
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    quantity INTEGER NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00 NOT NULL,
    tax_rate NUMERIC(5, 2) DEFAULT 0.00 NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_order_items PRIMARY KEY (order_id, product_id)
);

CREATE TABLE suppliers (
    supplier_id INTEGER NOT NULL,
    supplier_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100),
    contact_email VARCHAR(255),
    phone VARCHAR(50),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_suppliers PRIMARY KEY (supplier_id)
);

CREATE TABLE product_suppliers (
    product_id INTEGER NOT NULL,
    supplier_id INTEGER NOT NULL,
    supply_cost NUMERIC(12, 2) NOT NULL,
    lead_time_days INTEGER DEFAULT 7 NOT NULL,
    is_preferred BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_product_suppliers PRIMARY KEY (product_id, supplier_id)
);

ALTER TABLE employees ADD CONSTRAINT fk_employees_departments FOREIGN KEY (department_id) REFERENCES departments(department_id);
ALTER TABLE orders ADD CONSTRAINT fk_orders_customers FOREIGN KEY (customer_id) REFERENCES customers(customer_id);
ALTER TABLE orders ADD CONSTRAINT fk_orders_employees FOREIGN KEY (employee_id) REFERENCES employees(employee_id);
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_orders FOREIGN KEY (order_id) REFERENCES orders(order_id);
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_products FOREIGN KEY (product_id) REFERENCES products(product_id);
ALTER TABLE product_suppliers ADD CONSTRAINT fk_prod_supp_product FOREIGN KEY (product_id) REFERENCES products(product_id);
ALTER TABLE product_suppliers ADD CONSTRAINT fk_prod_supp_supplier FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id);

ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE customers ADD COLUMN notes TEXT;

INSERT INTO departments (department_id, department_name, budget, currency, manager_id, is_active, created_at, updated_at, description) VALUES
(10, 'Executive Management Office', 5000000.0000, 'USD', NULL, TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Responsible for strategic decision making and enterprise governance'),
(20, 'Human Resources and Talent Acquisition', 1200000.0000, 'USD', NULL, TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Responsible for hiring, employee development, and corporate culture'),
(30, 'Finance, Accounting and Treasury', 2500000.0000, 'USD', NULL, TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Responsible for financial auditing, reports, budget allocation and payroll'),
(40, 'Information Technology and Infrastructure', 4500000.0000, 'USD', NULL, TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Responsible for maintain IT equipment, cloud services and internal tools'),
(50, 'Sales, Marketing and Customer Success', 6000000.0000, 'USD', NULL, TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Responsible for growth, customer retention, sales enablement and marketing campaigns');

INSERT INTO employees (employee_id, first_name, last_name, email, phone_number, hire_date, salary, commission_pct, department_id, job_title, birth_date, status, created_at) VALUES
(101, 'Alexander', 'Hamilton', 'alexander.hamilton@enterprise.com', '+1-555-0101', '2015-01-15', 185000.00, 0.00, 10, 'Chief Executive Officer', '1975-01-11', 'ACTIVE', CURRENT_TIMESTAMP),
(102, 'Elizabeth', 'Schuyler', 'elizabeth.schuyler@enterprise.com', '+1-555-0102', '2015-02-01', 140000.00, 0.05, 50, 'VP of Sales', '1980-03-15', 'ACTIVE', CURRENT_TIMESTAMP),
(103, 'Thomas', 'Jefferson', 'thomas.jefferson@enterprise.com', '+1-555-0103', '2016-04-12', 135000.00, 0.00, 20, 'VP of Human Resources', '1978-04-13', 'ACTIVE', CURRENT_TIMESTAMP),
(104, 'James', 'Madison', 'james.madison@enterprise.com', '+1-555-0104', '2016-05-20', 145000.00, 0.00, 30, 'Chief Financial Officer', '1981-03-16', 'ACTIVE', CURRENT_TIMESTAMP),
(105, 'George', 'Washington', 'george.washington@enterprise.com', '+1-555-0105', '2014-11-01', 210000.00, 0.00, 10, 'Chairman of the Board', '1970-02-22', 'ACTIVE', CURRENT_TIMESTAMP),
(106, 'John', 'Adams', 'john.adams@enterprise.com', '+1-555-0106', '2017-08-01', 95000.00, 0.02, 50, 'Senior Account Executive', '1983-10-30', 'ACTIVE', CURRENT_TIMESTAMP);

UPDATE departments SET manager_id = 101 WHERE department_id = 10;
UPDATE departments SET manager_id = 103 WHERE department_id = 20;
UPDATE departments SET manager_id = 104 WHERE department_id = 30;
UPDATE departments SET manager_id = 102 WHERE department_id = 50;

INSERT INTO customers (customer_id, company_name, contact_name, contact_title, email, phone, fax, address_line1, address_line2, city, state_province, postal_code, country, credit_limit, is_active, created_at, notes) VALUES
(501, 'Global Technologies Corp', 'Sarah Connor', 'Director of Procurement', 'sconnor@globaltech.com', '+1-202-555-0143', NULL, '100 Cyberdyne Boulevard', 'Suite 400', 'Arlington', 'VA', '22201', 'USA', 150000.00, TRUE, CURRENT_TIMESTAMP, 'Key enterprise account with regular demand'),
(502, 'Acme Industrial Solutions', 'Wile E. Coyote', 'Lead Engineer', 'wecoyote@acme.com', '+1-505-555-0199', '+1-505-555-0200', '12 Southwest Desert Road', NULL, 'Albuquerque', 'NM', '87101', 'USA', 50000.00, TRUE, CURRENT_TIMESTAMP, 'Frequent custom development and testing orders'),
(503, 'Wayne Enterprises Inc', 'Lucius Fox', 'Chief Operating Officer', 'lfox@waynecorp.com', '+1-Gotham-555-90', NULL, '1007 Mountain Drive', 'Wayne Tower', 'Gotham City', 'NJ', '07001', 'USA', 1000000.00, TRUE, CURRENT_TIMESTAMP, 'Top tier high-budget customer'),
(504, 'Stark Industries', 'Pepper Potts', 'Chief Executive Officer', 'ppotts@stark.com', '+1-212-555-0100', NULL, '10880 Malibu Point', NULL, 'Malibu', 'CA', '90265', 'USA', 750000.00, TRUE, CURRENT_TIMESTAMP, 'Prefers early access to prototype releases');

INSERT INTO products (product_id, product_name, sku, upc, category_id, quantity_per_unit, unit_price, units_in_stock, units_on_order, reorder_level, discontinued, created_at) VALUES
(1001, 'Enterprise Database Server Core License', 'SRV-DB-ENT-01', '012345678901', 1, '1 License Key', 4999.99, 150, 10, 5, FALSE, CURRENT_TIMESTAMP),
(1002, 'High-Performance Computing Node Array', 'HW-HPC-NODE-05', '012345678902', 2, '5 Nodes per Rack', 12500.00, 12, 2, 2, FALSE, CURRENT_TIMESTAMP),
(1003, 'Cloud Connectivity Gateway Pro', 'NET-GW-CLD-99', '012345678903', 3, '1 Unit', 899.00, 45, 0, 10, FALSE, CURRENT_TIMESTAMP),
(1004, 'Advanced Cybersecurity Firewall Suite', 'SW-SEC-FW-10', '012345678904', 1, '100 User CALs', 2450.00, 80, 5, 8, FALSE, CURRENT_TIMESTAMP),
(1005, 'Quantum Cryptography Dongle', 'HW-SEC-QCRYPT', '012345678905', 2, '1 Device', 350.00, 200, 50, 15, FALSE, CURRENT_TIMESTAMP);

INSERT INTO orders (order_id, customer_id, employee_id, order_date, required_date, shipped_date, ship_via, freight_charges, ship_name, ship_address, ship_city, ship_region, ship_postal_code, ship_country, status, created_at) VALUES
(10001, 501, 106, '2023-09-10 10:30:00', '2023-09-24 17:00:00', '2023-09-12 14:15:00', 'DHL Express', 125.50, 'Global Technologies Corp', '100 Cyberdyne Boulevard', 'Arlington', 'VA', '22201', 'USA', 'SHIPPED', CURRENT_TIMESTAMP),
(10002, 503, 102, '2023-09-11 09:00:00', '2023-09-25 17:00:00', '2023-09-13 11:00:00', 'FedEx Priority', 450.00, 'Wayne Enterprises Inc', '1007 Mountain Drive', 'Gotham City', 'NJ', '07001', 'USA', 'SHIPPED', CURRENT_TIMESTAMP),
(10003, 504, 106, '2023-09-15 15:45:00', '2023-09-29 17:00:00', NULL, 'UPS Ground', 75.00, 'Stark Industries', '10880 Malibu Point', 'Malibu', 'CA', '90265', 'USA', 'PROCESSING', CURRENT_TIMESTAMP);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount, tax_rate, created_at) VALUES
(10001, 1001, 4999.99, 2, 0.05, 0.08, CURRENT_TIMESTAMP),
(10001, 1004, 2450.00, 1, 0.00, 0.08, CURRENT_TIMESTAMP),
(10002, 1002, 12500.00, 4, 0.10, 0.05, CURRENT_TIMESTAMP),
(10002, 1005, 350.00, 10, 0.00, 0.05, CURRENT_TIMESTAMP),
(10003, 1001, 4999.99, 5, 0.15, 0.08, CURRENT_TIMESTAMP),
(10003, 1003, 899.00, 3, 0.00, 0.08, CURRENT_TIMESTAMP);

INSERT INTO suppliers (supplier_id, supplier_name, contact_name, contact_email, phone, address_line1, city, postal_code, country, is_active, created_at) VALUES
(2001, 'Intel Corporation', 'Robert Swan', 'robert.swan@intel.com', '+1-408-765-8080', '2200 Mission College Blvd', 'Santa Clara', '95054', 'USA', TRUE, CURRENT_TIMESTAMP),
(2002, 'Cisco Systems Inc', 'Chuck Robbins', 'crobbins@cisco.com', '+1-408-526-4000', '170 West Tasman Dr', 'San Jose', '95134', 'USA', TRUE, CURRENT_TIMESTAMP),
(2003, 'Red Hat Inc', 'Paul Cormier', 'pcormier@redhat.com', '+1-919-754-3700', '100 East Davie St', 'Raleigh', '27601', 'USA', TRUE, CURRENT_TIMESTAMP);

INSERT INTO product_suppliers (product_id, supplier_id, supply_cost, lead_time_days, is_preferred, created_at) VALUES
(1001, 2003, 3500.00, 3, TRUE, CURRENT_TIMESTAMP),
(1002, 2001, 9500.00, 14, TRUE, CURRENT_TIMESTAMP),
(1003, 2002, 620.00, 5, TRUE, CURRENT_TIMESTAMP),
(1004, 2003, 1800.00, 3, TRUE, CURRENT_TIMESTAMP);

UPDATE employees 
SET salary = salary * (1.05 + (commission_pct * 0.10)) 
WHERE hire_date < '2016-01-01' AND status = 'ACTIVE';

UPDATE products 
SET units_in_stock = units_in_stock - COALESCE((
    SELECT SUM(quantity) 
    FROM order_items 
    WHERE order_items.product_id = products.product_id
), 0);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL FUNCTIONS IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT SELECT ON TABLE departments TO reporting_user;
GRANT SELECT ON TABLE employees TO reporting_user;
GRANT SELECT ON TABLE customers TO reporting_user;
GRANT SELECT ON TABLE products TO reporting_user;
GRANT SELECT ON TABLE orders TO reporting_user;
GRANT SELECT ON TABLE order_items TO reporting_user;
GRANT SELECT ON TABLE suppliers TO reporting_user;
GRANT SELECT ON TABLE product_suppliers TO reporting_user;

GRANT USAGE ON SCHEMA public TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE suppliers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE product_suppliers TO application_user;

GRANT USAGE ON SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE customers TO admin_user;
GRANT ALL PRIVILEGES ON TABLE products TO admin_user;
GRANT ALL PRIVILEGES ON TABLE orders TO admin_user;
GRANT ALL PRIVILEGES ON TABLE order_items TO admin_user;
GRANT ALL PRIVILEGES ON TABLE suppliers TO admin_user;
GRANT ALL PRIVILEGES ON TABLE product_suppliers TO admin_user;