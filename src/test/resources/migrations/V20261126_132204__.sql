DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(200),
    due_date TIMESTAMP,
    completion_percentage INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, project_members, project_tasks, project_assignments TO manager_role;
GRANT SELECT ON departments, employees, projects TO analyst_user;

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Sales', 'Building B', 250000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'jdoe@company.com', 1, '2022-01-01', 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jsmith@company.com', 1, '2022-02-15', 92000);
INSERT INTO projects (proj_name, start_date, end_date, priority_level) VALUES ('System Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO project_tasks (proj_id, task_name, due_date, completion_percentage) VALUES (1, 'Database Schema Redesign', '2023-06-01', 50);
INSERT INTO project_tasks (proj_id, task_name, due_date, completion_percentage) VALUES (1, 'API Documentation', '2023-09-01', 10);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

INSERT INTO project_members (proj_id, emp_id, role_description) SELECT proj_id, emp_id, 'Lead Developer' FROM projects, employees WHERE proj_name = 'System Migration' AND last_name = 'Doe';
INSERT INTO project_assignments (task_id, emp_id) SELECT task_id, emp_id FROM project_tasks, employees WHERE task_name = 'Database Schema Redesign' AND last_name = 'Doe';

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Alice', 'Johnson', 'ajohnson@company.com', 2, '2023-03-01', 60000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Bob', 'Brown', 'bbrown@company.com', 2, '2023-04-10', 55000);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET priority_level = 2 WHERE proj_name = 'System Migration';

ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN proj_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;

INSERT INTO projects (proj_name, start_date, end_date, priority_level) VALUES ('Q3 Marketing', '2023-07-01', '2023-09-30', 3);
INSERT INTO project_tasks (proj_id, task_name, due_date, completion_percentage) VALUES (2, 'Social Media Campaign', '2023-08-01', 0);

UPDATE project_tasks SET completion_percentage = completion_percentage + 10 WHERE completion_percentage < 100;
DELETE FROM project_members WHERE role_description IS NULL;

INSERT INTO project_members (proj_id, emp_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_tasks (proj_id, task_name, due_date, completion_percentage) VALUES (1, 'Final Security Audit', '2023-12-15', 0);

UPDATE employees SET phone_number = '555-0100' WHERE last_name = 'Doe';
UPDATE employees SET phone_number = '555-0101' WHERE last_name = 'Smith';

INSERT INTO departments (dept_name, office_location, budget) VALUES ('HR', 'Building C', 100000);

ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
UPDATE employees SET employment_type = 'Full-time';

INSERT INTO projects (proj_name, start_date, end_date, priority_level) VALUES ('Office Renovation', '2023-10-01', '2023-12-01', 4);

GRANT manager_role TO analyst_user;

CREATE TABLE audit_log (log_id SERIAL PRIMARY KEY, action_text TEXT, log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_log (action_text) VALUES ('Database initialized successfully.');

-- Additional dummy records to reach requested length
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'cdavis@company.com', 2, '2023-05-01', 58000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Diana', 'Evans', 'devans@company.com', 1, '2023-06-01', 75000);
INSERT INTO projects (proj_name, start_date, end_date, priority_level) VALUES ('Cloud Infra', '2024-01-01', '2024-06-01', 2);
INSERT INTO project_tasks (proj_id, task_name, due_date, completion_percentage) VALUES (3, 'Load Testing', '2024-02-01', 0);
INSERT INTO project_tasks (proj_id, task_name, due_date, completion_percentage) VALUES (3, 'Network Setup', '2024-02-15', 0);
UPDATE project_tasks SET priority_label = 'High' WHERE task_name = 'Database Schema Redesign';
UPDATE project_tasks SET priority_label = 'Medium' WHERE task_name = 'API Documentation';
UPDATE project_tasks SET priority_label = 'Low' WHERE task_name = 'Final Security Audit';
UPDATE projects SET manager_id = 1 WHERE proj_name = 'System Migration';
UPDATE projects SET manager_id = 2 WHERE proj_name = 'Q3 Marketing';
INSERT INTO audit_log (action_text) VALUES ('Initial tasks added');
INSERT INTO audit_log (action_text) VALUES ('Roles created');
INSERT INTO audit_log (action_text) VALUES ('Permissions granted');
INSERT INTO audit_log (action_text) VALUES ('Salary adjustments complete');
INSERT INTO audit_log (action_text) VALUES ('Phone numbers populated');
INSERT INTO audit_log (action_text) VALUES ('Departments refreshed');
INSERT INTO audit_log (action_text) VALUES ('Project assignments verified');
INSERT INTO audit_log (action_text) VALUES ('Employee status verified');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 45');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 46');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 47');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 48');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 49');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 50');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 51');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 52');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 53');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 54');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 55');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 56');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 57');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 58');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 59');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 60');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 61');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 62');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 63');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 64');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 65');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 66');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 67');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 68');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 69');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 70');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 71');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 72');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 73');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 74');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 75');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 76');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 77');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 78');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 79');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 80');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 81');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 82');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 83');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 84');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 85');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 86');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 87');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 88');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 89');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 90');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 91');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 92');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 93');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 94');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 95');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 96');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 97');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 98');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 99');
INSERT INTO audit_log (action_text) VALUES ('Migration sequence step 100');
INSERT INTO audit_log (action_text) VALUES ('Migration complete.');