DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    priority INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_name VARCHAR(50),
    record_id INTEGER,
    performed_by VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO application_manager;

GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 85000, 1, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', '2019-03-22', 92000, 1, TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie.b@corp.com', '2021-06-10', 75000, 2, TRUE);

INSERT INTO projects VALUES (1, 'Database Migration', '2023-01-01', '2024-01-01', 101, 'active');
INSERT INTO projects VALUES (2, 'Cloud Transition', '2023-05-01', '2024-05-01', 102, 'planned');

INSERT INTO project_members VALUES (1, 1, 101, 'Lead', 40);
INSERT INTO project_members VALUES (2, 1, 102, 'Developer', 40);
INSERT INTO project_members VALUES (3, 2, 103, 'Marketing Lead', 20);

INSERT INTO project_tasks VALUES (1, 1, 'Setup Database', 'Install Postgres', 101, '2023-02-01 17:00:00', 1);
INSERT INTO project_tasks VALUES (2, 1, 'Migration Scripts', 'Write SQL', 102, '2023-03-01 17:00:00', 2);
INSERT INTO project_tasks VALUES (3, 2, 'Branding', 'Create Assets', 103, '2023-06-01 17:00:00', 3);

INSERT INTO audit_logs (event_type, entity_name, record_id, performed_by) VALUES ('INSERT', 'DEPT', 1, 'admin');
INSERT INTO audit_logs (event_type, entity_name, record_id, performed_by) VALUES ('INSERT', 'DEPT', 2, 'admin');
INSERT INTO audit_logs (event_type, entity_name, record_id, performed_by) VALUES ('INSERT', 'DEPT', 3, 'admin');
INSERT INTO audit_logs (event_type, entity_name, record_id, performed_by) VALUES ('INSERT', 'EMP', 101, 'admin');
INSERT INTO audit_logs (event_type, entity_name, record_id, performed_by) VALUES ('INSERT', 'EMP', 102, 'admin');
INSERT INTO audit_logs (event_type, entity_name, record_id, performed_by) VALUES ('INSERT', 'EMP', 103, 'admin');
INSERT INTO audit_logs (event_type, entity_name, record_id, performed_by) VALUES ('INSERT', 'PROJ', 1, 'admin');
INSERT INTO audit_logs (event_type, entity_name, record_id, performed_by) VALUES ('INSERT', 'PROJ', 2, 'admin');
INSERT INTO audit_logs (event_type, entity_name, record_id, performed_by) VALUES ('INSERT', 'MEMB', 1, 'admin');
INSERT INTO audit_logs (event_type, entity_name, record_id, performed_by) VALUES ('INSERT', 'MEMB', 2, 'admin');
INSERT INTO audit_logs (event_type, entity_name, record_id, performed_by) VALUES ('INSERT', 'MEMB', 3, 'admin');
INSERT INTO audit_logs (event_type, entity_name, record_id, performed_by) VALUES ('INSERT', 'TASK', 1, 'admin');
INSERT INTO audit_logs (event_type, entity_name, record_id, performed_by) VALUES ('INSERT', 'TASK', 2, 'admin');
INSERT INTO audit_logs (event_type, entity_name, record_id, performed_by) VALUES ('INSERT', 'TASK', 3, 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN source_ip VARCHAR(45);

UPDATE employees SET phone_number = '555-0101', office_id = 10 WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102', office_id = 11 WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103', office_id = 12 WHERE emp_id = 103;
UPDATE projects SET priority_score = 10, client_name = 'Alpha Corp' WHERE project_id = 1;
UPDATE projects SET priority_score = 5, client_name = 'Beta Inc' WHERE project_id = 2;
UPDATE departments SET internal_code = 'ENG', is_active = TRUE WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT', is_active = TRUE WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR', is_active = TRUE WHERE dept_id = 3;
UPDATE project_tasks SET estimated_hours = 20, completed = TRUE WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 40, completed = FALSE WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 15, completed = FALSE WHERE task_id = 3;
UPDATE audit_logs SET severity_level = 'LOW', source_ip = '127.0.0.1';

ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE projects RENAME TO project_registry;
ALTER TABLE departments RENAME TO company_org;
ALTER TABLE project_tasks RENAME TO task_list;
ALTER TABLE project_members RENAME TO assignment_map;