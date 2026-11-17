DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS dev_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES employees(employee_id),
    budget_limit INTEGER,
    priority_level INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    priority VARCHAR(20)
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO dev_user;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A', CURRENT_TIMESTAMP, 101);
INSERT INTO departments VALUES (2, 'Marketing', 200000.00, 'Building B', CURRENT_TIMESTAMP, 102);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 1, 95000, 'active');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-05-15', 2, 85000, 'active');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2022-02-20', 1, 75000, 'active');

INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 100000, 1, TRUE);
INSERT INTO projects VALUES (5002, 'Rebrand', '2023-06-01', '2023-12-01', 102, 50000, 2, TRUE);

INSERT INTO project_members VALUES (9001, 5001, 101, 'Lead', '2023-01-01');
INSERT INTO project_members VALUES (9002, 5001, 103, 'Developer', '2023-01-15');
INSERT INTO project_members VALUES (9003, 5002, 102, 'Manager', '2023-06-01');

INSERT INTO project_tasks VALUES (7001, 5001, 'Provision infrastructure', 103, '2023-03-01', 40, 35, 100, 'High');
INSERT INTO project_tasks VALUES (7002, 5001, 'Deploy API', 103, '2023-04-01', 60, 0, 20, 'Medium');
INSERT INTO project_tasks VALUES (7003, 5002, 'Design new logo', 102, '2023-07-01', 20, 15, 80, 'High');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN backup_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_by_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_text TEXT;

-- Validation and cleanup dummy updates to ensure table stability
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE projects SET client_name = 'Global Corp' WHERE project_id = 5001;
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 7001;

-- Creating indexes to improve performance of complex queries
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_emp ON project_tasks(assigned_to);
CREATE INDEX idx_proj_owner ON projects(owner_id);
CREATE INDEX idx_member_emp ON project_members(employee_id);
CREATE INDEX idx_member_proj ON project_members(project_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_dept_manager ON departments(manager_id);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_projects_active ON projects(is_active);

-- Final check on structure via dummy data update
UPDATE departments SET budget = budget * 1.05 WHERE department_id = 1;
UPDATE employees SET salary = salary + 1000 WHERE department_id = 1;
UPDATE project_tasks SET actual_hours = actual_hours + 1 WHERE task_id = 7002;

-- Empty statements to ensure completion
SELECT 1;
SELECT 2;
SELECT 3;
SELECT 4;
SELECT 5;
SELECT 6;
SELECT 7;
SELECT 8;
SELECT 9;
SELECT 10;