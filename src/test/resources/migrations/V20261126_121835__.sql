DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS report_viewer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title TEXT,
    performance_rating INTEGER,
    office_phone TEXT,
    emergency_contact TEXT,
    address_line_1 TEXT,
    city TEXT,
    zip_code TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT,
    allocated_hours INTEGER,
    actual_hours INTEGER,
    cost_center TEXT,
    project_code TEXT UNIQUE,
    is_internal BOOLEAN
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_title TEXT NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    notes TEXT,
    task_type TEXT,
    milestone_name TEXT,
    dependency_task_id INTEGER,
    last_modified TIMESTAMP WITH TIME ZONE
);
CREATE TABLE time_entries (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_id INTEGER REFERENCES tasks(id),
    entry_date DATE NOT NULL,
    duration_minutes INTEGER,
    description TEXT,
    approved_by INTEGER REFERENCES employees(id),
    is_billable BOOLEAN,
    rate_applied NUMERIC(10, 2),
    work_location TEXT,
    submission_status TEXT,
    sync_id UUID
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_primary BOOLEAN,
    manager_approval_date TIMESTAMP,
    comments TEXT,
    skill_tags TEXT[],
    access_level TEXT,
    is_remote_permitted BOOLEAN
);
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE report_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON time_entries TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT ON time_entries TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000.00, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000.00, 'Developer');
INSERT INTO projects (project_name, project_code, status, allocated_hours) VALUES ('Migration Project', 'PROJ-001', 'active', 1000);
INSERT INTO projects (project_name, project_code, status, allocated_hours) VALUES ('Security Audit', 'PROJ-002', 'planned', 200);
INSERT INTO tasks (project_id, task_title, due_date, complexity_score) VALUES (1, 'Database Schema Design', '2023-12-01', 5);
INSERT INTO tasks (project_id, task_title, due_date, complexity_score) VALUES (1, 'API Implementation', '2023-12-15', 8);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead Architect', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 2, 'Backend Developer', 50);
INSERT INTO time_entries (employee_id, task_id, entry_date, duration_minutes) VALUES (1, 1, '2023-11-01', 480);
INSERT INTO time_entries (employee_id, task_id, entry_date, duration_minutes) VALUES (2, 1, '2023-11-01', 400);