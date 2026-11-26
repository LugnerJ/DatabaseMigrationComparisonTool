DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(15, 2),
    job_title TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name TEXT NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    description TEXT
);

CREATE TABLE employee_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role TEXT,
    hours_allocated INTEGER,
    start_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority TEXT,
    estimated_hours INTEGER,
    status TEXT
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_entry TEXT,
    log_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_logs TO project_manager;

GRANT SELECT ON departments TO project_analyst;
GRANT SELECT ON employees TO project_analyst;
GRANT SELECT ON projects TO project_analyst;
GRANT SELECT ON project_milestones TO project_analyst;
GRANT SELECT ON employee_assignments TO project_analyst;
GRANT SELECT ON project_tasks TO project_analyst;
GRANT SELECT ON project_logs TO project_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building E', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 2, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Charlie', 'Davis', 'charlie@company.com', 1, 'DevOps Engineer');

ALTER TABLE projects ADD COLUMN version_code TEXT;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE departments ADD COLUMN manager_name TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN opening_time TIME;
ALTER TABLE departments ADD COLUMN closing_time TIME;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_log_date ON project_logs(log_date);
CREATE INDEX idx_assignment_project ON employee_assignments(project_id);
CREATE INDEX idx_milestone_project ON project_milestones(project_id);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_emp_lastname ON employees(last_name);
CREATE INDEX idx_proj_priority ON projects(priority);
CREATE INDEX idx_log_author ON project_logs(author_id);
CREATE INDEX idx_assignment_emp ON employee_assignments(employee_id);
CREATE INDEX idx_milestone_due ON project_milestones(due_date);
CREATE INDEX idx_proj_title ON projects(title);
CREATE INDEX idx_task_name ON project_tasks(task_name);
CREATE INDEX idx_dept_location ON departments(location);
CREATE INDEX idx_emp_job ON employees(job_title);
CREATE INDEX idx_proj_enddate ON projects(end_date);