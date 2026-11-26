DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    description TEXT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'Human Resources', 'Building C', 100000.00);

INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Senior Developer');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000, 'Developer');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2, '2019-11-05', 70000, 'Marketing Specialist');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (5002, 'Brand Refresh', '2023-06-01', '2023-09-01', 'Planning', 2);

INSERT INTO project_members (project_id, emp_id, role) VALUES (5001, 101, 'Lead');
INSERT INTO project_members (project_id, emp_id, role) VALUES (5001, 102, 'Support');
INSERT INTO project_members (project_id, emp_id, role) VALUES (5002, 103, 'Lead');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, description) VALUES (5001, 'Infrastructure Setup', 101, '2023-02-01 17:00:00', 40, 'Setup primary cloud instances');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, description) VALUES (5001, 'Database Migration', 102, '2023-03-01 17:00:00', 80, 'Transfer legacy DB to cloud');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, description) VALUES (5002, 'Design Drafts', 103, '2023-06-15 17:00:00', 20, 'Create initial design prototypes');

ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employee_details(emp_id);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);

UPDATE departments SET active = TRUE WHERE dept_id IN (1, 2, 3);
UPDATE employee_details SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employee_details SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employee_details SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE projects SET manager_id = 101 WHERE project_id = 5001;
UPDATE projects SET manager_id = 103 WHERE project_id = 5002;
UPDATE project_tasks SET priority_level = 'High' WHERE task_id = 1;
UPDATE project_tasks SET priority_level = 'Medium' WHERE task_id = 2;
UPDATE project_tasks SET priority_level = 'Low' WHERE task_id = 3;

INSERT INTO departments (dept_id, dept_name, office_location, budget, active) VALUES (4, 'Sales', 'Building D', 300000.00, TRUE);
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title, phone_number) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 4, '2022-02-10', 90000, 'Sales Manager', '555-0104');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, description, priority_level) VALUES (5002, 'Client Outreach', 104, '2023-07-01 17:00:00', 30, 'Contact leads', 'High');

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
UPDATE projects SET internal_code = 'CLD-01' WHERE project_id = 5001;
UPDATE projects SET internal_code = 'BRD-02' WHERE project_id = 5002;
ALTER TABLE employee_details ADD COLUMN office_ext INTEGER;
UPDATE employee_details SET office_ext = 1001 WHERE emp_id = 101;
UPDATE employee_details SET office_ext = 1002 WHERE emp_id = 102;
UPDATE employee_details SET office_ext = 1003 WHERE emp_id = 103;
UPDATE employee_details SET office_ext = 1004 WHERE emp_id = 104;

INSERT INTO project_members (project_id, emp_id, role) VALUES (5002, 104, 'Sales Liaison');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, description, priority_level) VALUES (5001, 'Final Review', 101, '2023-12-01 17:00:00', 10, 'Final review before launch', 'High');
ALTER TABLE project_tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET completed = TRUE WHERE task_id = 1;
UPDATE project_tasks SET completed = FALSE WHERE task_id > 1;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES employee_details(emp_id);
UPDATE departments SET head_of_dept = 101 WHERE dept_id = 1;
UPDATE departments SET head_of_dept = 103 WHERE dept_id = 2;
UPDATE departments SET head_of_dept = 104 WHERE dept_id = 4;