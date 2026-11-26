DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary NUMERIC(12, 2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT, UPDATE(completed) ON tasks TO staff_user;
GRANT SELECT ON projects TO staff_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Sales', 'Building C', 250000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice.smith@company.com', 1, 85000.00, '2020-01-15', TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob.jones@company.com', 1, 75000.00, '2021-03-10', TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie.brown@company.com', 2, 60000.00, '2022-06-01', TRUE);

INSERT INTO projects VALUES (501, 'Database Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects VALUES (502, 'Cloud Integration', '2023-06-01', '2024-06-01', 2, 'Planning');

INSERT INTO tasks VALUES (1001, 501, 'Schema design', 101, '2023-02-01', TRUE);
INSERT INTO tasks VALUES (1002, 501, 'Data extraction', 102, '2023-03-01', FALSE);
INSERT INTO tasks VALUES (1003, 502, 'Vendor evaluation', 103, '2023-07-01', FALSE);

INSERT INTO project_assignments VALUES (1, 501, 101, 'Lead Developer', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (2, 501, 102, 'Backend Engineer', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (3, 502, 103, 'HR Consultant', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;

UPDATE employees SET middle_name = 'Ann' WHERE employee_id = 101;
UPDATE employees SET middle_name = 'Lee' WHERE employee_id = 102;
UPDATE employees SET middle_name = 'Jo' WHERE employee_id = 103;

UPDATE projects SET version_number = 2 WHERE project_id = 501;
UPDATE tasks SET priority_score = 10 WHERE task_id = 1001;
UPDATE departments SET internal_code = 'ENG01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'HR001' WHERE department_id = 2;
UPDATE departments SET internal_code = 'SAL01' WHERE department_id = 3;

ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';

UPDATE projects SET status = 'Active' WHERE project_id = 501;
UPDATE projects SET status = 'Planning' WHERE project_id = 502;

UPDATE project_assignments SET is_primary_assignment = FALSE WHERE assignment_id = 2;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (action_type, table_name) VALUES ('MIGRATION_START', 'SYSTEM_SETUP');
INSERT INTO audit_log (action_type, table_name) VALUES ('DATA_INITIALIZATION', 'ALL_TABLES');
INSERT INTO audit_log (action_type, table_name) VALUES ('SCHEMA_UPDATE', 'ALL_TABLES');
INSERT INTO audit_log (action_type, table_name) VALUES ('MIGRATION_END', 'SYSTEM_SETUP');