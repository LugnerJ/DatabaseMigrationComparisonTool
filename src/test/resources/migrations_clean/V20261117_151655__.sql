DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_salaries;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    is_manager BOOLEAN DEFAULT FALSE,
    salary_grade INTEGER DEFAULT 1
);

CREATE TABLE employee_salaries (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    base_salary NUMERIC(15, 2) NOT NULL,
    bonus NUMERIC(15, 2) DEFAULT 0.00,
    effective_date DATE NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(20, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    priority INTEGER DEFAULT 1,
    progress_percentage INTEGER DEFAULT 0
);

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('HR', 'HRD');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, '2019-11-05');

INSERT INTO projects (project_name, budget, department_id) VALUES ('Cloud Migration', 500000.00, 1);
INSERT INTO projects (project_name, budget, department_id) VALUES ('Brand Refresh', 150000.00, 2);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Setup Kubernetes', 1, '2024-06-01');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Migrate Databases', 2, '2024-07-01');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE departments ADD COLUMN building_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employee_salaries ADD COLUMN pay_frequency VARCHAR(20);
ALTER TABLE employee_salaries ADD COLUMN tax_code VARCHAR(20);
ALTER TABLE employee_salaries ADD COLUMN pension_contribution NUMERIC(10, 2);
ALTER TABLE employee_salaries ADD COLUMN insurance_deduction NUMERIC(10, 2);
ALTER TABLE employee_salaries ADD COLUMN net_pay_estimated NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN report_to_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN start_date DATE;
ALTER TABLE project_members ADD COLUMN finish_date DATE;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;

REVOKE ALL ON TABLE employee_salaries FROM reporting_user;