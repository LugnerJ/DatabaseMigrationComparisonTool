DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    location_name TEXT NOT NULL,
    floor_level INTEGER,
    building_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location_id INTEGER REFERENCES office_locations(location_id),
    head_of_dept TEXT
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    employment_status TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    deadline DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status TEXT
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP
);
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_members TO project_manager;
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employees ADD COLUMN job_title TEXT;
ALTER TABLE employees ADD COLUMN office_phone TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN is_cost_center BOOLEAN;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE office_locations ADD COLUMN street_address TEXT;
ALTER TABLE office_locations ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN is_open BOOLEAN;
ALTER TABLE office_locations ADD COLUMN last_renovation_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN validation_status TEXT;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN hourly_rate_allocation NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN;
ALTER TABLE project_members ADD COLUMN weekly_capacity_percentage INTEGER;
ALTER TABLE projects ALTER COLUMN project_name SET DEFAULT 'New Project';
ALTER TABLE employees ALTER COLUMN employment_status SET DEFAULT 'Active';
ALTER TABLE departments ALTER COLUMN dept_name SET DEFAULT 'General';
ALTER TABLE office_locations ALTER COLUMN is_open SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN priority_level SET DEFAULT 1;
ALTER TABLE employees ALTER COLUMN remote_work_eligibility SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE office_locations ALTER COLUMN location_name SET DEFAULT 'Main HQ';
INSERT INTO office_locations (location_name, floor_level, building_code, street_address, zip_code, is_open, last_renovation_date) VALUES ('HQ', 1, 'B01', '123 Main St', '10001', TRUE, '2020-01-01');
INSERT INTO departments (dept_name, budget, head_of_dept, internal_code, is_cost_center, region) VALUES ('Engineering', 500000.00, 'John Doe', 'ENG01', TRUE, 'North');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, employment_status, job_title, remote_work_eligibility) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2023-05-15', 85000, 'Active', 'Senior Engineer', TRUE);
INSERT INTO projects (project_name, start_date, deadline, status, progress_percentage, priority_score, client_name, contract_value, is_active) VALUES ('Migration Alpha', '2024-01-01', '2024-12-31', 'In Progress', 10, 5, 'Acme Corp', 150000.00, TRUE);