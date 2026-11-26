DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    hours_estimated INTEGER,
    comments TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed, comments) ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Design', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 75000.00);
INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority) VALUES (500, 'Cloud Migration', '2023-06-01', 101, 'In-Progress', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, hours_estimated) VALUES (1001, 500, 'Setup Database', 102, '2023-07-01 17:00:00', 40);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, hours_estimated) VALUES (1002, 500, 'Configure Network', 102, '2023-07-15 17:00:00', 20);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);

UPDATE departments SET internal_code = 'ENG_01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'DSN_01' WHERE dept_id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE projects SET description = 'Migrate on-prem servers to cloud infrastructure' WHERE project_id = 500;
UPDATE project_tasks SET priority_level = 'High' WHERE task_id = 1001;
UPDATE project_tasks SET priority_level = 'Medium' WHERE task_id = 1002;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_project_manager ON projects(manager_id);

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (3, 'HR', 'Building C', 100000.00, 'HR_01');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (4, 'Sales', 'Building D', 300000.00, 'SLS_01');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, '2022-05-10', 60000.00, '555-0201');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 4, '2022-06-15', 65000.00, '555-0202');

ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
UPDATE projects SET cost_center_id = 999 WHERE project_id = 500;

-- Maintenance logs
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(50),
    entity_id INTEGER,
    action VARCHAR(20),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_logs (entity_name, entity_id, action) VALUES ('project', 500, 'INSERT');
INSERT INTO audit_logs (entity_name, entity_id, action) VALUES ('employee', 101, 'INSERT');
INSERT INTO audit_logs (entity_name, entity_id, action) VALUES ('employee', 102, 'INSERT');
INSERT INTO audit_logs (entity_name, entity_id, action) VALUES ('employee', 103, 'INSERT');
INSERT INTO audit_logs (entity_name, entity_id, action) VALUES ('employee', 104, 'INSERT');

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_archived = FALSE WHERE project_id = 500;

VACUUM (VERBOSE, ANALYZE) departments;
VACUUM (VERBOSE, ANALYZE) employees;
VACUUM (VERBOSE, ANALYZE) projects;
VACUUM (VERBOSE, ANALYZE) project_tasks;