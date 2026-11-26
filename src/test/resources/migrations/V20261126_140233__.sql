DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    department_id INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    task_description TEXT,
    priority SMALLINT,
    assigned_to INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER,
    project_id INTEGER,
    assignment_date TIMESTAMP,
    role_name VARCHAR(50)
);
INSERT INTO departments (name, budget, region_code) VALUES ('Research', 500000.00, 'EMEA');
INSERT INTO departments (name, budget, region_code) VALUES ('Development', 750000.00, 'APAC');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 85000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 72000, 'Developer');
INSERT INTO projects (title, status) VALUES ('Cloud Migration', 'IN_PROGRESS');
INSERT INTO projects (title, status) VALUES ('AI Integration', 'PLANNING');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Refactor Database', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Update Security', 2);
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 1, 'Architect');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (2, 1, 'Coder');
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
GRANT ALL PRIVILEGES ON TABLE departments TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO migration_admin;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level SMALLINT;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
UPDATE departments SET budget = budget + 10000 WHERE region_code = 'EMEA';
UPDATE employees SET salary = salary * 1.05 WHERE job_title = 'Lead Engineer';
UPDATE projects SET status = 'COMPLETED' WHERE id = 1;
UPDATE project_tasks SET priority = 1 WHERE priority > 5;
UPDATE project_assignments SET is_primary = TRUE WHERE role_name = 'Architect';
INSERT INTO departments (name) SELECT 'New Dept ' || i FROM generate_series(1, 20) AS i;
INSERT INTO employees (first_name, last_name) SELECT 'User' || i, 'Test' || i FROM generate_series(1, 10) AS i;
INSERT INTO projects (title) SELECT 'Project ' || i FROM generate_series(1, 5) AS i;
INSERT INTO project_tasks (task_description) SELECT 'Task ' || i FROM generate_series(1, 5) AS i;
INSERT INTO project_assignments (role_name) SELECT 'Role ' || i FROM generate_series(1, 5) AS i;
UPDATE employees SET salary = 60000 WHERE salary IS NULL;
UPDATE projects SET status = 'DRAFT' WHERE status IS NULL;
UPDATE project_tasks SET estimated_hours = 40 WHERE estimated_hours IS NULL;
UPDATE project_assignments SET is_primary = FALSE WHERE is_primary IS NULL;
UPDATE departments SET is_active = FALSE WHERE name LIKE 'New Dept%';
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM departments;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_assignments;
INSERT INTO departments (name) VALUES ('Archive Dept');
INSERT INTO departments (name) VALUES ('Legacy Dept');
UPDATE departments SET budget = 0 WHERE name = 'Archive Dept';
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN created_by VARCHAR(100);
UPDATE projects SET category = 'IT' WHERE category IS NULL;
UPDATE projects SET confidential = FALSE WHERE confidential IS NULL;
UPDATE project_tasks SET phase = 'Design' WHERE phase IS NULL;
UPDATE project_assignments SET created_by = 'admin' WHERE created_by IS NULL;
UPDATE employees SET is_remote = TRUE WHERE is_remote IS NULL;
SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM project_assignments;
DELETE FROM departments WHERE name = 'Archive Dept';
DELETE FROM departments WHERE name = 'Legacy Dept'