DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO analyst;
GRANT SELECT ON employees TO analyst;
GRANT SELECT ON projects TO analyst;
GRANT SELECT ON project_tasks TO analyst;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN division_code TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN has_parking BOOLEAN DEFAULT FALSE;

INSERT INTO departments (name, budget, location, division_code, floor_number) VALUES ('Engineering', 5000000.00, 'Building A', 'ENG-01', 2);
INSERT INTO departments (name, budget, location, division_code, floor_number) VALUES ('Sales', 2000000.00, 'Building B', 'SLS-01', 1);
INSERT INTO employees (first_name, last_name, email, department_id, salary, role) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000.00, 'Lead');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, 75000.00, 'Manager');
INSERT INTO projects (name, manager_id, status, client_name, priority_level) VALUES ('Project Alpha', 1, 'in-progress', 'Client A', 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (1, 'Initial Analysis', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (1, 'Database Design', 1, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (1, 'UI Prototyping', 1, 3);
INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (1, 'API Documentation', 1, 4);

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);

ALTER TABLE projects ADD COLUMN project_type TEXT DEFAULT 'internal';
ALTER TABLE projects ADD COLUMN owner_department INTEGER REFERENCES departments(id);
ALTER TABLE employees ADD COLUMN seniority_years INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN primary_skill TEXT;
ALTER TABLE employees ADD COLUMN secondary_skill TEXT;
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN role_in_project TEXT;
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN working_timezone TEXT DEFAULT 'UTC';
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;