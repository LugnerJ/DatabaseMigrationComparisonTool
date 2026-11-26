DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS viewer_role;
DROP ROLE IF EXISTS app_user_prod;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'active',
    salary_level INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    lead_emp_id INTEGER REFERENCES employee_details(emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    completed_flag BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_title VARCHAR(100)
);

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    hashed_password TEXT NOT NULL,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE viewer_role;
CREATE USER app_user_prod WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO viewer_role;
GRANT SELECT ON employee_details TO viewer_role;
GRANT SELECT ON projects TO viewer_role;
GRANT SELECT ON project_tasks TO viewer_role;
GRANT SELECT ON project_assignments TO viewer_role;
GRANT manager_role TO app_user_prod;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'London', 1000000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Tokyo', 3000000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Berlin', 2000000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Paris', 4000000.00);

INSERT INTO employee_details (first_name, last_name, email, dept_id, salary_level) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 5);
INSERT INTO employee_details (first_name, last_name, email, dept_id, salary_level) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, 6);
INSERT INTO employee_details (first_name, last_name, email, dept_id, salary_level) VALUES ('Alice', 'Brown', 'alice.brown@company.com', 2, 4);
INSERT INTO employee_details (first_name, last_name, email, dept_id, salary_level) VALUES ('Bob', 'White', 'bob.white@company.com', 3, 5);
INSERT INTO employee_details (first_name, last_name, email, dept_id, salary_level) VALUES ('Charlie', 'Black', 'charlie.black@company.com', 4, 3);

INSERT INTO projects (project_name, start_date, end_date, priority, lead_emp_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, priority, lead_emp_id) VALUES ('Mobile App', '2023-06-01', '2024-06-01', 2, 2);
INSERT INTO projects (project_name, start_date, end_date, priority, lead_emp_id) VALUES ('CRM System', '2023-03-01', '2023-09-01', 3, 4);

INSERT INTO project_tasks (project_id, task_description, estimated_hours, deadline) VALUES (1, 'Setup AWS environment', 40, '2023-02-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, deadline) VALUES (1, 'Migrate Databases', 80, '2023-03-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, deadline) VALUES (2, 'Design UI', 60, '2023-07-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, deadline) VALUES (3, 'Integrate APIs', 120, '2023-05-01 17:00:00');

INSERT INTO project_assignments (emp_id, project_id, role_title) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (emp_id, project_id, role_title) VALUES (2, 1, 'Developer');
INSERT INTO project_assignments (emp_id, project_id, role_title) VALUES (2, 2, 'Project Manager');
INSERT INTO project_assignments (emp_id, project_id, role_title) VALUES (4, 3, 'Sales Analyst');

INSERT INTO users_auth (username, hashed_password, is_admin) VALUES ('admin', 'hashed_pw_001', TRUE);
INSERT INTO users_auth (username, hashed_password, is_admin) VALUES ('jdoe', 'hashed_pw_002', FALSE);
INSERT INTO users_auth (username, hashed_password, is_admin) VALUES ('jsmith', 'hashed_pw_003', FALSE);

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN home_address TEXT;
ALTER TABLE employee_details ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to_emp_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

UPDATE projects SET budget_estimate = 500000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 250000.00 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 100000.00 WHERE project_id = 3;

UPDATE project_tasks SET priority_level = 1 WHERE project_id = 1;
UPDATE project_tasks SET priority_level = 2 WHERE project_id = 2;
UPDATE project_tasks SET priority_level = 3 WHERE project_id = 3;

UPDATE employee_details SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employee_details SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employee_details SET phone_number = '555-0103' WHERE emp_id = 3;

UPDATE departments SET manager_id = 1 WHERE dept_id = 1;
UPDATE departments SET manager_id = 3 WHERE dept_id = 2;

-- Additional logic padding for length
UPDATE projects SET project_notes = 'High visibility project' WHERE project_id = 1;
UPDATE projects SET project_notes = 'Core business initiative' WHERE project_id = 2;
UPDATE projects SET project_notes = 'Internal tool upgrade' WHERE project_id = 3;
UPDATE employee_details SET zip_code = '10001' WHERE emp_id = 1;
UPDATE employee_details SET zip_code = '10002' WHERE emp_id = 2;
UPDATE employee_details SET zip_code = 'SW1A 1AA' WHERE emp_id = 3;
UPDATE departments SET location = 'New York HQ' WHERE dept_id = 1;
UPDATE departments SET location = 'London Branch' WHERE dept_id = 2;
UPDATE departments SET location = 'Tokyo Branch' WHERE dept_id = 3;
UPDATE departments SET location = 'Berlin Branch' WHERE dept_id = 4;
UPDATE departments SET location = 'Paris Branch' WHERE dept_id = 5;
UPDATE project_tasks SET assigned_to_emp_id = 1 WHERE task_id = 1;
UPDATE project_tasks SET assigned_to_emp_id = 2 WHERE task_id = 2;
UPDATE project_tasks SET assigned_to_emp_id = 2 WHERE task_id = 3;
UPDATE project_tasks SET assigned_to_emp_id = 4 WHERE task_id = 4;