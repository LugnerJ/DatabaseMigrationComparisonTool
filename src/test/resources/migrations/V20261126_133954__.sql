DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INT,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    due_date DATE,
    hours_estimated INT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_performed VARCHAR(100)
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Chicago', 300000);

INSERT INTO employees (dept_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, 'Lead Developer');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000, 'DevOps Engineer');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 70000, 'Marketing Manager');

INSERT INTO projects (name, description, status, priority) VALUES ('Alpha', 'Core System Upgrade', 'Active', 1);
INSERT INTO projects (name, description, status, priority) VALUES ('Beta', 'Market Expansion', 'Planned', 2);

INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, emp_id, role) VALUES (2, 3, 'Lead');

INSERT INTO project_tasks (project_id, assigned_to, task_name, status, hours_estimated) VALUES (1, 1, 'Refactor DB', 'In Progress', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, hours_estimated) VALUES (1, 2, 'Update Pipeline', 'Pending', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, hours_estimated) VALUES (2, 3, 'Draft Campaign', 'Planned', 60);

INSERT INTO audit_logs (table_name, operation, user_performed) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation, user_performed) VALUES ('projects', 'INSERT', 'admin');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INT DEFAULT 0;
ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'Junior Staff';
ALTER TABLE audit_logs ALTER COLUMN operation SET DEFAULT 'UNKNOWN';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Remote';
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Backlog';

INSERT INTO audit_logs (table_name, operation, user_performed) VALUES ('schema_migration', 'ALTER', 'admin');
INSERT INTO audit_logs (table_name, operation, user_performed) VALUES ('schema_migration', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation, user_performed) VALUES ('schema_migration', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation, user_performed) VALUES ('schema_migration', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation, user_performed) VALUES ('schema_migration', 'INSERT', 'admin');

UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Lead Developer';
UPDATE projects SET progress_percentage = 10 WHERE status = 'Active';
UPDATE project_tasks SET priority_level = 'High' WHERE hours_estimated > 30;
UPDATE departments SET manager_email = 'ceo@company.com' WHERE name = 'Engineering';
UPDATE project_members SET hours_allocated = 100 WHERE role = 'Lead';
UPDATE employees SET is_active = FALSE WHERE email = 'old_staff@company.com';
UPDATE projects SET description = 'Full Core System Upgrade' WHERE name = 'Alpha';
UPDATE project_tasks SET status = 'Completed' WHERE task_name = 'Refactor DB';
UPDATE audit_logs SET user_performed = 'admin_user' WHERE user_performed = 'admin';
UPDATE departments SET budget = budget * 1.1 WHERE location = 'New York';