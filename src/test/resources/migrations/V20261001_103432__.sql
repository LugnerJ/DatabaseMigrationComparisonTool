DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS salaries_history;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS app_reader;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_admin;

CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    code VARCHAR(10) NOT NULL UNIQUE,
    description TEXT,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    manager_id INTEGER REFERENCES employees(id),
    is_active BOOLEAN DEFAULT TRUE,
    meta_info JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    code VARCHAR(20) NOT NULL UNIQUE,
    description TEXT,
    start_date DATE,
    end_date DATE,
    estimated_budget NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'PLANNING',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL REFERENCES employees(id),
    project_id INTEGER NOT NULL REFERENCES projects(id),
    role_in_project VARCHAR(100) DEFAULT 'Contributor',
    hours_allocated NUMERIC(5, 2) DEFAULT 0.00,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salaries_history (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(id),
    previous_salary NUMERIC(12, 2) NOT NULL,
    new_salary NUMERIC(12, 2) NOT NULL,
    change_date DATE NOT NULL,
    reason_for_change TEXT,
    approved_by VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_values JSON,
    new_values JSON,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT SELECT ON departments TO app_reader;
GRANT SELECT ON employees TO app_reader;
GRANT SELECT ON projects TO app_reader;
GRANT SELECT ON employee_projects TO app_reader;
GRANT SELECT ON salaries_history TO app_reader;

GRANT USAGE ON SCHEMA public TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_writer;
GRANT SELECT, INSERT ON salaries_history TO app_writer;
GRANT SELECT, INSERT ON audit_logs TO app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT ALL PRIVILEGES ON SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

INSERT INTO departments (name, code, description, budget, regional_head) VALUES
('Human Resources', 'HR', 'Responsible for recruiting, onboarding, and employee relations.', 150000.00, 'Alice Johnson'),
('Engineering', 'ENG', 'Product development, software engineering, and system operations.', 1200000.00, 'Bob Smith'),
('Marketing', 'MKT', 'Brand awareness, digital marketing campaigns, and market research.', 450000.00, 'Charlie Brown'),
('Sales', 'SLS', 'Direct and indirect sales operations across domestic and global regions.', 800000.00, 'Diana Prince');

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, job_title, salary, is_active) VALUES
(1, 'Emily', 'Watson', 'emily.watson@enterprise.com', '555-0101', '2020-03-15', 'HR Manager', 75000.00, TRUE),
(2, 'Michael', 'Chen', 'michael.chen@enterprise.com', '555-0102', '2019-06-01', 'Principal Engineer', 140000.00, TRUE),
(2, 'Sarah', 'Connor', 'sarah.connor@enterprise.com', '555-0103', '2021-01-10', 'Senior Software Engineer', 110000.00, TRUE),
(3, 'David', 'Miller', 'david.miller@enterprise.com', '555-0104', '2022-05-18', 'Marketing Coordinator', 55000.00, TRUE),
(4, 'Jessica', 'Taylor', 'jessica.taylor@enterprise.com', '555-0105', '2018-11-12', 'Sales Director', 125000.00, TRUE);

INSERT INTO projects (name, code, description, start_date, end_date, estimated_budget, actual_cost, status, client_name) VALUES
('Cloud Infrastructure Migration', 'PRJ-001', 'Migrating legacy on-premise infrastructure to AWS.', '2023-01-15', '2023-12-15', 350000.00, 310000.00, 'COMPLETED', 'Internal'),
('NextGen E-Commerce Platform', 'PRJ-002', 'Redesigning and building the core customer-facing application.', '2024-02-01', NULL, 600000.00, 150000.00, 'IN_PROGRESS', 'Global Retail Corp'),
('Global Marketing Campaign', 'PRJ-003', 'Broad-scale multi-channel digital ad campaign.', '2024-04-01', '2024-10-01', 120000.00, 20000.00, 'IN_PROGRESS', 'Internal');

INSERT INTO employee_projects (employee_id, project_id, role_in_project, hours_allocated) VALUES
(2, 1, 'Technical Lead', 40.00),
(3, 1, 'Infrastructure Developer', 35.00),
(2, 2, 'Architect', 20.00),
(3, 2, 'Full Stack Developer', 40.00),
(4, 3, 'Marketing Lead', 15.00);

INSERT INTO salaries_history (employee_id, previous_salary, new_salary, change_date, reason_for_change, approved_by) VALUES
(2, 130000.00, 140000.00, '2023-07-01', 'Annual performance-based raise', 'CEO Office'),
(3, 100000.00, 110000.00, '2023-07-01', 'Annual performance-based raise', 'CEO Office');

INSERT INTO audit_logs (table_name, action_type, old_values, new_values, performed_by) VALUES
('employees', 'INSERT', NULL, '{"first_name": "Emily", "last_name": "Watson", "job_title": "HR Manager"}', 'system_admin'),
('employees', 'INSERT', NULL, '{"first_name": "Michael", "last_name": "Chen", "job_title": "Principal Engineer"}', 'system_admin');