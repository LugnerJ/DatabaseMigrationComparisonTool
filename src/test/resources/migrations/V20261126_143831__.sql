DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    status VARCHAR(50),
    department_code CHAR(5) UNIQUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INTEGER,
    job_title VARCHAR(150),
    phone_number VARCHAR(20),
    office_address TEXT
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    category VARCHAR(100)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    employee_id INTEGER REFERENCES employees(id),
    task_id INTEGER REFERENCES tasks(id),
    start_date DATE,
    end_date DATE,
    role_description TEXT,
    allocated_percentage INTEGER,
    is_billable BOOLEAN,
    client_name VARCHAR(255)
);
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
INSERT INTO departments (name, budget, location, department_code) VALUES ('Engineering', 500000.00, 'Building A', 'ENG01');
INSERT INTO departments (name, budget, location, department_code) VALUES ('Marketing', 250000.00, 'Building B', 'MKT01');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 2, 75000, 'Marketing Specialist');
INSERT INTO tasks (title, description, assigned_to, priority, category) VALUES ('Database Migration', 'Perform migration tasks', 1, 1, 'Technical');
INSERT INTO tasks (title, description, assigned_to, priority, category) VALUES ('Campaign Analysis', 'Analyze market data', 2, 2, 'Marketing');
INSERT INTO project_assignments (project_name, employee_id, task_id, role_description, allocated_percentage) VALUES ('Migration Alpha', 1, 1, 'Lead Architect', 100);
INSERT INTO project_assignments (project_name, employee_id, task_id, role_description, allocated_percentage) VALUES ('Q3 Campaign', 2, 2, 'Lead Strategist', 50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN budget_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN status_update_note TEXT;
ALTER TABLE project_assignments ADD COLUMN time_tracking_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees RENAME COLUMN personal_email TO secondary_email;
ALTER TABLE tasks RENAME COLUMN complexity_score TO task_difficulty;
ALTER TABLE project_assignments RENAME COLUMN status_update_note TO progress_notes;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_assignments ALTER COLUMN allocated_percentage SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN is_billable SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN is_remote_friendly SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN job_title SET DATA TYPE VARCHAR(200);
ALTER TABLE tasks ALTER COLUMN category SET DATA TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN location SET DATA TYPE TEXT;
ALTER TABLE project_assignments ALTER COLUMN client_name SET DATA TYPE VARCHAR(500);
ALTER TABLE employees ALTER COLUMN phone_number SET DATA TYPE VARCHAR(50);
ALTER TABLE tasks ALTER COLUMN description SET DATA TYPE VARCHAR(4000);
ALTER TABLE project_assignments ALTER COLUMN role_description SET DATA TYPE VARCHAR(2000);
ALTER TABLE departments ALTER COLUMN department_code SET DATA TYPE VARCHAR(10);
ALTER TABLE employees ADD CONSTRAINT unique_email_constraint UNIQUE (email);
ALTER TABLE departments ADD CONSTRAINT unique_dept_code UNIQUE (department_code);
ALTER TABLE tasks ADD CONSTRAINT valid_priority CHECK (priority BETWEEN 1 AND 5);
ALTER TABLE employees ADD CONSTRAINT salary_positive CHECK (salary >= 0);
ALTER TABLE project_assignments ADD CONSTRAINT valid_percentage CHECK (allocated_percentage >= 0 AND allocated_percentage <= 100);
ALTER TABLE project_assignments ADD CONSTRAINT valid_dates CHECK (start_date <= end_date);
ALTER TABLE tasks ADD CONSTRAINT valid_hours CHECK (estimated_hours >= 0);
ALTER TABLE employees ADD COLUMN legacy_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN payment_currency VARCHAR(3);
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP WITH TIME ZONE;