DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(200),
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    department_id INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 72000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 65000.00);

INSERT INTO departments (department_id, department_name, location, manager_id) VALUES (101, 'Engineering', 'Building A', 1);
INSERT INTO departments (department_id, department_name, location, manager_id) VALUES (102, 'Marketing', 'Building B', 2);

INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status, department_id) VALUES (1, 'Data Warehouse Migration', '2023-01-01', '2024-01-01', 500000.00, 'active', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status, department_id) VALUES (2, 'Q1 Campaign', '2023-02-01', '2023-06-01', 150000.00, 'planned', 102);

INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (1, 1, 1, 'Lead Developer');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (2, 1, 3, 'Backend Engineer');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (3, 2, 2, 'Marketing Lead');

INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (1, 1, 'Design Schema', 1, 40);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (2, 1, 'Data Ingestion', 2, 80);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (3, 2, 'Ad Campaign Setup', 1, 20);

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN hours_worked INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(100);

UPDATE employees SET middle_name = 'Ann' WHERE employee_id = 1;
UPDATE projects SET progress_percentage = 50 WHERE project_id = 1;
UPDATE project_tasks SET due_date = '2023-12-31' WHERE task_id = 1;
UPDATE departments SET budget_limit = 1000000.00 WHERE department_id = 101;
UPDATE project_members SET hours_worked = 120 WHERE member_id = 1;
UPDATE employees SET emergency_contact_name = 'Jane Doe' WHERE employee_id = 1;
UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE project_tasks SET created_by_user = 'admin' WHERE task_id = 1;
UPDATE departments SET region_code = 'US-E' WHERE department_id = 101;
UPDATE employees SET certification_status = 'Certified' WHERE employee_id = 1;

INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, due_date, created_by_user) VALUES (4, 1, 'Security Review', 1, 30, '2023-11-15', 'admin');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, due_date, created_by_user) VALUES (5, 2, 'Content Creation', 2, 50, '2023-05-15', 'admin');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, due_date, created_by_user) VALUES (6, 1, 'Final UAT', 1, 20, '2023-12-01', 'admin');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, due_date, created_by_user) VALUES (7, 2, 'Social Media Blast', 3, 10, '2023-06-01', 'admin');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, due_date, created_by_user) VALUES (8, 1, 'Infrastructure Scale-up', 2, 40, '2023-10-01', 'admin');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, due_date, created_by_user) VALUES (9, 1, 'Load Testing', 1, 60, '2023-11-01', 'admin');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, due_date, created_by_user) VALUES (10, 2, 'Media Buying', 1, 20, '2023-04-01', 'admin');