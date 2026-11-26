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
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE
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
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, NOW(), NOW());
INSERT INTO departments VALUES (2, 'Design', 'Building B', 250000.00, NOW(), NOW());

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, 85000.00, '2020-01-15', TRUE, 'Software Engineer', '555-0101');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 2, 75000.00, '2021-03-22', TRUE, 'UI Designer', '555-0102');

INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 'Migrating on-prem servers to cloud');
INSERT INTO projects VALUES (502, 'Brand Refresh', '2023-06-01', '2023-09-01', 'Planned', 2, 'Updating company logo and assets');

INSERT INTO tasks VALUES (1001, 501, 'Database Schema Design', 101, '2023-02-01', 40.0, 35.0, TRUE);
INSERT INTO tasks VALUES (1002, 501, 'API Implementation', 101, '2023-03-01', 80.0, 70.0, FALSE);
INSERT INTO tasks VALUES (1003, 502, 'Logo Concept Art', 102, '2023-06-15', 20.0, 15.0, TRUE);

INSERT INTO project_assignments VALUES (1, 501, 101, 'Lead Developer', '2023-01-01');
INSERT INTO project_assignments VALUES (2, 502, 102, 'Lead Designer', '2023-06-01');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INTEGER;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'DSN-01' WHERE dept_id = 2;

UPDATE employees SET middle_name = 'Alan' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'Marie' WHERE emp_id = 102;

UPDATE projects SET budget_estimate = 100000.00 WHERE project_id = 501;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 502;

UPDATE tasks SET severity_level = 'High' WHERE task_id = 1001;
UPDATE tasks SET severity_level = 'Medium' WHERE task_id = 1002;
UPDATE tasks SET severity_level = 'Low' WHERE task_id = 1003;

UPDATE project_assignments SET capacity_percentage = 100 WHERE assignment_id = 1;
UPDATE project_assignments SET capacity_percentage = 80 WHERE assignment_id = 2;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(50)
);

INSERT INTO audit_log (action_type, table_name, user_name) VALUES ('MIGRATION_EXEC', 'ALL', 'admin');
INSERT INTO audit_log (action_type, table_name, user_name) VALUES ('DATA_INSERT', 'departments', 'admin');
INSERT INTO audit_log (action_type, table_name, user_name) VALUES ('DATA_INSERT', 'employees', 'admin');
INSERT INTO audit_log (action_type, table_name, user_name) VALUES ('DATA_UPDATE', 'projects', 'admin');

-- End of migration script sequence;