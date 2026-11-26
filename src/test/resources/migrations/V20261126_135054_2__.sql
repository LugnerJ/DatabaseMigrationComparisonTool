DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 500000, 'Building A');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'Marketing', 250000, 'Building B');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (101, 1, 'John', 'Doe', 'jdoe@corp.com', 80000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (102, 1, 'Jane', 'Smith', 'jsmith@corp.com', 85000);
INSERT INTO projects (project_id, dept_id, title, status) VALUES (1, 1, 'Database Migration', 'In Progress');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Refactor Schemas', 1, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Optimize Queries', 2, 20);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
GRANT INSERT, UPDATE, DELETE ON project_tasks TO developer_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager;

INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 101, 'Lead Engineer');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 102, 'Senior Developer');

UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 1 AND (SELECT count(*) FROM project_tasks WHERE project_id = 1 AND is_completed = TRUE) > 0;
UPDATE project_tasks SET priority = priority + 1 WHERE estimated_hours > 30;

INSERT INTO departments (dept_id, name, budget, location) VALUES (3, 'HR', 100000, 'Building C');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (103, 3, 'Alice', 'Brown', 'abrown@corp.com', 60000);
INSERT INTO projects (project_id, dept_id, title, status) VALUES (2, 3, 'Employee Review', 'Pending');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Collect Feedback', 3, 10);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);

UPDATE employees SET seniority_level = 'Senior' WHERE salary > 75000;
UPDATE employees SET seniority_level = 'Junior' WHERE salary <= 75000;
UPDATE departments SET manager_id = 101 WHERE dept_id = 1;

DELETE FROM project_tasks WHERE task_name = 'Placeholder';
DELETE FROM project_members WHERE role = 'Intern';

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) SELECT 1, 'Test Migration', 1, 15;

CREATE TABLE audit_log (id SERIAL PRIMARY KEY, action VARCHAR(255), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_log (action) VALUES ('Migration Completed');

ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE departments RENAME TO company_units;
ALTER TABLE projects RENAME COLUMN title TO project_name;

UPDATE audit_log SET action = 'Renamed tables and columns' WHERE id = 1;
INSERT INTO audit_log (action) VALUES ('Verification pass');

ALTER TABLE staff_members ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE company_units ALTER COLUMN name SET DATA TYPE VARCHAR(300);

-- Final state validation placeholders
SELECT count(*) FROM company_units;
SELECT count(*) FROM staff_members;
SELECT count(*) FROM project_tasks;