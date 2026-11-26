DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER,
    is_internal BOOLEAN
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status_code VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_milestones TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('Marketing', 200000.00, 'Building B');
INSERT INTO departments (dept_name, budget, location) VALUES ('Finance', 300000.00, 'Building C');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Alice', 'Smith', 'alice.smith@example.com', 1, '2022-01-15', 85000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Bob', 'Johnson', 'bob.johnson@example.com', 1, '2022-02-20', 92000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', 2, '2023-03-10', 75000, 'Active');

INSERT INTO projects (project_name, start_date, end_date, department_id, priority_level, is_internal) VALUES ('Migration Alpha', '2024-01-01', '2024-12-31', 1, 1, TRUE);
INSERT INTO projects (project_name, start_date, end_date, department_id, priority_level, is_internal) VALUES ('Campaign Beta', '2024-02-01', '2024-06-30', 2, 2, FALSE);

INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours, status_code) VALUES (1, 'Database schema design', 1, 40, 35, 'COMP');
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours, status_code) VALUES (1, 'API development', 2, 120, 0, 'INPR');
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours, status_code) VALUES (2, 'Social media assets', 3, 60, 20, 'INPR');

INSERT INTO project_milestones (project_id, milestone_name, target_date, is_completed) VALUES (1, 'Design phase', '2024-03-01', TRUE);
INSERT INTO project_milestones (project_id, milestone_name, target_date, is_completed) VALUES (1, 'Alpha release', '2024-09-01', FALSE);

INSERT INTO project_assignments (task_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (task_id, employee_id, role_name) VALUES (2, 2, 'Backend Dev');
INSERT INTO project_assignments (task_id, employee_id, role_name) VALUES (3, 3, 'Designer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_milestones ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN status_code SET DEFAULT 'PEND';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;

CREATE INDEX idx_employee_department ON employees(department_id);
CREATE INDEX idx_project_department ON projects(department_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_assignment_task ON project_assignments(task_id);
CREATE INDEX idx_assignment_employee ON project_assignments(employee_id);
CREATE INDEX idx_milestone_project ON project_milestones(project_id);
CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_dept_name ON departments(dept_name);