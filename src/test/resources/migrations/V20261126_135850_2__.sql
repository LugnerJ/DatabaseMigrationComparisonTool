DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS dev_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    PRIMARY KEY (employee_id, project_id)
);
CREATE ROLE manager_role;
CREATE ROLE dev_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO dev_user;
GRANT SELECT ON employees TO dev_user;
GRANT SELECT ON projects TO dev_user;
GRANT SELECT, INSERT ON tasks TO dev_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 90000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-10', 85000);
INSERT INTO projects (title, start_date, end_date, status, manager_id) VALUES ('Alpha Project', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (1, 'Design Database', 1, 2, '2023-06-01');
INSERT INTO tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (1, 'API Development', 2, 2, '2023-07-01');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Started schema design', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Completed tables', 2);
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Manager');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Developer');
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
UPDATE employees SET salary = salary * 1.05 WHERE salary < 88000;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE tasks SET priority = 3 WHERE priority = 2;
DELETE FROM task_comments WHERE comment_text IS NULL;
INSERT INTO departments (name, budget, location) VALUES ('Operations', 300000.00, 'New York');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2022-05-20', 70000);
INSERT INTO tasks (project_id, task_name, priority, assigned_to, due_date, estimated_hours) VALUES (1, 'Documentation', 3, 2, '2023-08-01', 20);
INSERT INTO task_comments (task_id, comment_text, author_id, is_public) VALUES (2, 'Reviewing requirements', 2, TRUE);
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 1, 'Support');
GRANT SELECT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
REVOKE ALL ON TABLE task_comments FROM dev_user;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_hours INTEGER DEFAULT 0;
UPDATE employees SET phone_number = '555-0101' WHERE first_name = 'Alice';
UPDATE employees SET phone_number = '555-0102' WHERE first_name = 'Bob';
UPDATE projects SET budget_limit = 50000.00 WHERE title = 'Alpha Project';
UPDATE tasks SET dependency_id = 1 WHERE task_name = 'API Development';
UPDATE project_assignments SET work_hours = 40 WHERE employee_id = 1;
UPDATE project_assignments SET work_hours = 120 WHERE employee_id = 2;
INSERT INTO departments (name, budget, location, region) VALUES ('Sales', 400000.00, 'Chicago', 'Midwest');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, phone_number) VALUES (2, 'Diana', 'Prince', 'diana@company.com', '2021-08-12', 95000, '555-0103');
INSERT INTO projects (title, start_date, end_date, status, manager_id, budget_limit) VALUES ('Beta Project', '2024-01-01', '2024-06-30', 'Planned', 1, 75000.00);
INSERT INTO tasks (project_id, task_name, priority, assigned_to, due_date, estimated_hours, dependency_id) VALUES (2, 'Market Research', 1, 3, '2024-02-01', 50, NULL);
INSERT INTO project_assignments (employee_id, project_id, role_description, work_hours) VALUES (3, 2, 'Coordinator', 20);
ALTER TABLE employees ADD COLUMN office_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_score FLOAT;
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
UPDATE employees SET office_code = 'NY-01' WHERE department_id = 1;
UPDATE employees SET office_code = 'CH-02' WHERE department_id = 2;
UPDATE projects SET priority_score = 9.5 WHERE title = 'Alpha Project';
UPDATE projects SET priority_score = 8.2 WHERE title = 'Beta Project';
UPDATE tasks SET complexity_level = 'High' WHERE priority = 1;
UPDATE tasks SET complexity_level = 'Medium' WHERE priority = 2;
UPDATE task_comments SET edit_count = 1 WHERE is_public = TRUE;
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, phone_number, office_code) VALUES (1, 'Evan', 'Wright', 'evan@company.com', '2023-11-01', 72000, '555-0104', 'NY-01');
INSERT INTO projects (title, start_date, end_date, status, manager_id, budget_limit, priority_score) VALUES ('Gamma Project', '2024-03-01', '2024-09-01', 'Planned', 2, 60000.00, 7.5);
INSERT INTO tasks (project_id, task_name, priority, assigned_to, due_date, estimated_hours, dependency_id, complexity_level) VALUES (3, 'Infrastructure Setup', 1, 4, '2024-04-01', 100, NULL, 'High');
INSERT INTO task_comments (task_id, comment_text, author_id, is_public, edit_count) VALUES (3, 'Initial setup', 4, FALSE, 0);
INSERT INTO project_assignments (employee_id, project_id, role_description, work_hours) VALUES (4, 3, 'Infrastructure Engineer', 10);
ALTER TABLE departments ADD COLUMN iso_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20) DEFAULT 'Pending';
UPDATE departments SET iso_code = 'US-NY' WHERE location = 'New York';
UPDATE departments SET iso_code = 'US-IL' WHERE location = 'Chicago';
UPDATE projects SET client_name = 'Acme Corp' WHERE title = 'Alpha Project';
UPDATE projects SET client_name = 'Globex' WHERE title = 'Beta Project';
UPDATE tasks SET milestone_marker = TRUE WHERE complexity_level = 'High';
UPDATE project_assignments SET approval_status = 'Approved' WHERE work_hours > 30;
INSERT INTO departments (name, budget, location, region, iso_code) VALUES ('Support', 150000.00, 'Austin', 'South', 'US-TX');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, phone_number, office_code) VALUES (4, 'Fiona', 'Gallagher', 'fiona@company.com', '2024-01-10', 65000, '555-0105', 'TX-01');
INSERT INTO projects (title, start_date, end_date, status, manager_id, budget_limit, priority_score, client_name) VALUES ('Delta Project', '2024-05-01', '2024-11-01', 'Planned', 3, 40000.00, 6.0, 'Soylent Corp');
INSERT INTO tasks (project_id, task_name, priority, assigned_to, due_date, estimated_hours, dependency_id, complexity_level, milestone_marker) VALUES (4, 'Documentation Review', 2, 5, '2024-06-01', 30, NULL, 'Medium', FALSE);
INSERT INTO task_comments (task_id, comment_text, author_id, is_public, edit_count) VALUES (4, 'Document reviewed by support', 5, TRUE, 0);
INSERT INTO project_assignments (employee_id, project_id, role_description, work_hours, approval_status) VALUES (5, 4, 'Consultant', 5, 'Approved')