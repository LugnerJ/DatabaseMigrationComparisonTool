DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS junior_dev;
DROP USER IF EXISTS alice_admin;
DROP USER IF EXISTS bob_manager;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    comments TEXT
);

CREATE ROLE manager_role;
CREATE ROLE junior_dev;

CREATE USER alice_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO junior_dev;

GRANT manager_role TO bob_manager;
GRANT junior_dev TO alice_admin;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('John', 'Doe', 'john@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Jane', 'Smith', 'jane@company.com', '2021-03-22', 92000, 1);
INSERT INTO projects (title, description, start_date, deadline, manager_id) VALUES ('Cloud Migration', 'Migrate to AWS', '2023-06-01', '2024-06-01', 1);
INSERT INTO projects (title, description, start_date, deadline, manager_id) VALUES ('Mobile App', 'Launch V1', '2023-09-01', '2024-03-01', 2);
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to) VALUES (1, 'Refactor DB', 'In Progress', 1, 1);
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to) VALUES (1, 'Setup API', 'Pending', 2, 2);
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to) VALUES (2, 'Design UX', 'Completed', 1, 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Backlog';

INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (1, 'Optimize Queries', 'Backlog', 1, 1, 20);
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (2, 'Integration', 'Backlog', 2, 2, 40);
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (1, 'Unit Testing', 'Backlog', 1, 1, 15);
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (2, 'QA Phase', 'Backlog', 3, 2, 30);
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (1, 'Security Audit', 'Backlog', 1, 1, 50);

ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE employees SET salary = salary + 5000 WHERE salary < 90000;
UPDATE project_tasks SET status = 'In Progress' WHERE priority = 1 AND status = 'Backlog';
UPDATE projects SET progress_percentage = 25 WHERE is_active = TRUE;
UPDATE departments SET budget = budget * 1.1 WHERE name = 'Engineering';
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;

CREATE TABLE audit_log (id SERIAL PRIMARY KEY, action VARCHAR(255), occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_log (action) VALUES ('Initialization completed');
INSERT INTO audit_log (action) VALUES ('Tables created');
INSERT INTO audit_log (action) VALUES ('Roles assigned');
INSERT INTO audit_log (action) VALUES ('Initial data seeded');
INSERT INTO audit_log (action) VALUES ('Schema modifications applied');
INSERT INTO audit_log (action) VALUES ('Security policies updated');
INSERT INTO audit_log (action) VALUES ('Final synchronization performed');
INSERT INTO audit_log (action) VALUES ('Migration scripts finished');