DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice;
DROP ROLE IF EXISTS bob;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE project_logs (
    log_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    log_date TIMESTAMP,
    message TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

GRANT manager_role TO alice;
GRANT developer_role TO bob;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000.00, TRUE);
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 2, '2021-03-22', 75000.00, TRUE);
INSERT INTO projects VALUES (101, 'Database Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects VALUES (102, 'UI Refactor', '2023-06-01', '2023-12-01', 2);
INSERT INTO project_tasks VALUES (1001, 101, 'Setup Tables', 1, 'In Progress', 20);
INSERT INTO project_tasks VALUES (1002, 101, 'Migration Scripts', 2, 'Pending', 40);
INSERT INTO project_tasks VALUES (1003, 102, 'Component Library', 1, 'Completed', 100);
INSERT INTO project_assignments VALUES (5001, 1, 101, 'Lead');
INSERT INTO project_assignments VALUES (5002, 2, 102, 'Designer');
INSERT INTO project_logs VALUES (9001, 1001, CURRENT_TIMESTAMP, 'Table structures defined.');
INSERT INTO project_logs VALUES (9002, 1003, CURRENT_TIMESTAMP, 'Component library styles committed.');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DATA TYPE NUMERIC(14, 2);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN task_description SET DATA TYPE VARCHAR(1000);
ALTER TABLE project_logs ALTER COLUMN message SET DATA TYPE VARCHAR(2000);
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE project_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hours_spent INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN status_report_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_logs ADD COLUMN created_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);