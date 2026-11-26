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
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    performance_score INTEGER,
    office_location VARCHAR(100)
);

CREATE TABLE employee_roles (
    role_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    access_level INTEGER,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed, actual_hours, notes) ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;

INSERT INTO departments (department_name, budget, manager_id) VALUES ('Engineering', 5000000, 1);
INSERT INTO departments (department_name, budget, manager_id) VALUES ('Human Resources', 1000000, 2);
INSERT INTO departments (department_name, budget, manager_id) VALUES ('Marketing', 2500000, 3);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, performance_score) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 9);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, performance_score) VALUES ('Bob', 'Jones', 'bob@company.com', 2, '2019-05-20', 70000, 8);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, performance_score) VALUES ('Charlie', 'Brown', 'charlie@company.com', 3, '2021-03-10', 80000, 7);

INSERT INTO projects (project_name, start_date, end_date, budget_allocated, status, priority_level) VALUES ('Alpha', '2023-01-01', '2023-12-31', 100000, 'Active', 1);
INSERT INTO projects (project_name, start_date, end_date, budget_allocated, status, priority_level) VALUES ('Beta', '2023-06-01', '2024-06-01', 200000, 'Planning', 2);

INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours, due_date, complexity_score) VALUES (1, 1, 'Architecting backend', 40, '2023-02-01', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours, due_date, complexity_score) VALUES (1, 1, 'Refactoring core modules', 80, '2023-03-01', 8);

ALTER TABLE employees ALTER COLUMN office_location SET DEFAULT 'Headquarters';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE project_tasks ALTER COLUMN priority_label SET DEFAULT 'Normal';

INSERT INTO employee_roles (employee_id, role_name, access_level) VALUES (1, 'Lead Engineer', 10);
INSERT INTO employee_roles (employee_id, role_name, access_level) VALUES (2, 'HR Specialist', 5);
INSERT INTO employee_roles (employee_id, role_name, access_level) VALUES (3, 'Marketing Lead', 7);

ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(512);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;