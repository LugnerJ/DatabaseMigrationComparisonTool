DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code VARCHAR(50),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(20),
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id),
    budget_allocation NUMERIC(15, 2),
    project_type VARCHAR(50),
    client_name VARCHAR(255)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    deadline DATE,
    completion_percentage INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    is_milestone BOOLEAN,
    complexity_score INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    hours_allocated NUMERIC(8, 2),
    start_date DATE,
    end_date DATE,
    assignment_status VARCHAR(50)
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app_user;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

INSERT INTO departments (name, location, budget_code, established_date, notes) VALUES 
('Engineering', 'Building A', 'ENG-001', '2020-01-01', 'Software Development Team'),
('HR', 'Building B', 'HR-002', '2019-05-15', 'Human Resources'),
('Sales', 'Building C', 'SAL-003', '2021-03-10', 'Sales and Marketing');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES 
('John', 'Doe', 'john.doe@example.com', '2020-02-01', 85000, 1, 'Senior Engineer'),
('Jane', 'Smith', 'jane.smith@example.com', '2020-06-15', 92000, 1, 'Lead Architect'),
('Alice', 'Johnson', 'alice.j@example.com', '2021-04-20', 60000, 2, 'Recruiter');

INSERT INTO projects (project_name, start_date, end_date, priority_level, status, manager_id, budget_allocation) VALUES 
('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress', 2, 500000.00),
('Internal Portal', '2023-03-01', '2023-09-01', 2, 'Planning', 1, 150000.00);

INSERT INTO project_tasks (project_id, task_description, deadline, completion_percentage, assigned_to, is_milestone) VALUES 
(1, 'Database Schema Design', '2023-03-31', 100, 1, TRUE),
(1, 'API Development', '2023-06-30', 50, 1, FALSE),
(2, 'Frontend Mockups', '2023-04-15', 20, 2, FALSE);

INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated, start_date) VALUES 
(1, 1, 'Lead Developer', 120, '2023-01-01'),
(2, 1, 'Project Manager', 80, '2023-01-01'),
(1, 2, 'Backend Lead', 40, '2023-03-01');

ALTER TABLE employees ALTER COLUMN office_phone SET DEFAULT 'N/A';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN assignment_status SET DEFAULT 'Active';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN is_manager SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN is_milestone SET DEFAULT FALSE;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_assign ON project_tasks(assigned_to);
CREATE INDEX idx_assign_emp ON project_assignments(employee_id);
CREATE INDEX idx_assign_proj ON project_assignments(project_id);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);