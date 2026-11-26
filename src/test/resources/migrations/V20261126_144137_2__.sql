DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_admin;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    contract_type VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employee_details(emp_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description VARCHAR(100),
    joined_at TIMESTAMP,
    PRIMARY KEY (project_id, emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employee_details TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE(actual_hours, is_completed, notes) ON project_tasks TO developer_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_user_admin;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Human Resources', 'Building C', 150000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building D', 300000);

INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000);
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000);
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 75000);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_level) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 101, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_level) VALUES (502, 'Marketing Web', '2023-02-01', '2023-06-30', 'Planning', 103, 2);

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, estimated_hours, actual_hours, due_date) VALUES (1001, 501, 102, 'Setup Infrastructure', 40, 35, '2023-02-15');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, estimated_hours, actual_hours, due_date) VALUES (1002, 501, 102, 'Database Schema Design', 80, 70, '2023-03-01');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, estimated_hours, actual_hours, due_date) VALUES (1003, 502, 103, 'Social Media Campaign', 120, 0, '2023-05-01');

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employee_details(emp_id);

INSERT INTO project_members (project_id, emp_id, role_description, joined_at) VALUES (501, 101, 'Lead', CURRENT_TIMESTAMP);
INSERT INTO project_members (project_id, emp_id, role_description, joined_at) VALUES (501, 102, 'Developer', CURRENT_TIMESTAMP);

UPDATE employee_details SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 502;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1001;

SELECT count(*) FROM departments;
SELECT count(*) FROM employee_details;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;

DELETE FROM project_tasks WHERE estimated_hours < 10;
DELETE FROM project_members WHERE role_description = 'None';

-- Ensure table constraints are maintained via data verification
SELECT * FROM departments WHERE budget > 200000;
SELECT * FROM employee_details WHERE salary > 80000;
SELECT * FROM projects WHERE priority_level > 1;
SELECT * FROM project_tasks WHERE actual_hours > estimated_hours;