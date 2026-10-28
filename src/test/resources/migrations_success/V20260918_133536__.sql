DROP ROLE IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id BIGINT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_data TEXT,
    new_data TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS address CASCADE;
CREATE TABLE address (
    address_id BIGSERIAL PRIMARY KEY,
    street VARCHAR(200) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS department CASCADE;
CREATE TABLE department (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(50) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    metadata TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS employee CASCADE;
CREATE TABLE employee (
    employee_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT REFERENCES department(department_id),
    address_id BIGINT REFERENCES address(address_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    employment_status VARCHAR(50) DEFAULT 'ACTIVE',
    rating INT DEFAULT 3,
    notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS project CASCADE;
CREATE TABLE project (
    project_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT REFERENCES department(department_id),
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_cost NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'PLANNED',
    priority VARCHAR(20) DEFAULT 'MEDIUM',
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS assignment CASCADE;
CREATE TABLE assignment (
    assignment_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT REFERENCES employee(employee_id),
    project_id BIGINT REFERENCES project(project_id),
    role_in_project VARCHAR(100) NOT NULL,
    assigned_date DATE DEFAULT CURRENT_DATE,
    hourly_rate NUMERIC(8, 2),
    is_primary BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS client CASCADE;
CREATE TABLE client (
    client_id BIGSERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(150),
    contact_email VARCHAR(255),
    contact_phone VARCHAR(50),
    account_manager_id BIGINT REFERENCES employee(employee_id),
    credit_limit NUMERIC(12, 2) DEFAULT 10000.00,
    is_preferred BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS contract CASCADE;
CREATE TABLE contract (
    contract_id BIGSERIAL PRIMARY KEY,
    client_id BIGINT REFERENCES client(client_id),
    project_id BIGINT REFERENCES project(project_id),
    contract_number VARCHAR(100) UNIQUE NOT NULL,
    signed_date DATE NOT NULL,
    expiry_date DATE,
    contract_value NUMERIC(15, 2) NOT NULL,
    terms_and_conditions TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS timesheet CASCADE;
CREATE TABLE timesheet (
    timesheet_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT REFERENCES employee(employee_id),
    project_id BIGINT REFERENCES project(project_id),
    work_date DATE NOT NULL,
    hours_worked NUMERIC(5, 2) NOT NULL,
    description TEXT,
    is_billable BOOLEAN DEFAULT TRUE,
    approval_status VARCHAR(50) DEFAULT 'PENDING',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS invoice CASCADE;
CREATE TABLE invoice (
    invoice_id BIGSERIAL PRIMARY KEY,
    client_id BIGINT REFERENCES client(client_id),
    project_id BIGINT REFERENCES project(project_id),
    invoice_number VARCHAR(100) UNIQUE NOT NULL,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    total_amount NUMERIC(15, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'DRAFT',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS invoice_item CASCADE;
CREATE TABLE invoice_item (
    item_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT REFERENCES invoice(invoice_id),
    description VARCHAR(255) NOT NULL,
    quantity NUMERIC(10, 2) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    line_total NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS payment CASCADE;
CREATE TABLE payment (
    payment_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT REFERENCES invoice(invoice_id),
    payment_date DATE NOT NULL,
    amount_paid NUMERIC(15, 2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    transaction_reference VARCHAR(150),
    notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS inventory CASCADE;
CREATE TABLE inventory (
    item_id BIGSERIAL PRIMARY KEY,
    item_name VARCHAR(150) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    quantity_in_stock INT DEFAULT 0,
    reorder_level INT DEFAULT 10,
    unit_cost NUMERIC(10, 2) NOT NULL,
    warehouse_location VARCHAR(100),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS equipment_allocation CASCADE;
CREATE TABLE equipment_allocation (
    allocation_id BIGSERIAL PRIMARY KEY,
    item_id BIGINT REFERENCES inventory(item_id),
    employee_id BIGINT REFERENCES employee(employee_id),
    assigned_date DATE NOT NULL,
    returned_date DATE,
    condition_on_assignment VARCHAR(100),
    condition_on_return VARCHAR(100),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user