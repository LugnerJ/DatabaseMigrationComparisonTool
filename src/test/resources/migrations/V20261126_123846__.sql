DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    head_of_dept INT,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    FOREIGN KEY (head_of_dept) REFERENCES employee_records(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_owner_id INT,
    status VARCHAR(50),
    FOREIGN KEY (dept_owner_id) REFERENCES company_departments(dept_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    employee_id INT NOT NULL,
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employee_records(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    task_description TEXT,
    priority INT,
    estimated_hours INT,
    deadline TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO employee_records (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 75000.00);
INSERT INTO employee_records (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 82000.00);
INSERT INTO employee_records (first_name, last_name, email, salary) VALUES ('Alice', 'Johnson', 'alice.j@example.com', 91000.00);
INSERT INTO employee_records (first_name, last_name, email, salary) VALUES ('Bob', 'Brown', 'bob.b@example.com', 65000.00);
INSERT INTO employee_records (first_name, last_name, email, salary) VALUES ('Charlie', 'Davis', 'charlie.d@example.com', 72000.00);

INSERT INTO company_departments (dept_name, head_of_dept, budget, location_code) VALUES ('Engineering', 1, 500000.00, 'NYC');
INSERT INTO company_departments (dept_name, head_of_dept, budget, location_code) VALUES ('Marketing', 2, 250000.00, 'LAX');
INSERT INTO company_departments (dept_name, head_of_dept, budget, location_code) VALUES ('HR', 3, 100000.00, 'SFO');

INSERT INTO projects (project_name, start_date, end_date, dept_owner_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, dept_owner_id, status) VALUES ('Brand Refresh', '2023-06-01', '2024-06-01', 2, 'Planning');
INSERT INTO projects (project_name, start_date, end_date, dept_owner_id, status) VALUES ('Payroll System', '2023-03-15', '2023-09-15', 3, 'Completed');

INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours, deadline) VALUES (1, 'Setup VPC', 1, 40, '2023-02-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours, deadline) VALUES (1, 'Migrate Databases', 1, 120, '2023-05-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours, deadline) VALUES (2, 'Logo Design', 2, 80, '2023-08-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours, deadline) VALUES (3, 'Review tax code', 3, 20, '2023-04-01 17:00:00');

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 4, 'Backend Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 2, 'Campaign Manager');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (3, 3, 'HR Coordinator');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (3, 5, 'Data Analyst');

INSERT INTO audit_logs (action_type, table_name, performed_by) VALUES ('INSERT', 'employee_records', 'admin');
INSERT INTO audit_logs (action_type, table_name, performed_by) VALUES ('INSERT', 'company_departments', 'admin');
INSERT INTO audit_logs (action_type, table_name, performed_by) VALUES ('INSERT', 'projects', 'admin');
INSERT INTO audit_logs (action_type, table_name, performed_by) VALUES ('INSERT', 'project_tasks', 'admin');
INSERT INTO audit_logs (action_type, table_name, performed_by) VALUES ('INSERT', 'project_members', 'admin');

ALTER TABLE employee_records ADD COLUMN last_login TIMESTAMP;
ALTER TABLE company_departments ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assignee_id INT;
ALTER TABLE audit_logs ADD COLUMN severity_level INT;

UPDATE employee_records SET last_login = CURRENT_TIMESTAMP WHERE employee_id = 1;
UPDATE company_departments SET floor_number = 5 WHERE dept_id = 1;
UPDATE projects SET version_tag = 'v1.0.0' WHERE project_id = 1;
UPDATE project_tasks SET assignee_id = 4 WHERE task_id = 1;
UPDATE audit_logs SET severity_level = 1 WHERE log_id = 1;

INSERT INTO audit_logs (action_type, table_name, performed_by, severity_level) VALUES ('UPDATE', 'employee_records', 'admin', 2);
INSERT INTO audit_logs (action_type, table_name, performed_by, severity_level) VALUES ('UPDATE', 'company_departments', 'admin', 1);
INSERT INTO audit_logs (action_type, table_name, performed_by, severity_level) VALUES ('UPDATE', 'projects', 'admin', 1);
INSERT INTO audit_logs (action_type, table_name, performed_by, severity_level) VALUES ('UPDATE', 'project_tasks', 'admin', 2);
INSERT INTO audit_logs (action_type, table_name, performed_by, severity_level) VALUES ('UPDATE', 'audit_logs', 'system', 5);

SELECT * FROM employee_records WHERE salary > 70000;
SELECT * FROM projects WHERE status = 'In Progress';
SELECT * FROM project_tasks WHERE priority < 3;
SELECT * FROM company_departments WHERE budget > 200000;
SELECT * FROM audit_logs ORDER BY timestamp DESC;