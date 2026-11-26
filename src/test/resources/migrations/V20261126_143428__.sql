DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-01', 95000.00, TRUE, 'Lead Engineer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 2, '2021-05-15', 82000.00, TRUE, 'Manager');
INSERT INTO projects VALUES (50, 'Cloud Migration', '2023-01-01', '2023-12-31', 100000.00, 'In Progress', 101);
INSERT INTO project_tasks VALUES (1, 50, 'Setup Infrastructure', 'Provision servers', 1, '2023-02-01 17:00:00', FALSE, 101);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE(is_completed) ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN department_owner INTEGER REFERENCES departments(department_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Building C', 150000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Finance', 'Building D', 300000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Sales', 'Building E', 200000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (103, 'Alice', 'Brown', 'alice.b@corp.com', 3, 70000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (104, 'Bob', 'White', 'bob.w@corp.com', 4, 90000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (105, 'Charlie', 'Green', 'charlie.g@corp.com', 5, 85000.00);
INSERT INTO projects (project_id, name, status, manager_id) VALUES (51, 'Q1 Audit', 'Planning', 104);
INSERT INTO projects (project_id, name, status, manager_id) VALUES (52, 'Sales Campaign', 'Active', 105);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (2, 51, 'Review Ledger', 1);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (3, 52, 'Design Banners', 2);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (4, 50, 'Debug API', 1);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (5, 50, 'Deploy Auth', 2);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (6, 52, 'Ad Campaign', 3);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (7, 51, 'Submit Report', 1);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (8, 51, 'Call Auditors', 2);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (9, 52, 'Email Blast', 1);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (10, 50, 'Integration Test', 1);