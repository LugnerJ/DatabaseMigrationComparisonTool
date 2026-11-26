DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 2500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Sales', 'Chicago', 3000000);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (1, 'John', 'Doe', 'john@example.com', '2020-01-10', 1, 90000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (2, 'Jane', 'Smith', 'jane@example.com', '2019-05-15', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (3, 'Bob', 'Johnson', 'bob@example.com', '2021-03-20', 2, 75000);

INSERT INTO projects (proj_id, proj_name, start_date, end_date, priority, manager_id, status) VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 1, 1, 'In Progress');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, priority, manager_id, status) VALUES (2, 'Cloud Transition', '2023-06-01', '2024-06-01', 2, 2, 'Planning');

INSERT INTO project_tasks (task_id, proj_id, task_name, description, estimated_hours, actual_hours, assigned_to, due_date) VALUES (1, 1, 'Schema Design', 'Create tables', 40, 35, 1, '2023-02-01');
INSERT INTO project_tasks (task_id, proj_id, task_name, description, estimated_hours, actual_hours, assigned_to, due_date) VALUES (2, 1, 'Data Migration', 'Migrate data', 80, 20, 2, '2023-03-01');
INSERT INTO project_tasks (task_id, proj_id, task_name, description, estimated_hours, actual_hours, assigned_to, due_date) VALUES (3, 2, 'IAM Setup', 'Configure roles', 20, 0, 1, '2023-07-01');

INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_name, allocation_percentage, start_date, end_date) VALUES (1, 1, 1, 'Lead', 100, '2023-01-01', '2023-12-31');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_name, allocation_percentage, start_date, end_date) VALUES (2, 1, 2, 'Developer', 50, '2023-01-01', '2023-12-31');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_name, allocation_percentage, start_date, end_date) VALUES (3, 2, 2, 'Lead', 50, '2023-06-01', '2024-06-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN cost_center INTEGER;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(15, 2);
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 0;
ALTER TABLE departments RENAME COLUMN dept_name TO department_name;
ALTER TABLE projects RENAME COLUMN proj_name TO project_name;
ALTER TABLE employees RENAME COLUMN first_name TO given_name;
ALTER TABLE employees RENAME COLUMN last_name TO family_name;
ALTER TABLE project_tasks RENAME COLUMN task_name TO task_title;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE project_tasks ADD COLUMN created_by_emp_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN establishment_year INTEGER;
ALTER TABLE projects ADD COLUMN external_ref_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_logged NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN is_headquarters BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(30);
ALTER TABLE departments ADD COLUMN region_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_compliance_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_category VARCHAR(50)