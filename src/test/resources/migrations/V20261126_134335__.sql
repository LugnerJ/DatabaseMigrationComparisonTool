DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    head_count INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_records(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER DEFAULT 3,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employee_records(id)
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(255),
    performed_by VARCHAR(255),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100),
    row_id INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;

INSERT INTO departments (name, budget, head_count) VALUES ('Engineering', 500000.00, 50);
INSERT INTO departments (name, budget, head_count) VALUES ('Marketing', 250000.00, 20);
INSERT INTO departments (name, budget, head_count) VALUES ('Human Resources', 100000.00, 5);

INSERT INTO employee_records (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employee_records (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000);
INSERT INTO employee_records (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Brown', 'bob.brown@corp.com', 2, 80000);

INSERT INTO projects (title, description, department_id, status) VALUES ('Cloud Migration', 'Moving internal servers to AWS', 1, 'in-progress');
INSERT INTO projects (title, description, department_id, status) VALUES ('Q4 Campaign', 'Global branding initiative', 2, 'planned');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Database Schema Redesign', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Load Balancer Config', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Social Media Assets', 3, 3);

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER DEFAULT 1;

INSERT INTO audit_logs (event_name, performed_by, affected_table, row_id) VALUES ('Init', 'system', 'departments', 1);
INSERT INTO audit_logs (event_name, performed_by, affected_table, row_id) VALUES ('Init', 'system', 'departments', 2);
INSERT INTO audit_logs (event_name, performed_by, affected_table, row_id) VALUES ('Init', 'system', 'departments', 3);
INSERT INTO audit_logs (event_name, performed_by, affected_table, row_id) VALUES ('Init', 'system', 'employee_records', 1);
INSERT INTO audit_logs (event_name, performed_by, affected_table, row_id) VALUES ('Init', 'system', 'employee_records', 2);
INSERT INTO audit_logs (event_name, performed_by, affected_table, row_id) VALUES ('Init', 'system', 'employee_records', 3);
INSERT INTO audit_logs (event_name, performed_by, affected_table, row_id) VALUES ('Init', 'system', 'projects', 1);
INSERT INTO audit_logs (event_name, performed_by, affected_table, row_id) VALUES ('Init', 'system', 'projects', 2);
INSERT INTO audit_logs (event_name, performed_by, affected_table, row_id) VALUES ('Init', 'system', 'project_tasks', 1);
INSERT INTO audit_logs (event_name, performed_by, affected_table, row_id) VALUES ('Init', 'system', 'project_tasks', 2);
INSERT INTO audit_logs (event_name, performed_by, affected_table, row_id) VALUES ('Init', 'system', 'project_tasks', 3);

UPDATE projects SET progress_percentage = 25 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE id = 2;
UPDATE project_tasks SET estimated_hours = 10 WHERE id = 3;

ALTER TABLE employee_records ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 5;

UPDATE departments SET office_location = 'Building A' WHERE id = 1;
UPDATE departments SET office_location = 'Building B' WHERE id = 2;
UPDATE departments SET office_location = 'Building C' WHERE id = 3;

SELECT * FROM departments;
SELECT * FROM employee_records;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM audit_logs;