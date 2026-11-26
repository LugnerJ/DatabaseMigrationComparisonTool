DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    rank_level INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(20) DEFAULT 'OPEN',
    due_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES tasks(task_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated NUMERIC(5, 2)
);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', 1, '2020-01-15', 85000.00, 2);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', 1, '2021-03-22', 92000.00, 3);
INSERT INTO employees VALUES (103, 'Robert', 'Brown', 'r.brown@company.com', 2, '2019-11-10', 70000.00, 1);
INSERT INTO tasks VALUES (1, 'Database Migration', 'Migrate DB to PG 16', 5, 'IN_PROGRESS', '2024-12-31 23:59:59');
INSERT INTO tasks VALUES (2, 'API Refactoring', 'Clean up endpoints', 4, 'OPEN', '2025-01-15 12:00:00');
INSERT INTO project_assignments VALUES (1, 101, 1, CURRENT_TIMESTAMP, 40.0);
INSERT INTO project_assignments VALUES (2, 102, 2, CURRENT_TIMESTAMP, 20.0);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN certification_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE tasks ADD COLUMN actual_hours NUMERIC(6, 2);
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN archieved BOOLEAN DEFAULT FALSE;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE dept_id = 3;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(50),
    target_table VARCHAR(50),
    changed_by VARCHAR(50),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (event_name, target_table, changed_by) VALUES ('INITIAL_SETUP', 'ALL', 'SYSTEM_ADMIN');
INSERT INTO audit_log (event_name, target_table, changed_by) VALUES ('USER_ROLE_CONFIG', 'ROLES', 'SYSTEM_ADMIN');
INSERT INTO audit_log (event_name, target_table, changed_by) VALUES ('TABLE_EXPANSION', 'EMPLOYEES', 'SYSTEM_ADMIN');
INSERT INTO audit_log (event_name, target_table, changed_by) VALUES ('TABLE_EXPANSION', 'DEPARTMENTS', 'SYSTEM_ADMIN');
INSERT INTO audit_log (event_name, target_table, changed_by) VALUES ('TABLE_EXPANSION', 'TASKS', 'SYSTEM_ADMIN');
INSERT INTO audit_log (event_name, target_table, changed_by) VALUES ('TABLE_EXPANSION', 'PROJECT_ASSIGNMENTS', 'SYSTEM_ADMIN');
INSERT INTO audit_log (event_name, target_table, changed_by) VALUES ('PERMISSION_REFRESH', 'PUBLIC', 'SYSTEM_ADMIN');
INSERT INTO audit_log (event_name, target_table, changed_by) VALUES ('DATA_SEEDING', 'DEPARTMENTS', 'SYSTEM_ADMIN');
INSERT INTO audit_log (event_name, target_table, changed_by) VALUES ('DATA_SEEDING', 'EMPLOYEES', 'SYSTEM_ADMIN');
INSERT INTO audit_log (event_name, target_table, changed_by) VALUES ('DATA_SEEDING', 'TASKS', 'SYSTEM_ADMIN');
INSERT INTO audit_log (event_name, target_table, changed_by) VALUES ('DATA_SEEDING', 'ASSIGNMENTS', 'SYSTEM_ADMIN');
INSERT INTO audit_log (event_name, target_table, changed_by) VALUES ('MIGRATION_COMPLETE', 'DATABASE', 'SYSTEM_ADMIN');