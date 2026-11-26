DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS data_entry_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours DECIMAL(10, 2),
    description TEXT
);

CREATE TABLE time_entries (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_id INTEGER REFERENCES tasks(id),
    entry_date DATE NOT NULL,
    hours_worked DECIMAL(5, 2) NOT NULL,
    notes TEXT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role VARCHAR(100)
);

CREATE USER data_entry_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO data_entry_user;
GRANT SELECT, INSERT, UPDATE ON employees TO data_entry_user;
GRANT SELECT, INSERT, UPDATE ON projects TO data_entry_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO data_entry_user;
GRANT SELECT, INSERT, UPDATE ON time_entries TO data_entry_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO data_entry_user;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON time_entries TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SAL', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2023-01-15', 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, '2023-02-20', 'DevOps Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('Robert', 'Brown', 'robert.brown@example.com', 2, '2022-11-05', 'HR Manager');

INSERT INTO projects (name, start_date, department_id, status) VALUES ('Database Migration', '2024-01-01', 1, 'active');
INSERT INTO projects (name, start_date, department_id, status) VALUES ('Cloud Infrastructure', '2024-03-15', 1, 'planned');

INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 20.5);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Data Import', 2, 15.0);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Kubernetes Setup', 1, 40.0);

INSERT INTO time_entries (employee_id, task_id, entry_date, hours_worked) VALUES (1, 1, '2024-01-10', 8.0);
INSERT INTO time_entries (employee_id, task_id, entry_date, hours_worked) VALUES (1, 1, '2024-01-11', 7.5);
INSERT INTO time_entries (employee_id, task_id, entry_date, hours_worked) VALUES (2, 2, '2024-01-12', 4.0);

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Support');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 2, 'Lead DevOps');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN assigned_to_employee_id INTEGER REFERENCES employees(id);
ALTER TABLE time_entries ADD COLUMN approved BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN deadline DATE;
ALTER TABLE time_entries ADD COLUMN location_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate DECIMAL(15, 2);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE time_entries ADD COLUMN work_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN weekly_allocation DECIMAL(5, 2);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN salary DECIMAL(15, 2);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_cost DECIMAL(12, 2);
ALTER TABLE time_entries ADD COLUMN verified_by_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE time_entries ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE tasks ADD COLUMN milestone_date DATE;
ALTER TABLE time_entries ADD COLUMN submission_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE time_entries ADD COLUMN overtime_hours DECIMAL(5, 2);
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE departments ADD COLUMN overhead_cost DECIMAL(12, 2);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sub_project_id INTEGER;
ALTER TABLE time_entries ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_per_week INTEGER;