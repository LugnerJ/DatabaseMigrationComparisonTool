DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS employee_roles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50) DEFAULT 'employed'
);
CREATE TABLE employee_roles (
    role_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_details (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    allocation_percentage INTEGER
);
INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (dept_name, dept_code) VALUES ('Sales', 'SAL');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-03-22', 72000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Charlie', 'Davis', 'charlie@company.com', '2019-11-05', 85000.00, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Diana', 'Evans', 'diana@company.com', '2022-06-10', 65000.00, 3);
INSERT INTO project_details (title, budget, start_date, end_date) VALUES ('Cloud Migration', 500000.00, '2023-01-01', '2023-12-31');
INSERT INTO project_details (title, budget, start_date, end_date) VALUES ('Office Renovation', 250000.00, '2023-05-01', '2023-09-30');
INSERT INTO project_details (title, budget, start_date, end_date) VALUES ('Market Expansion', 150000.00, '2024-01-01', '2024-06-01');
INSERT INTO project_tasks (project_id, task_description, priority, deadline) VALUES (1, 'Refactor Database', 1, '2023-06-30 17:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, deadline) VALUES (1, 'Update UI Components', 2, '2023-08-15 17:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, deadline) VALUES (2, 'Procure Furniture', 3, '2023-07-01 12:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, deadline) VALUES (3, 'Analyze Competitors', 1, '2024-02-01 09:00:00');
INSERT INTO project_assignments (project_id, emp_id, role_assigned, allocation_percentage) VALUES (1, 1, 'Lead Engineer', 100);
INSERT INTO project_assignments (project_id, emp_id, role_assigned, allocation_percentage) VALUES (1, 2, 'Backend Developer', 80);
INSERT INTO project_assignments (project_id, emp_id, role_assigned, allocation_percentage) VALUES (2, 3, 'Project Coordinator', 50);
INSERT INTO project_assignments (project_id, emp_id, role_assigned, allocation_percentage) VALUES (3, 4, 'Sales Associate', 100);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE employees ADD COLUMN remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_details ADD COLUMN status VARCHAR(50);
ALTER TABLE project_details ADD COLUMN tags TEXT;
ALTER TABLE project_details ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE employees RENAME COLUMN status TO employment_status;
ALTER TABLE departments RENAME COLUMN dept_name TO department_name;
ALTER TABLE project_details RENAME COLUMN title TO project_title;
ALTER TABLE project_tasks RENAME COLUMN task_description TO description;
ALTER TABLE employee_roles RENAME COLUMN role_name TO title;
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN department_name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_details ALTER COLUMN project_title SET DATA TYPE VARCHAR(600);
ALTER TABLE project_tasks ALTER COLUMN description SET DATA TYPE TEXT;
ALTER TABLE project_assignments ALTER COLUMN role_assigned SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE project_details ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE project_details ADD COLUMN client_name VARCHAR(200);
ALTER TABLE project_details ADD COLUMN client_email VARCHAR(200);
ALTER TABLE project_details ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE project_details ADD COLUMN payment_terms VARCHAR(100);
ALTER TABLE project_details ADD COLUMN scope_of_work TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_hours NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN non_billable_hours NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN cost_per_hour NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE employee_roles ALTER COLUMN title SET DATA TYPE VARCHAR(200);
ALTER TABLE employee_roles ADD COLUMN department_id INTEGER;
ALTER TABLE employee_roles ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE employee_roles ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE employee_roles ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employee_roles ADD COLUMN performance_score NUMERIC(4, 2);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN work_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE departments ADD COLUMN secondary_contact_id INTEGER;
ALTER TABLE departments ADD COLUMN annual_budget NUMERIC(18, 2);
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_end INTEGER;
ALTER TABLE project_details ADD COLUMN internal_rate_of_return NUMERIC(5, 2);
ALTER TABLE project_details ADD COLUMN net_present_value NUMERIC(18, 2);
ALTER TABLE project_details ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_details ADD COLUMN objective TEXT;
ALTER TABLE project_details ADD COLUMN stakeholder_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN approved_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN comments_internal TEXT;
ALTER TABLE project_assignments ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE employees DROP COLUMN phone_number;
ALTER TABLE departments DROP COLUMN location;
ALTER TABLE project_tasks DROP COLUMN notes;
ALTER TABLE project_assignments DROP COLUMN comments;
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE departments RENAME COLUMN region TO office_region;
ALTER TABLE project_details RENAME COLUMN scope_of_work TO project_scope;
ALTER TABLE project_tasks RENAME COLUMN severity_level TO urgency_level;
ALTER TABLE project_assignments RENAME COLUMN allocation_percentage TO resource_capacity_pct;