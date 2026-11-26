DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO manager_role;
GRANT SELECT ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_total INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_notes TEXT;

INSERT INTO departments (name, location, budget_code) VALUES ('Engineering', 'New York', 1001);
INSERT INTO departments (name, location, budget_code) VALUES ('Marketing', 'London', 1002);
INSERT INTO departments (name, location, budget_code) VALUES ('Finance', 'Tokyo', 1003);
INSERT INTO departments (name, location, budget_code) VALUES ('Human Resources', 'Berlin', 1004);
INSERT INTO departments (name, location, budget_code) VALUES ('Operations', 'Paris', 1005);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'j.doe@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'j.smith@company.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'a.brown@company.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Wilson', 'b.wilson@company.com', 3, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'c.davis@company.com', 4, 65000);

INSERT INTO projects (project_name, manager_id, priority_level) VALUES ('Alpha Deployment', 1, 1);
INSERT INTO projects (project_name, manager_id, priority_level) VALUES ('Beta Market Research', 3, 2);
INSERT INTO projects (project_name, manager_id, priority_level) VALUES ('Gamma Audit', 4, 1);

INSERT INTO project_tasks (project_id, assigned_to, task_description, status, estimated_hours) VALUES (1, 1, 'Setup CI/CD', 'In Progress', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_description, status, estimated_hours) VALUES (1, 2, 'Refactor Auth Module', 'Pending', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_description, status, estimated_hours) VALUES (2, 3, 'Create Landing Page', 'Completed', 15);
INSERT INTO project_tasks (project_id, assigned_to, task_description, status, estimated_hours) VALUES (3, 4, 'Annual Financial Report', 'In Progress', 60);

ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN auditor_id INTEGER;
ALTER TABLE projects ADD COLUMN milestone_date_1 DATE;
ALTER TABLE projects ADD COLUMN milestone_date_2 DATE;
ALTER TABLE projects ADD COLUMN milestone_date_3 DATE;
ALTER TABLE employees ADD COLUMN skill_level INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN;

UPDATE employees SET skill_level = 5 WHERE employee_id = 1;
UPDATE employees SET skill_level = 4 WHERE employee_id = 2;
UPDATE employees SET skill_level = 3 WHERE employee_id = 3;
UPDATE employees SET skill_level = 5 WHERE employee_id = 4;
UPDATE employees SET skill_level = 2 WHERE employee_id = 5;

UPDATE projects SET budget_total = 50000 WHERE project_id = 1;
UPDATE projects SET budget_total = 25000 WHERE project_id = 2;
UPDATE projects SET budget_total = 100000 WHERE project_id = 3;

UPDATE project_tasks SET review_status = 'Pending' WHERE status = 'In Progress';
UPDATE project_tasks SET review_status = 'Approved' WHERE status = 'Completed';

ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE departments RENAME COLUMN name TO dept_name;