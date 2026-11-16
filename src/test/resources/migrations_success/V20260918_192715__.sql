DROP TABLE IF EXISTS user_activity_logs CASCADE;
DROP TABLE IF EXISTS department_budgets CASCADE;
DROP TABLE IF EXISTS employee_salaries CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS analytics_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget_allocated NUMERIC(12, 2) CHECK (budget_allocated > 0),
    status VARCHAR(50) DEFAULT 'active' CHECK (status IN ('active', 'inactive', 'completed', 'on_hold')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_head VARCHAR(255),
    location VARCHAR(255),
    established_date DATE,
    contact_number VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    employment_status VARCHAR(50) DEFAULT 'active' CHECK (employment_status IN ('active', 'inactive', 'on_leave', 'terminated')),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    job_title VARCHAR(150),
    manager_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    salary_amount NUMERIC(10, 2) NOT NULL CHECK (salary_amount >= 0),
    currency VARCHAR(3) DEFAULT 'USD',
    effective_from DATE NOT NULL,
    effective_to DATE,
    salary_type VARCHAR(50) CHECK (salary_type IN ('monthly', 'annual', 'hourly')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    role_on_project VARCHAR(150),
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    hours_allocated NUMERIC(8, 2) CHECK (hours_allocated > 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(employee_id, project_id)
);

CREATE TABLE department_budgets (
    budget_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    fiscal_year INTEGER NOT NULL CHECK (fiscal_year >= 2000 AND fiscal_year <= 2100),
    allocated_budget NUMERIC(12, 2) NOT NULL CHECK (allocated_budget > 0),
    spent_budget NUMERIC(12, 2) DEFAULT 0 CHECK (spent_budget >= 0),
    budget_status VARCHAR(50) DEFAULT 'active' CHECK (budget_status IN ('active', 'frozen', 'exceeded', 'closed')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(department_id, fiscal_year)
);

CREATE TABLE user_activity_logs (
    log_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    action_type VARCHAR(100) NOT NULL CHECK (action_type IN ('create', 'read', 'update', 'delete', 'login', 'logout', 'export', 'import')),
    resource_type VARCHAR(100),
    resource_id INTEGER,
    description TEXT,
    ip_address VARCHAR(50),
    user_agent TEXT,
    activity_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    success_flag BOOLEAN DEFAULT true
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_employee_salaries_employee ON employee_salaries(employee_id);
CREATE INDEX idx_project_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_project_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_department_budgets_department ON department_budgets(department_id);
CREATE INDEX idx_department_budgets_fiscal_year ON department_budgets(fiscal_year);
CREATE INDEX idx_activity_logs_username ON user_activity_logs(username);
CREATE INDEX idx_activity_logs_action_type ON user_activity_logs(action_type);
CREATE INDEX idx_activity_logs_timestamp ON user_activity_logs(activity_timestamp);
CREATE INDEX idx_projects_status ON projects(status);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO analytics_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON employee_salaries TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;

GRANT SELECT ON projects TO analytics_user;
GRANT SELECT ON departments TO analytics_user;
GRANT SELECT ON employees TO analytics_user;
GRANT SELECT ON employee_salaries TO analytics_user;
GRANT SELECT ON project_assignments TO analytics_user;
GRANT SELECT ON department_budgets TO analytics_user;
GRANT SELECT ON user_activity_logs TO analytics_user;

GRANT ALL ON projects TO admin_user;
GRANT ALL ON departments TO admin_user;
GRANT ALL ON employees TO admin_user;
GRANT ALL ON employee_salaries TO admin_user;
GRANT ALL ON project_assignments TO admin_user;
GRANT ALL ON department_budgets TO admin_user;
GRANT ALL ON user_activity_logs TO admin_user;

GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO admin_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO analytics_user;