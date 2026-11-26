DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    hours_allocated INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    username VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON tasks TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;
GRANT SELECT ON audit_logs TO auditor_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 90000, 'Lead Developer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1, 85000, 'Software Engineer');
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', '2019-06-10', 2, 75000, 'Marketing Specialist');
INSERT INTO employees VALUES (104, 'Bob', 'Johnson', 'bob.johnson@corp.com', '2022-08-01', 3, 65000, 'HR Coordinator');

INSERT INTO projects VALUES (501, 'Data Migration', '2023-01-01', '2023-12-31', 'Active', 101);
INSERT INTO projects VALUES (502, 'Brand Refresh', '2023-02-01', '2023-06-01', 'Planning', 103);
INSERT INTO projects VALUES (503, 'Office Relocation', '2023-09-01', '2024-01-01', 'Planning', 104);

INSERT INTO tasks VALUES (1001, 501, 'Analyze legacy schema', 1, '2023-02-15 17:00:00', 101);
INSERT INTO tasks VALUES (1002, 501, 'Create mapping tables', 2, '2023-03-01 17:00:00', 102);
INSERT INTO tasks VALUES (1003, 502, 'Design new logos', 1, '2023-03-15 17:00:00', 103);

INSERT INTO project_assignments VALUES (1, 101, 501, 'Architect', 40);
INSERT INTO project_assignments VALUES (2, 102, 501, 'Developer', 40);
INSERT INTO project_assignments VALUES (3, 103, 502, 'Designer', 30);

INSERT INTO audit_logs (action_type, table_name, username) VALUES ('INSERT', 'departments', 'admin');
INSERT INTO audit_logs (action_type, table_name, username) VALUES ('INSERT', 'employees', 'admin');
INSERT INTO audit_logs (action_type, table_name, username) VALUES ('INSERT', 'projects', 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE dept_id = 3;

UPDATE projects SET priority_level = 1 WHERE project_id = 501;
UPDATE projects SET priority_level = 2 WHERE project_id = 502;
UPDATE projects SET priority_level = 3 WHERE project_id = 503;

UPDATE tasks SET estimated_hours = 20 WHERE task_id = 1001;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1002;
UPDATE tasks SET estimated_hours = 15 WHERE task_id = 1003;

ALTER TABLE employees RENAME COLUMN job_title TO designation;
ALTER TABLE projects RENAME COLUMN status TO current_state;
ALTER TABLE tasks RENAME COLUMN task_description TO summary;

ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;

INSERT INTO audit_logs (action_type, table_name, username) VALUES ('UPDATE', 'employees', 'admin');
INSERT INTO audit_logs (action_type, table_name, username) VALUES ('UPDATE', 'projects', 'admin');
INSERT INTO audit_logs (action_type, table_name, username) VALUES ('UPDATE', 'tasks', 'admin');
INSERT INTO audit_logs (action_type, table_name, username) VALUES ('UPDATE', 'departments', 'admin');

COMMENT ON TABLE employees IS 'Table storing core staff data';
COMMENT ON TABLE departments IS 'Organizational units within the firm';
COMMENT ON TABLE projects IS 'Active or planned company initiatives';
COMMENT ON TABLE tasks IS 'Individual work items linked to projects';
COMMENT ON TABLE project_assignments IS 'Mapping of employees to their project duties';

SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM departments;
SELECT * FROM tasks;
SELECT * FROM project_assignments;
SELECT * FROM audit_logs;