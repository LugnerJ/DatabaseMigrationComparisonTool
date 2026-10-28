DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS financial_transactions;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS analyst_user;
DROP USER IF EXISTS reporter_user;

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporter_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    id UUID PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    legal_name VARCHAR(255) UNIQUE NOT NULL,
    tax_identifier VARCHAR(50) UNIQUE NOT NULL,
    incorporation_date DATE NOT NULL,
    revenue NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSONB,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    id UUID PRIMARY KEY,
    company_id UUID NOT NULL REFERENCES companies(id) ON DELETE CASCADE,
    name VARCHAR(100) NOT NULL,
    code VARCHAR(20) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    cost_center VARCHAR(50) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_dept_code_per_company UNIQUE (company_id, code)
);

CREATE TABLE employees (
    id UUID PRIMARY KEY,
    department_id UUID NOT NULL REFERENCES departments(id) ON DELETE CASCADE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    termination_date DATE,
    salary NUMERIC(12, 2) NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    is_manager BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id UUID PRIMARY KEY,
    department_id UUID NOT NULL REFERENCES departments(id) ON DELETE CASCADE,
    name VARCHAR(150) NOT NULL,
    code VARCHAR(30) UNIQUE NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id UUID NOT NULL REFERENCES employees(id) ON DELETE CASCADE,
    project_id UUID NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
    allocation_percentage NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255),
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE financial_transactions (
    id UUID PRIMARY KEY,
    department_id UUID NOT NULL REFERENCES departments(id) ON DELETE CASCADE,
    amount NUMERIC(15, 2) NOT NULL,
    transaction_type VARCHAR(20) NOT NULL,
    transaction_date TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    description TEXT,
    reference_id VARCHAR(100),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE performance_reviews (
    id UUID PRIMARY KEY,
    employee_id UUID NOT NULL REFERENCES employees(id) ON DELETE CASCADE,
    reviewer_id UUID NOT NULL REFERENCES employees(id) ON DELETE CASCADE,
    review_date DATE NOT NULL,
    rating INTEGER NOT NULL,
    feedback TEXT,
    goals JSONB,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id UUID PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    actor_username VARCHAR(100) NOT NULL,
    action_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_state JSONB,
    new_state JSONB
);

INSERT INTO companies (id, name, legal_name, tax_identifier, incorporation_date, revenue, is_active, metadata, created_at, updated_at)
VALUES (
    'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d'::UUID,
    'Apex Innovations',
    'Apex Innovations Incorporated',
    'US-998877665',
    '2015-06-15',
    54200500.50,
    TRUE,
    '{"industry": "Software", "hq_country": "USA", "tags": ["tech", "saas"]}'::jsonb,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

INSERT INTO departments (id, company_id, name, code, budget, cost_center, is_active, created_at)
VALUES 
(
    'b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e'::UUID,
    'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d'::UUID,
    'Engineering',
    'ENG',
    12500000.00,
    'CC-101-ENG',
    TRUE,
    CURRENT_TIMESTAMP
),
(
    'c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f'::UUID,
    'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d'::UUID,
    'Finance & Accounting',
    'FIN',
    4500000.00,
    'CC-202-FIN',
    TRUE,
    CURRENT_TIMESTAMP
);

INSERT INTO employees (id, department_id, first_name, last_name, email, phone_number, hire_date, salary, job_title, is_manager, created_at)
VALUES
(
    'd4e5f6a7-b8c9-0d1e-2f3a-4b5c6d7e8f9a'::UUID,
    'b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e'::UUID,
    'Sarah',
    'Connor',
    'sconnor@apex-innovations.com',
    '+1-555-0199',
    '2018-03-12',
    145000.00,
    'Engineering Director',
    TRUE,
    CURRENT_TIMESTAMP
),
(
    'e5f6a7b8-c9d0-1e2f-3a4b-5c6d7e8f9a0b'::UUID,
    'b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e'::UUID,
    'John',
    'Doe',
    'jdoe@apex-innovations.com',
    '+1-555-0142',
    '2020-01-15',
    95000.00,
    'Software Engineer',
    FALSE,
    CURRENT_TIMESTAMP
),
(
    'f6a7b8c9-d0e1-2f3a-4b5c-6d7e8f9a0b1c'::UUID,
    'c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f'::UUID,
    'Alice',
    'Smith',
    'asmith@apex-innovations.com',
    '+1-555-0188',
    '2016-09-01',
    115000.00,
    'Financial Controller',
    TRUE,
    CURRENT_TIMESTAMP
);

INSERT INTO projects (id, department_id, name, code, description, budget, start_date, end_date, status, created_at)
VALUES
(
    'a1b2c3d4-4b5c-6d7e-8f9a-0b1c2d3e4f5a'::UUID,
    'b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e'::UUID,
    'Project Genesis',
    'PROJ-GEN',
    'Next generation cloud processing engine.',
    750000.00,
    '2023-01-01',
    '2024-12-31',
    'ACTIVE',
    CURRENT_TIMESTAMP
);

INSERT INTO employee_projects (employee_id, project_id, allocation_percentage, assigned_at, role_description)
VALUES
(
    'd4e5f6a7-b8c9-0d1e-2f3a-4b5c6d7e8f9a'::UUID,
    'a1b2c3d4-4b5c-6d7e-8f9a-0b1c2d3e4f5a'::UUID,
    30.00,
    CURRENT_TIMESTAMP,
    'Technical Director'
),
(
    'e5f6a7b8-c9d0-1e2f-3a4b-5c6d7e8f9a0b'::UUID,
    'a1b2c3d4-4b5c-6d7e-8f9a-0b1c2d3e4f5a'::UUID,
    100.00,
    CURRENT_TIMESTAMP,
    'Lead Developer'
);

INSERT INTO financial_transactions (id, department_id, amount, transaction_type, transaction_date, description, reference_id, created_at)
VALUES
(
    'f1e2d3c4-b5a6-7a8b-9c0d-1e2f3a4b5c6d'::UUID,
    'c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f'::UUID,
    50000.00,
    'REVENUE',
    '2023-11-15 10:30:00',
    'Q4 Enterprise License Sale',
    'TXN-99881',
    CURRENT_TIMESTAMP
),
(
    'e2d3c4b5-a6b7-8b9c-0d1e-2f3a4b5c6d7e'::UUID,
    'b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e'::UUID,
    -12000.00,
    'EXPENSE',
    '2023-11-20 14:15:00',
    'SaaS cloud server annual subscription',
    'TXN-99882',
    CURRENT_TIMESTAMP
);

INSERT INTO performance_reviews (id, employee_id, reviewer_id, review_date, rating, feedback, goals, created_at)
VALUES
(
    'a8b9c0d1-e2f3-4a5b-6c7d-8e9f0a1b2c3d'::UUID,
    'e5f6a7b8-c9d0-1e2f-3a4b-5c6d7e8f9a0b'::UUID,
    'd4e5f6a7-b8c9-0d1e-2f3a-4b5c6d7e8f9a'::UUID,
    '2023-12-10',
    5,
    'Exceptional performance on Project Genesis architecture and execution.',
    '{"short_term": "Learn Go", "long_term": "Step into senior tech lead role"}'::jsonb,
    CURRENT_TIMESTAMP
);

INSERT INTO audit_logs (id, table_name, action_type, actor_username, action_timestamp, old_state, new_state)
VALUES
(
    'b9c0d1e2-f3a4-5b6c-7d8e-9f0a1b2c3d4e'::UUID,
    'employees',
    'INSERT',
    'migration_runner',
    CURRENT_TIMESTAMP,
    NULL,
    '{"id": "e5f6a7b8-c9d0-1e2f-3a4b-5c6d7e8f9a0b", "email": "jdoe@apex-innovations.com"}'::jsonb
);

GRANT USAGE ON SCHEMA public TO developer_user;
GRANT USAGE ON SCHEMA public TO analyst_user;
GRANT USAGE ON SCHEMA public TO reporter_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE companies TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE financial_transactions TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE performance_reviews TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO developer_user;

GRANT SELECT ON TABLE companies TO analyst_user;
GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE employee_projects TO analyst_user;
GRANT SELECT ON TABLE financial_transactions TO analyst_user;
GRANT SELECT ON TABLE performance_reviews TO analyst_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO analyst_user;

GRANT SELECT ON TABLE companies TO reporter_user;
GRANT SELECT ON TABLE departments TO reporter_user;
GRANT SELECT ON TABLE projects TO reporter_user;
GRANT SELECT ON TABLE financial_transactions TO reporter_user;

INSERT INTO financial_transactions (id, department_id, amount, transaction_type, transaction_date, description, reference_id, created_at)
SELECT 
    '11111111-2222-3333-4444-555555555555'::UUID,
    d.id,
    (d.budget * 0.05) * -1.00,
    'EXPENSE',
    CURRENT_TIMESTAMP,
    'Automated 5% allocation reserve charge for ' || d.name,
    'AUTO-RES-' || d.code,
    CURRENT_TIMESTAMP
FROM departments d
WHERE d.is_active = TRUE AND d.budget > 5000000.00;

INSERT INTO audit_logs (id, table_name, action_type, actor_username, action_timestamp, old_state, new_state)
SELECT 
    '22222222-3333-4444-5555-666666666666'::UUID,
    'departments',
    'SYSTEM_AUDIT',
    'system_initializer',
    CURRENT_TIMESTAMP,
    '{}'::jsonb,
    ('{"active_departments": ' || COALESCE(count(d.id), 0)::text || ', "total_budget": ' || COALESCE(sum(d.budget), 0)::text || '}')::jsonb
FROM departments d;