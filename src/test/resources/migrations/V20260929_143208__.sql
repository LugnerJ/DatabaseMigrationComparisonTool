DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS financial_records;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    code VARCHAR(10) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_department_budget CHECK (budget >= 0)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    profile_data JSONB,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee_department FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE CASCADE,
    CONSTRAINT chk_employee_salary CHECK (salary > 0)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'PLANNED',
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_budget CHECK (budget >= 0)
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_in_project VARCHAR(100) NOT NULL,
    allocated_hours NUMERIC(5, 2) NOT NULL,
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT fk_junction_employee FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
    CONSTRAINT fk_junction_project FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE,
    CONSTRAINT chk_allocated_hours CHECK (allocated_hours > 0)
);

CREATE TABLE financial_records (
    id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL,
    fiscal_year INTEGER NOT NULL,
    quarter INTEGER NOT NULL,
    revenue NUMERIC(15, 2) NOT NULL,
    expenses NUMERIC(15, 2) NOT NULL,
    tax_rate NUMERIC(4, 2) NOT NULL,
    reported_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_financial_department FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE CASCADE,
    CONSTRAINT chk_quarter_range CHECK (quarter BETWEEN 1 AND 4),
    CONSTRAINT chk_fiscal_year CHECK (fiscal_year >= 2000)
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_performed VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    old_values JSONB,
    new_values JSONB,
    timestamp_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN main_office_location VARCHAR(200);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);

ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10) DEFAULT 'MEDIUM';

INSERT INTO departments (name, code, budget, description, main_office_location) VALUES
('Human Resources', 'HR', 500000.00, 'Responsible for hiring, onboarding, and employee relations.', 'Building A, Floor 2'),
('Engineering', 'ENG', 2500000.00, 'Responsible for product development and technological innovations.', 'Building B, Floor 3'),
('Finance', 'FIN', 750000.00, 'Responsible for budgeting, accounting, and financial reporting.', 'Building A, Floor 1'),
('Marketing', 'MKT', 1200000.00, 'Responsible for brand management and advertising campaigns.', 'Building C, Floor 4'),
('Legal', 'LEG', 450000.00, 'Responsible for compliance, contracts, and regulatory affairs.', 'Building A, Floor 3');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, is_active, profile_data, middle_name, phone_number) VALUES
(1, 'Alice', 'Smith', 'alice.smith@enterprise.com', '2020-01-15', 75000.00, TRUE, '{"skills": ["Hiring", "Conflict Resolution"], "languages": ["English", "Spanish"]}'::jsonb, 'Marie', '+1-555-0101'),
(2, 'Bob', 'Jones', 'bob.jones@enterprise.com', '2019-03-10', 115000.00, TRUE, '{"skills": ["Go", "Kubernetes", "PostgreSQL"], "languages": ["English"]}'::jsonb, 'Alan', '+1-555-0102'),
(2, 'Charlie', 'Brown', 'charlie.brown@enterprise.com', '2021-06-01', 95000.00, TRUE, '{"skills": ["React", "TypeScript"], "languages": ["English", "German"]}'::jsonb, 'David', '+1-555-0103'),
(2, 'Diana', 'Prince', 'diana.prince@enterprise.com', '2018-11-20', 140000.00, TRUE, '{"skills": ["System Architecture", "Security"], "languages": ["English", "Greek"]}'::jsonb, 'Theodora', '+1-555-0104'),
(3, 'Evan', 'Wright', 'evan.wright@enterprise.com', '2022-02-15', 85000.00, TRUE, '{"skills": ["Excel", "Financial Modeling"], "languages": ["English"]}'::jsonb, 'James', '+1-555-0105'),
(4, 'Fiona', 'Gallagher', 'fiona.gallagher@enterprise.com', '2021-09-10', 90000.00, TRUE, '{"skills": ["SEO", "Content Marketing"], "languages": ["English", "French"]}'::jsonb, 'Grace', '+1-555-0106'),
(5, 'George', 'Bluth', 'george.bluth@enterprise.com', '2017-05-05', 130000.00, TRUE, '{"skills": ["Contract Law", "IP Negotiation"], "languages": ["English"]}'::jsonb, 'Oscar', '+1-555-0107');

INSERT INTO projects (title, description, start_date, end_date, status, budget, priority_level) VALUES
('Cloud Migration', 'Migrate on-premise infrastructure to AWS and PostgreSQL.', '2023-01-10', '2023-12-20', 'COMPLETED', 450000.00, 'HIGH'),
('HR Portal Redesign', 'Revamp the internal HR portal with modern interface and self-service options.', '2023-06-01', NULL, 'ACTIVE', 120000.00, 'MEDIUM'),
('Data Analytics Platform', 'Build a real-time data ingestion and analytics pipeline.', '2024-01-15', '2024-12-31', 'PLANNED', 850000.00, 'HIGH'),
('Global Marketing Campaign 2024', 'Launch a multi-channel marketing campaign across EMEA.', '2024-03-01', NULL, 'ACTIVE', 600000.00, 'HIGH');

INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocated_hours) VALUES
(2, 1, 'Lead Cloud Architect', 40.00),
(3, 1, 'Frontend Engineer', 20.00),
(4, 1, 'Security Consultant', 10.00),
(1, 2, 'HR Coordinator', 15.00),
(3, 2, 'Lead UI Developer', 25.00),
(2, 3, 'Data Infrastructure Engineer', 30.00),
(4, 3, 'System Architect', 15.00),
(6, 4, 'Campaign Director', 40.00);

INSERT INTO financial_records (department_id, fiscal_year, quarter, revenue, expenses, tax_rate) VALUES
(2, 2023, 1, 0.00, 600000.00, 15.00),
(2, 2023, 2, 0.00, 650000.00, 15.00),
(2, 2023, 3, 0.00, 580000.00, 15.00),
(2, 2023, 4, 0.00, 620000.00, 15.00),
(4, 2023, 1, 1200000.00, 300000.00, 15.00),
(4, 2023, 2, 1400000.00, 350000.00, 15.00),
(4, 2023, 3, 1100000.00, 280000.00, 15.00),
(4, 2023, 4, 1800000.00, 450000.00, 15.00);

INSERT INTO audit_logs (table_name, action_performed, performed_by, old_values, new_values) VALUES
('departments', 'INSERT', 'migration_system', NULL, '{"id": 1, "name": "Human Resources", "code": "HR"}'::jsonb),
('departments', 'INSERT', 'migration_system', NULL, '{"id": 2, "name": "Engineering", "code": "ENG"}'::jsonb),
('employees', 'INSERT', 'migration_system', NULL, '{"id": 1, "email": "alice.smith@enterprise.com", "salary": 75000.00}'::jsonb),
('employees', 'INSERT', 'migration_system', NULL, '{"id": 2, "email": "bob.jones@enterprise.com", "salary": 115000.00}'::jsonb);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM public;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE financial_records TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_writer;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT SELECT ON TABLE employees TO app_reader;
GRANT SELECT ON TABLE departments TO app_reader;
GRANT SELECT ON TABLE projects TO app_reader;
GRANT SELECT ON TABLE employee_projects TO app_reader;
GRANT SELECT ON TABLE financial_records TO app_reader;
GRANT SELECT ON TABLE audit_logs TO app_reader;