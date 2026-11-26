DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(100),
    assignment_date DATE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('HR', 'Chicago', 150000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob.j@company.com', 2, 75000);

INSERT INTO projects (project_name, priority_level, manager_id) VALUES ('Database Migration', 1, 1);
INSERT INTO projects (project_name, priority_level, manager_id) VALUES ('Cloud Integration', 2, 2);

INSERT INTO tasks (project_id, assigned_to, task_description) VALUES (1, 1, 'Setup PostgreSQL schemas');
INSERT INTO tasks (project_id, assigned_to, task_description) VALUES (1, 2, 'Optimize migration queries');
INSERT INTO tasks (project_id, assigned_to, task_description) VALUES (2, 3, 'Initial API design');

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial setup completed successfully.', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Reviewing indexing strategy.', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'API documentation pending.', 3);

INSERT INTO audit_logs (table_name, operation_type, actor_id) VALUES ('tasks', 'INSERT', 1);
INSERT INTO audit_logs (table_name, operation_type, actor_id) VALUES ('projects', 'INSERT', 2);
INSERT INTO audit_logs (table_name, operation_type, actor_id) VALUES ('employees', 'INSERT', 1);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Marketing Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status_tag VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN skill_level VARCHAR(30);
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE projects SET status_tag = 'ACTIVE' WHERE id = 1;
UPDATE projects SET status_tag = 'PLANNING' WHERE id = 2;
UPDATE tasks SET severity_level = 5 WHERE id = 1;
UPDATE departments SET internal_code = 'ENG-01' WHERE id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE id = 3;
UPDATE employees SET active_flag = TRUE WHERE id > 0;
UPDATE projects SET estimated_hours = 120 WHERE id = 1;
UPDATE task_comments SET visibility_mode = 'PUBLIC' WHERE id > 0;
UPDATE project_assignments SET skill_level = 'SENIOR' WHERE id = 1;
UPDATE departments SET site_manager_id = 1 WHERE id = 1;

-- Final consistency check or dummy operations
SELECT count(*) FROM employees WHERE salary > 50000;
SELECT project_name FROM projects WHERE priority_level = 1;
SELECT task_description FROM tasks WHERE is_completed = FALSE;
SELECT count(*) FROM task_comments;
SELECT DISTINCT department_name FROM departments;
SELECT * FROM employees ORDER BY last_name ASC;
SELECT count(*) FROM project_assignments WHERE skill_level = 'SENIOR';
SELECT sum(salary) FROM employees;
SELECT count(*) FROM audit_logs;
SELECT * FROM tasks WHERE due_date IS NULL;