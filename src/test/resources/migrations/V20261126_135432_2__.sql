DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS viewer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE viewer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    dept_id INT REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    assigned_to INT REFERENCES employees(employee_id),
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON employees TO viewer_role;
GRANT SELECT ON departments TO viewer_role;
GRANT SELECT ON projects TO viewer_role;
GRANT SELECT ON project_members TO viewer_role;
GRANT SELECT ON project_tasks TO viewer_role;
GRANT manager_role TO app_user;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 82000.00);
INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (dept_name, location) VALUES ('Human Resources', 'Building B');
INSERT INTO projects (project_name, budget, dept_id) VALUES ('Infrastructure Upgrade', 500000.00, 1);
INSERT INTO projects (project_name, budget, dept_id) VALUES ('Recruitment Drive', 25000.00, 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Server Migrations', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Screening Applicants', 2);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 2, 'Recruiter');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN owner_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INT;
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);

INSERT INTO employees (first_name, last_name, email, salary, phone_number, office_room) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 95000.00, '555-0101', '101');
INSERT INTO employees (first_name, last_name, email, salary, phone_number, office_room) VALUES ('Bob', 'White', 'bob.white@example.com', 60000.00, '555-0102', '102');
INSERT INTO departments (dept_name, location, budget_code, region_code) VALUES ('Sales', 'Building C', 'SLS-001', 'US-WEST');
INSERT INTO departments (dept_name, location, budget_code, region_code) VALUES ('Marketing', 'Building C', 'MKT-001', 'US-WEST');
INSERT INTO projects (project_name, budget, dept_id, description, priority_level, owner_email) VALUES ('Q4 Campaign', 150000.00, 4, 'Annual Marketing Campaign', 5, 'marketing@example.com');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, difficulty_score) VALUES (3, 'Ad Placement', 4, 40, 8);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, difficulty_score) VALUES (3, 'Copywriting', 3, 20, 5);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, 1, 'Consultant');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, 2, 'Coordinator');

UPDATE employees SET salary = salary * 1.05 WHERE is_active = TRUE;
UPDATE projects SET status = 'active' WHERE budget > 100000;
UPDATE project_tasks SET difficulty_score = 10 WHERE difficulty_score IS NULL;
UPDATE departments SET region_code = 'US-EAST' WHERE location LIKE 'Building A';

DELETE FROM project_tasks WHERE priority < 1;
DELETE FROM project_members WHERE role_name = 'Intern';
DELETE FROM employees WHERE salary < 30000;

SELECT * FROM employees;
SELECT * FROM departments;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM project_members;