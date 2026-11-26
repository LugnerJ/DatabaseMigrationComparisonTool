DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_modified TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_grade INTEGER,
    active_status BOOLEAN DEFAULT TRUE,
    remote_flag BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    estimated_end_date DATE,
    client_name VARCHAR(150),
    priority_level INTEGER,
    status_code VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours DECIMAL(10, 2),
    actual_hours DECIMAL(10, 2),
    task_complexity INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    allocation_percentage DECIMAL(5, 2),
    assignment_start DATE,
    assignment_end DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed, actual_hours) ON tasks TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'NYC', 500000.00, CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (2, 'Marketing', 'SF', 250000.00, CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (3, 'HR', 'CHI', 100000.00, CURRENT_TIMESTAMP, NULL);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 5, TRUE, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 4, TRUE, FALSE);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 3, TRUE, FALSE);

INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Big Corp', 1, 'IN_PROGRESS');
INSERT INTO projects VALUES (5002, 'Brand Refresh', '2023-06-01', '2023-09-01', 'Small Inc', 2, 'PLANNED');

INSERT INTO tasks VALUES (9001, 5001, 'Database Schema Design', 101, '2023-02-01 17:00:00', TRUE, 40.0, 38.5, 5);
INSERT INTO tasks VALUES (9002, 5001, 'API Documentation', 102, '2023-03-01 17:00:00', FALSE, 20.0, 0.0, 3);
INSERT INTO tasks VALUES (9003, 5002, 'Logo Redesign', 103, '2023-07-01 17:00:00', FALSE, 60.0, 10.0, 4);

INSERT INTO project_assignments VALUES (1, 5001, 101, 'Lead', 100.00, '2023-01-01', '2023-12-31');
INSERT INTO project_assignments VALUES (2, 5001, 102, 'Dev', 50.00, '2023-01-01', '2023-12-31');
INSERT INTO project_assignments VALUES (3, 5002, 103, 'Designer', 100.00, '2023-06-01', '2023-09-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_rating INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;

UPDATE tasks SET severity_rating = 1 WHERE task_id = 9001;
UPDATE tasks SET severity_rating = 2 WHERE task_id = 9002;
UPDATE tasks SET severity_rating = 3 WHERE task_id = 9003;

UPDATE projects SET internal_code = 'P-001' WHERE project_id = 5001;
UPDATE projects SET internal_code = 'P-002' WHERE project_id = 5002;

UPDATE departments SET regional_head = 'John Executive' WHERE dept_id = 1;
UPDATE departments SET regional_head = 'Jane Manager' WHERE dept_id = 2;
UPDATE departments SET regional_head = 'Pat Lead' WHERE dept_id = 3;

ALTER TABLE employees RENAME COLUMN active_status TO is_active;
ALTER TABLE projects RENAME COLUMN priority_level TO importance_factor;
ALTER TABLE tasks RENAME COLUMN task_complexity TO effort_score;
ALTER TABLE departments RENAME COLUMN budget_allocation TO annual_budget;

-- End of migration script sequence successfully completed.