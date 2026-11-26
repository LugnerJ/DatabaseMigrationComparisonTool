DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 250000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Senior Developer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 90000, 'Lead Architect');
INSERT INTO employees VALUES (103, 'Bob', 'Johnson', 'bob.johnson@corp.com', 3, '2019-11-01', 65000, 'Marketing Specialist');

INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 'active', 5);
INSERT INTO projects VALUES (502, 'Brand Overhaul', '2023-06-01', '2023-09-30', 'planned', 3);

INSERT INTO project_members VALUES (1, 501, 101, 'Lead Developer');
INSERT INTO project_members VALUES (2, 501, 102, 'Infrastructure Lead');
INSERT INTO project_members VALUES (3, 502, 103, 'Creative Director');

INSERT INTO project_tasks VALUES (1001, 501, 'Setup Kubernetes Cluster', 101, '2023-02-01', FALSE, 40);
INSERT INTO project_tasks VALUES (1002, 501, 'Database Schema Migration', 102, '2023-02-15', FALSE, 80);
INSERT INTO project_tasks VALUES (1003, 502, 'Develop New Logo', 103, '2023-07-01', FALSE, 20);
INSERT INTO project_tasks VALUES (1004, 501, 'Security Audit', 101, '2023-03-01', FALSE, 30);
INSERT INTO project_tasks VALUES (1005, 501, 'CI/CD Pipeline Configuration', 102, '2023-03-15', FALSE, 60);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

UPDATE projects SET budget_allocation = 150000.00 WHERE project_id = 501;
UPDATE projects SET budget_allocation = 50000.00 WHERE project_id = 502;
UPDATE project_tasks SET priority_score = 10 WHERE task_id = 1001;
UPDATE project_tasks SET priority_score = 9 WHERE task_id = 1002;
UPDATE project_tasks SET priority_score = 5 WHERE task_id = 1003;
UPDATE project_tasks SET priority_score = 8 WHERE task_id = 1004;
UPDATE project_tasks SET priority_score = 7 WHERE task_id = 1005;

INSERT INTO departments VALUES (4, 'Sales', 'Building A', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (104, 'Alice', 'Brown', 'alice.b@corp.com', 4, '2022-05-10', 70000, 'Sales Manager');
UPDATE departments SET manager_id = 104 WHERE department_id = 4;

INSERT INTO project_members VALUES (4, 502, 103, 'Content Coordinator');
INSERT INTO project_tasks VALUES (1006, 502, 'Ad Campaign Setup', 103, '2023-08-01', FALSE, 15);
INSERT INTO project_tasks VALUES (1007, 502, 'Social Media Blast', 103, '2023-08-15', FALSE, 10);

ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE staff_directory RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_directory RENAME COLUMN last_name TO surname;

ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(20);
UPDATE project_tasks SET complexity_level = 'high' WHERE estimated_hours > 50;
UPDATE project_tasks SET complexity_level = 'medium' WHERE estimated_hours <= 50 AND estimated_hours > 20;
UPDATE project_tasks SET complexity_level = 'low' WHERE estimated_hours <= 20;

INSERT INTO projects VALUES (503, 'Internal Audit', '2023-10-01', '2023-10-31', 'planned', 2);
INSERT INTO project_tasks VALUES (1008, 503, 'Inventory Check', 104, '2023-10-15', FALSE, 40);

GRANT ALL PRIVILEGES ON TABLE staff_directory TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_members TO manager_role;
GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM analyst_user;
GRANT SELECT ON staff_directory, projects, project_tasks, project_members, departments TO analyst_user;