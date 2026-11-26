DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    base_salary INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline TIMESTAMP,
    priority INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    username VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON system_logs TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@company.com', '2020-01-10', 1, 85000);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@company.com', '2021-05-15', 2, 72000);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'abrown@company.com', '2019-11-20', 1, 95000);

INSERT INTO projects VALUES (501, 'Cloud Migration', '2024-01-01', '2024-12-31', 101, 'Active');
INSERT INTO projects VALUES (502, 'Social Media Campaign', '2024-03-01', '2024-06-01', 102, 'Planning');

INSERT INTO project_tasks VALUES (1001, 501, 'Setup AWS environment', 101, '2024-02-01 17:00:00', 1);
INSERT INTO project_tasks VALUES (1002, 501, 'Data migration testing', 103, '2024-03-01 17:00:00', 2);
INSERT INTO project_tasks VALUES (1003, 502, 'Content creation', 102, '2024-04-01 17:00:00', 3);

INSERT INTO project_assignments VALUES (9001, 501, 101, 'Lead Architect', 160);
INSERT INTO project_assignments VALUES (9002, 501, 103, 'Data Engineer', 120);
INSERT INTO project_assignments VALUES (9003, 502, 102, 'Marketing Lead', 80);

INSERT INTO system_logs (log_level, message, username) VALUES ('INFO', 'Table departments created', 'admin');
INSERT INTO system_logs (log_level, message, username) VALUES ('INFO', 'Table employees created', 'admin');
INSERT INTO system_logs (log_level, message, username) VALUES ('INFO', 'Table projects created', 'admin');
INSERT INTO system_logs (log_level, message, username) VALUES ('INFO', 'Table project_tasks created', 'admin');
INSERT INTO system_logs (log_level, message, username) VALUES ('INFO', 'Table project_assignments created', 'admin');
INSERT INTO system_logs (log_level, message, username) VALUES ('INFO', 'Table system_logs created', 'admin');
INSERT INTO system_logs (log_level, message, username) VALUES ('INFO', 'User project_manager created', 'admin');
INSERT INTO system_logs (log_level, message, username) VALUES ('INFO', 'User data_analyst created', 'admin');
INSERT INTO system_logs (log_level, message, username) VALUES ('INFO', 'Permissions granted to project_manager', 'admin');
INSERT INTO system_logs (log_level, message, username) VALUES ('INFO', 'Permissions granted to data_analyst', 'admin');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_total INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);