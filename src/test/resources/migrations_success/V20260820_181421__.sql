DROP USER IF EXISTS migration_admin_user;
CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(128) NOT NULL,
    action_type VARCHAR(16) NOT NULL,
    record_id BIGINT NOT NULL,
    old_data TEXT,
    new_data TEXT,
    performed_by VARCHAR(128) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS system_config CASCADE;
CREATE TABLE system_config (
    config_key VARCHAR(128) PRIMARY KEY,
    config_value TEXT NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS departments CASCADE;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_code VARCHAR(32) NOT NULL UNIQUE,
    department_name VARCHAR(256) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_operational BOOLEAN DEFAULT TRUE,
    metadata TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS employees CASCADE;
CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(128) NOT NULL,
    last_name VARCHAR(128) NOT NULL,
    email VARCHAR(256) NOT NULL UNIQUE,
    phone_number VARCHAR(64),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    performance_rating INT DEFAULT 3,
    is_contractor BOOLEAN DEFAULT FALSE,
    skills TEXT[],
    address_details TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS projects CASCADE;
CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    project_name VARCHAR(256) NOT NULL,
    project_code VARCHAR(64) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_cost NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2),
    status VARCHAR(32) DEFAULT 'PLANNED',
    priority INT DEFAULT 1,
    project_scope TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS project_assignments CASCADE;
CREATE TABLE project_assignments (
    assignment_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT REFERENCES projects(project_id),
    employee_id BIGINT REFERENCES employees(employee_id),
    role_in_project VARCHAR(128) NOT NULL,
    allocation_percentage INT DEFAULT 100,
    assigned_date DATE DEFAULT CURRENT_DATE,
    unassigned_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

DROP TABLE IF EXISTS timesheets CASCADE;
CREATE TABLE timesheets (
    timesheet_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT REFERENCES employees(employee_id),
    project_id BIGINT REFERENCES projects(project_id),
    work_date DATE NOT NULL,
    hours_worked NUMERIC(5, 2) NOT NULL,
    task_description TEXT,
    approval_status VARCHAR(32) DEFAULT 'PENDING',
    approved_by BIGINT REFERENCES employees(employee_id),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS client_accounts CASCADE;
CREATE TABLE client_accounts (
    client_id BIGSERIAL PRIMARY KEY,
    company_name VARCHAR(256) NOT NULL,
    industry_sector VARCHAR(128),
    primary_contact_name VARCHAR(128),
    contact_email VARCHAR(256),
    contract_value NUMERIC(15, 2),
    account_status VARCHAR(32) DEFAULT 'ACTIVE',
    billing_address TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS invoices CASCADE;
CREATE TABLE invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    client_id BIGINT REFERENCES client_accounts(client_id),
    project_id BIGINT REFERENCES projects(project_id),
    invoice_number VARCHAR(64) NOT NULL UNIQUE,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    total_amount NUMERIC(15, 2) NOT NULL,
    tax_amount NUMERIC(15, 2) DEFAULT 0.00,
    paid_amount NUMERIC(15, 2) DEFAULT 0.00,
    payment_status VARCHAR(32) DEFAULT 'UNPAID',
    notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS payment_transactions CASCADE;
CREATE TABLE payment_transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT REFERENCES invoices(invoice_id),
    transaction_reference VARCHAR(128) NOT NULL UNIQUE,
    payment_method VARCHAR(64) NOT NULL,
    amount_paid NUMERIC(15, 2) NOT NULL,
    transaction_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    processor_response TEXT,
    is_successful BOOLEAN DEFAULT TRUE
);

DROP TABLE IF EXISTS inventory_items CASCADE;
CREATE TABLE inventory_items (
    item_id BIGSERIAL PRIMARY KEY,
    item_name VARCHAR(256) NOT NULL,
    sku VARCHAR(64) NOT NULL UNIQUE,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    reorder_threshold INT DEFAULT 10,
    warehouse_location VARCHAR(128),
    item_specification TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS asset_purchases CASCADE;
CREATE TABLE asset_purchases (
    purchase_id BIGSERIAL PRIMARY KEY,
    item_id BIGINT REFERENCES inventory_items(item_id),
    department_id INT REFERENCES departments(department_id),
    quantity_purchased INT NOT NULL,
    total_spent NUMERIC(15, 2) NOT NULL,
    purchase_date DATE DEFAULT CURRENT_DATE,
    vendor_name VARCHAR(256),
    receipt_details TEXT
);

DROP TABLE IF EXISTS support_tickets CASCADE;
CREATE TABLE support_tickets (
    ticket_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT REFERENCES employees(employee_id),
    subject VARCHAR(256) NOT NULL,
    description TEXT NOT NULL,
    severity_level VARCHAR(32) DEFAULT 'MEDIUM',
    ticket_status VARCHAR(32) DEFAULT 'OPEN',
    resolution_notes TEXT,
    resolved_at TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin_user;

INSERT INTO system_config (config_key, config_value, description) 
VALUES ('MAINTENANCE_MODE', 'false', 'Indicates if the system is currently under maintenance');
INSERT INTO system_config (config_key, config_value, description) 
VALUES ('DEFAULT_CURRENCY', 'USD', 'Primary currency used across all financial transactions');

INSERT INTO departments (department_code, department_name, budget, metadata)
VALUES ('ENG-01', 'Engineering and Development', 1500000.00, 'Core software engineering department');
INSERT INTO departments (department_code, department_name, budget, metadata)
VALUES ('HR-02', 'Human Resources', 300000.00, 'Employee relations and recruitment');
INSERT INTO departments (department_code, department_name, budget, metadata)
VALUES ('FIN-03', 'Finance and Accounting', 500000.00, 'Budgeting, payroll, and auditing');

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, salary, skills, address_details)
VALUES (1, 'Alice', 'Smith', 'alice.smith@example.com', '555-0101', '2021-06-15', 95000.00, ARRAY['Java', 'PostgreSQL', 'Docker'], '123 Main St');
INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, salary, skills, address_details)
VALUES (1, 'Bob', 'Johnson', 'bob.johnson@example.com', '555-0102', '2022-01-10', 88000.00, ARRAY['Python', 'Kubernetes', 'AWS'], '456 Oak Ave');
INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, salary, skills, address_details)
VALUES (2, 'Carol', 'Williams', 'carol.williams@example.com', '555-0103', '2020-11-20', 75000.00, ARRAY['Recruiting', 'Negotiation', 'Payroll'], '789 Pine Rd');

INSERT INTO projects (department_id, project_name, project_code, start_date, estimated_cost, project_scope)
VALUES (1, 'Migration to Cloud Platform', 'PRJ-CLD-01', '2023-01-01', 250000.00, 'Migrate all legacy infrastructure to cloud.');
INSERT INTO projects (department_id, project_name, project_code, start_date, estimated_cost, project_scope)
VALUES (1, 'Internal Security Audit System', 'PRJ-SEC-02', '2023-05-15', 120000.00, 'Build automated internal vulnerability scanner.');

INSERT INTO project_assignments (project_id, employee_id, role_in_project, allocation_percentage)
VALUES (1, 1, 'Lead Architect', 80);
INSERT INTO project_assignments (project_id, employee_id, role_in_project, allocation_percentage)
VALUES (1, 2, 'DevOps Engineer', 100);
INSERT INTO project_assignments (project_id, employee_id, role_in_project, allocation_percentage)
VALUES (2, 1, 'Security Consultant', 20);

INSERT INTO inventory_items (item_name, sku, unit_price, stock_quantity, warehouse_location, item_specification)
VALUES ('Ergonomic Office Chair', 'FUR-CHR-001', 250.00, 45, 'Warehouse A', 'Mesh back, adjustable armrests');
INSERT INTO inventory_items (item_name, sku, unit_price, stock_quantity, warehouse_location, item_specification)
VALUES ('UltraWide Monitor 34"', 'TEC-MON-002', 450.00, 20, 'Warehouse B', 'IPS panel, 3440x1440 resolution');

INSERT INTO asset_purchases (item_id, department_id, quantity_purchased, total_spent, vendor_name, receipt_details)
VALUES (1, 1, 10, 2500.00, 'Office Depot', 'Bulk purchase for engineering team');
INSERT INTO asset_purchases (item_id, department_id, quantity_purchased, total_spent, vendor_name, receipt_details)
VALUES (2, 1, 5, 2250.00, 'TechSupply Inc', 'Hardware upgrade for senior developers');

INSERT INTO client_accounts (company_name, industry_sector, primary_contact_name, contact_email, contract_value, billing_address)
VALUES ('Acme Corporation', 'Manufacturing', 'John Doe', 'john.doe@acme.com', 100000.00, '999 Industrial Pkwy');
INSERT INTO client_accounts (company_name, industry_sector, primary_contact_name, contact_email, contract_value, billing_address)
VALUES ('Globex Corporation', 'Technology', 'Jane Roe', 'jane.roe@globex.com', 250000.00, '888 Silicon Way');

INSERT INTO invoices (client_id, project_id, invoice_number, issue_date, due_date, total_amount, tax_amount, notes)
VALUES (1, 1, 'INV-2023-001', '2023-03-01', '2023-04-01', 50000.00, 5000.00, 'First milestone payment');
INSERT INTO invoices (client_id, project_id, invoice_number, issue_date, due_date, total_amount, tax_amount, notes)
VALUES (2, 2, 'INV-2023-002', '2023-06-01', '2023-07-01', 75000.00, 7500.00, 'Initial phase delivery');

INSERT INTO payment_transactions (invoice_id, transaction_reference, payment_method, amount_paid, processor_response)
VALUES (1, 'TXN-REF-987654', 'WIRE_TRANSFER', 55000.00, 'APPROVED: Transaction completed successfully.');

INSERT INTO timesheets (employee_id, project_id, work_date, hours_worked, task_description, approval_status)
VALUES (1, 1, '2023-01-15', 8.00, 'Initial infrastructure setup and baseline configuration', 'APPROVED');
INSERT INTO timesheets (employee_id, project_id, work_date, hours_worked, task_description, approval_status)
VALUES (2, 1, '2023-01-15', 7.50, 'Configured CI/CD deployment pipelines', 'APPROVED');

INSERT INTO support_tickets (employee_id, subject, description, severity_level, ticket_status)
VALUES (2, 'VPN Access Issue', 'Unable to connect to internal company VPN from remote location', 'HIGH', 'OPEN');

COMMIT;