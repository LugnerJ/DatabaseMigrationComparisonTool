DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB;

GRANT CONNECT ON DATABASE complex_migration_db TO app_admin, app_user, app_readonly;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS employee_certifications;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_description TEXT,
    budget_allocation NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    manager_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    position_title VARCHAR(150),
    employment_status VARCHAR(50) DEFAULT 'ACTIVE',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'PLANNED',
    priority VARCHAR(50) DEFAULT 'MEDIUM',
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_in_project VARCHAR(100),
    assignment_date DATE NOT NULL,
    completion_date DATE,
    hours_allocated NUMERIC(10, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_certifications (
    certification_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    certification_name VARCHAR(255) NOT NULL,
    issuing_organization VARCHAR(255),
    issue_date DATE NOT NULL,
    expiration_date DATE,
    certification_level VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    review_date DATE NOT NULL,
    rating NUMERIC(3, 1) NOT NULL,
    comments TEXT,
    reviewer_id INTEGER REFERENCES employees(employee_id),
    performance_category VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budgets (
    budget_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    fiscal_year INTEGER NOT NULL,
    budget_amount NUMERIC(15, 2) NOT NULL,
    spent_amount NUMERIC(15, 2) DEFAULT 0.00,
    budget_category VARCHAR(100),
    approval_status VARCHAR(50) DEFAULT 'PENDING',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER,
    changed_by VARCHAR(255),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    change_description TEXT
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_certifications_employee_id ON employee_certifications(employee_id);
CREATE INDEX idx_performance_employee_id ON employee_performance(employee_id);
CREATE INDEX idx_performance_review_date ON employee_performance(review_date);
CREATE INDEX idx_department_budgets_department_id ON department_budgets(department_id);
CREATE INDEX idx_department_budgets_fiscal_year ON department_budgets(fiscal_year);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_change_timestamp ON audit_logs(change_timestamp);

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE departments, employees, projects, project_assignments, employee_certifications, employee_performance, department_budgets TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON TABLE departments, employees, projects, project_assignments, employee_certifications, employee_performance, department_budgets TO app_readonly;
GRANT SELECT ON TABLE audit_logs TO app_readonly;

ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE projects OWNER TO app_admin;
ALTER TABLE project_assignments OWNER TO app_admin;
ALTER TABLE employee_certifications OWNER TO app_admin;
ALTER TABLE employee_performance OWNER TO app_admin;
ALTER TABLE department_budgets OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;

INSERT INTO departments (department_name, department_description, budget_allocation) VALUES ('Engineering', 'Software and Hardware Engineering Department', 500000.00);
INSERT INTO departments (department_name, department_description, budget_allocation) VALUES ('Marketing', 'Digital and Traditional Marketing Department', 250000.00);
INSERT INTO departments (department_name, department_description, budget_allocation) VALUES ('Human Resources', 'HR and Recruitment Department', 150000.00);