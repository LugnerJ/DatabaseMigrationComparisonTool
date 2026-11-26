DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    total_hours_estimated INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_effort INTEGER,
    actual_effort INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    task_category VARCHAR(50)
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_admin;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 95000, TRUE, 9, NULL);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-15', 85000, TRUE, 8, 101);
INSERT INTO projects VALUES (1, 'Migration Project', '2023-01-01', '2023-12-31', 'In Progress', 1, 100000, 500, 'System migration');
INSERT INTO projects VALUES (2, 'Marketing Campaign', '2023-06-01', '2023-09-01', 'Planned', 2, 50000, 200, 'Q3 outreach');
INSERT INTO project_members VALUES (1, 1, 101, 'Lead', '2023-01-01', TRUE);
INSERT INTO project_members VALUES (2, 1, 102, 'Developer', '2023-01-15', FALSE);
INSERT INTO project_tasks VALUES (1, 1, 'Schema Design', 'Create tables', 101, '2023-02-01', 40, 35, TRUE, 'Dev');
INSERT INTO project_tasks VALUES (2, 1, 'Migration Scripting', 'Write SQL', 102, '2023-03-01', 80, 0, FALSE, 'Dev');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE projects SET owner_id = 101 WHERE project_id = 1;
UPDATE projects SET owner_id = 102 WHERE project_id = 2;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 1;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 2;

CREATE TABLE project_logs (
    log_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_entry TEXT,
    created_by INTEGER REFERENCES employees(emp_id),
    entry_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resource_allocations (
    allocation_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    resource_type VARCHAR(50),
    quantity INTEGER,
    start_date DATE,
    end_date DATE
);

INSERT INTO project_logs VALUES (1, 1, 'Initial setup complete', 101, CURRENT_TIMESTAMP);
INSERT INTO resource_allocations VALUES (1, 1, 'Cloud Server', 5, '2023-01-01', '2023-12-31');

GRANT SELECT ON project_logs TO analyst_user;
GRANT SELECT ON resource_allocations TO analyst_user;

ALTER TABLE employees ADD COLUMN office_desk VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_per_week INTEGER;

UPDATE employees SET office_desk = 'A-101' WHERE emp_id = 101;
UPDATE employees SET office_desk = 'A-102' WHERE emp_id = 102;
UPDATE project_tasks SET is_flagged = TRUE WHERE task_id = 1;
UPDATE project_tasks SET is_flagged = FALSE WHERE task_id = 2;
UPDATE departments SET manager_emp_id = 101 WHERE dept_id = 1;
UPDATE departments SET manager_emp_id = 102 WHERE dept_id = 2;
UPDATE projects SET is_confidential = TRUE WHERE project_id = 1;
UPDATE projects SET is_confidential = FALSE WHERE project_id = 2;
UPDATE project_members SET hours_per_week = 40 WHERE member_id = 1;
UPDATE project_members SET hours_per_week = 20 WHERE member_id = 2