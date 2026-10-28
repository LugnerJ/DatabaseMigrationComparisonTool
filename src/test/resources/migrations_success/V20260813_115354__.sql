DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) DEFAULT 'Main Office',
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INT REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'Planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    priority INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    comment_body TEXT,
    author_name VARCHAR(50),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT INSERT ON tasks TO developer_role;
GRANT INSERT ON task_comments TO developer_role;
GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('John', 'Doe', 'john@example.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Jane', 'Smith', 'jane@example.com', 1);
INSERT INTO projects (project_name, start_date, status) VALUES ('Cloud Migration', '2023-01-01', 'Active');
INSERT INTO projects (project_name, start_date, status) VALUES ('App Redesign', '2023-06-01', 'Planned');
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Setup VPC', 'Configure network infrastructure', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Database Schema', 'Define tables and indexes', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Design Mockups', 'Create UI prototypes', 2);
INSERT INTO task_comments (task_id, comment_body, author_name) VALUES (1, 'VPC initialized', 'John Doe');
INSERT INTO task_comments (task_id, comment_body, author_name) VALUES (1, 'Adding subnets', 'John Doe');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 2, 'Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE tasks ADD COLUMN assigned_emp_id INT;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN status VARCHAR(20) DEFAULT 'Open';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;

UPDATE departments SET internal_code = 'ENG01' WHERE dept_name = 'Engineering';
UPDATE departments SET internal_code = 'MKT01' WHERE dept_name = 'Marketing';
UPDATE employees SET phone_number = '555-0101' WHERE email = 'john@example.com';
UPDATE employees SET phone_number = '555-0102' WHERE email = 'jane@example.com';
UPDATE projects SET manager_id = 1 WHERE project_name = 'Cloud Migration';
UPDATE tasks SET assigned_emp_id = 2 WHERE title = 'Database Schema';
UPDATE tasks SET status = 'In Progress' WHERE task_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 1;

COMMIT;

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action VARCHAR(20),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_logs (table_name, action) VALUES ('departments', 'CREATE');
INSERT INTO audit_logs (table_name, action) VALUES ('employees', 'CREATE');
INSERT INTO audit_logs (table_name, action) VALUES ('projects', 'CREATE');
INSERT INTO audit_logs (table_name, action) VALUES ('tasks', 'CREATE');
INSERT INTO audit_logs (table_name, action) VALUES ('task_comments', 'CREATE');
INSERT INTO audit_logs (table_name, action) VALUES ('project_assignments', 'CREATE');

COMMIT;