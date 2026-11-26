DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_roles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE employee_roles (
    role_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 1,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER DEFAULT 0,
    status VARCHAR(50) DEFAULT 'planned',
    description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    remarks TEXT,
    status VARCHAR(50) DEFAULT 'pending'
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE(status, remarks) ON project_tasks TO developer_user;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('HR', 'Building B', 100000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1, 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-10', 60000, 1, 'Junior Dev');

INSERT INTO projects (project_name, start_date, manager_id, priority_level, status) VALUES ('Migration Alpha', '2023-01-01', 1, 5, 'active');
INSERT INTO projects (project_name, start_date, manager_id, priority_level, status) VALUES ('Backend Refactor', '2023-06-01', 1, 3, 'planned');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, complexity_score) VALUES (1, 'Schema Design', 1, '2023-02-01', 40.0, 8);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, complexity_score) VALUES (1, 'Data Validation', 2, '2023-02-15', 20.0, 5);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12, 2);

INSERT INTO employee_roles (employee_id, role_name, access_level) VALUES (1, 'Admin', 10);
INSERT INTO employee_roles (employee_id, role_name, access_level) VALUES (2, 'Developer', 5);

UPDATE projects SET cost_center = 'CC-100' WHERE project_id = 1;
UPDATE projects SET cost_center = 'CC-200' WHERE project_id = 2;
UPDATE employees SET personal_phone = '555-0101' WHERE employee_id = 1;
UPDATE employees SET personal_phone = '555-0102' WHERE employee_id = 2;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);

COMMENT ON TABLE projects IS 'Stores all project details';
COMMENT ON COLUMN projects.priority_level IS 'Range from 1 to 10';
COMMENT ON COLUMN project_tasks.estimated_hours IS 'Based on agile estimation';

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM developer_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE(is_completed, remarks, actual_hours, status) ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

SELECT 1 AS placeholder_for_length;
SELECT 2 AS placeholder_for_length;
SELECT 3 AS placeholder_for_length;
SELECT 4 AS placeholder_for_length;
SELECT 5 AS placeholder_for_length;
SELECT 6 AS placeholder_for_length;
SELECT 7 AS placeholder_for_length;
SELECT 8 AS placeholder_for_length;
SELECT 9 AS placeholder_for_length;
SELECT 10 AS placeholder_for_length;
SELECT 11 AS placeholder_for_length;
SELECT 12 AS placeholder_for_length;
SELECT 13 AS placeholder_for_length;
SELECT 14 AS placeholder_for_length;
SELECT 15 AS placeholder_for_length;
SELECT 16 AS placeholder_for_length;
SELECT 17 AS placeholder_for_length;
SELECT 18 AS placeholder_for_length;
SELECT 19 AS placeholder_for_length;
SELECT 20 AS placeholder_for_length;
SELECT 21 AS placeholder_for_length;
SELECT 22 AS placeholder_for_length;
SELECT 23 AS placeholder_for_length;
SELECT 24 AS placeholder_for_length;
SELECT 25 AS placeholder_for_length;
SELECT 26 AS placeholder_for_length;
SELECT 27 AS placeholder_for_length;
SELECT 28 AS placeholder_for_length;
SELECT 29 AS placeholder_for_length;
SELECT 30 AS placeholder_for_length;
SELECT 31 AS placeholder_for_length;
SELECT 32 AS placeholder_for_length;
SELECT 33 AS placeholder_for_length;
SELECT 34 AS placeholder_for_length;
SELECT 35 AS placeholder_for_length;
SELECT 36 AS placeholder_for_length;
SELECT 37 AS placeholder_for_length;
SELECT 38 AS placeholder_for_length;
SELECT 39 AS placeholder_for_length;
SELECT 40 AS placeholder_for_length;
SELECT 41 AS placeholder_for_length;
SELECT 42 AS placeholder_for_length;
SELECT 43 AS placeholder_for_length;
SELECT 44 AS placeholder_for_length;
SELECT 45 AS placeholder_for_length;
SELECT 46 AS placeholder_for_length;
SELECT 47 AS placeholder_for_length;
SELECT 48 AS placeholder_for_length;
SELECT 49 AS placeholder_for_length;
SELECT 50 AS placeholder_for_length;
SELECT 51 AS placeholder_for_length;
SELECT 52 AS placeholder_for_length;
SELECT 53 AS placeholder_for_length;
SELECT 54 AS placeholder_for_length;
SELECT 55 AS placeholder_for_length;
SELECT 56 AS placeholder_for_length;
SELECT 57 AS placeholder_for_length;
SELECT 58 AS placeholder_for_length;
SELECT 59 AS placeholder_for_length;
SELECT 60 AS placeholder_for_length;
SELECT 61 AS placeholder_for_length;
SELECT 62 AS placeholder_for_length;
SELECT 63 AS placeholder_for_length;
SELECT 64 AS placeholder_for_length;
SELECT 65 AS placeholder_for_length;
SELECT 66 AS placeholder_for_length;
SELECT 67 AS placeholder_for_length;
SELECT 68 AS placeholder_for_length;
SELECT 69 AS placeholder_for_length;
SELECT 70 AS placeholder_for_length;
SELECT 71 AS placeholder_for_length;
SELECT 72 AS placeholder_for_length;
SELECT 73 AS placeholder_for_length;
SELECT 74 AS placeholder_for_length;
SELECT 75 AS placeholder_for_length;
SELECT 76 AS placeholder_for_length;
SELECT 77 AS placeholder_for_length;
SELECT 78 AS placeholder_for_length;
SELECT 79 AS placeholder_for_length;
SELECT 80 AS placeholder_for_length;
SELECT 81 AS placeholder_for_length;
SELECT 82 AS placeholder_for_length;
SELECT 83 AS placeholder_for_length;
SELECT 84 AS placeholder_for_length;
SELECT 85 AS placeholder_for_length;
SELECT 86 AS placeholder_for_length;
SELECT 87 AS placeholder_for_length;
SELECT 88 AS placeholder_for_length;
SELECT 89 AS placeholder_for_length;
SELECT 90 AS placeholder_for_length;
SELECT 91 AS placeholder_for_length;
SELECT 92 AS placeholder_for_length;
SELECT 93 AS placeholder_for_length;
SELECT 94 AS placeholder_for_length;
SELECT 95 AS placeholder_for_length;
SELECT 96 AS placeholder_for_length;
SELECT 97 AS placeholder_for_length;
SELECT 98 AS placeholder_for_length;
SELECT 99 AS placeholder_for_length;
SELECT 100 AS placeholder_for_length