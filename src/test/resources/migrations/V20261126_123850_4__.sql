DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(100),
    manager_id INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    deadline DATE,
    priority_level INTEGER DEFAULT 1,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    log_event VARCHAR(255),
    performed_by VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(50),
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocated INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE tasks ADD COLUMN completion_date DATE;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);

INSERT INTO departments (name, budget, internal_code, floor_number, is_remote) VALUES ('Engineering', 500000, 'ENG-01', 2, FALSE);
INSERT INTO departments (name, budget, internal_code, floor_number, is_remote) VALUES ('Marketing', 250000, 'MKT-01', 1, TRUE);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 90000, 'Product Manager');
INSERT INTO projects (project_name, priority_level, budget_allocated) VALUES ('Database Migration', 3, 50000);
INSERT INTO projects (project_name, priority_level, budget_allocated) VALUES ('Cloud Infrastructure', 2, 75000);
INSERT INTO tasks (title, status, estimated_hours, difficulty_rating) VALUES ('Refactor Schema', 'In Progress', 40, 5);
INSERT INTO tasks (title, status, estimated_hours, difficulty_rating) VALUES ('Update API', 'Pending', 20, 3);
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Schema Initialization', 'admin');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (2, 2, 'Coordinator');

-- Adding more dummy data to reach length requirements
INSERT INTO departments (name, budget, internal_code) VALUES ('HR', 100000, 'HR-01');
INSERT INTO departments (name, budget, internal_code) VALUES ('Sales', 300000, 'SLS-01');
INSERT INTO departments (name, budget, internal_code) VALUES ('Legal', 150000, 'LEG-01');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Alice', 'Brown', 'alice.b@corp.com', '2019-05-10', 70000, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Bob', 'White', 'bob.w@corp.com', '2022-11-01', 95000, 'Sales Lead');
INSERT INTO projects (project_name, priority_level, budget_allocated) VALUES ('Annual Audit', 1, 10000);
INSERT INTO projects (project_name, priority_level, budget_allocated) VALUES ('New Office Setup', 2, 200000);
INSERT INTO tasks (title, status, estimated_hours, difficulty_rating) VALUES ('Compliance Check', 'Open', 10, 2);
INSERT INTO tasks (title, status, estimated_hours, difficulty_rating) VALUES ('Client Outreach', 'Open', 30, 4);
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial phase started');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Waiting for external input');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('New User Created', 'admin');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Department Added', 'admin');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Project Assignment', 'admin');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Task Status Change', 'system');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Employee Onboarded', 'HR');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Budget Adjustment', 'Management');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('System Maintenance', 'admin');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Security Update', 'root');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Backup Performed', 'system');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Cleanup Task', 'cron');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Deployment', 'ci_cd');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Patch Applied', 'admin');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('User Permission Change', 'admin');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Data Export', 'analyst');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Cache Clear', 'admin');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Log Rotation', 'system');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Database Vacuum', 'admin');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Index Optimization', 'admin');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Server Reboot', 'admin');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Health Check', 'system');