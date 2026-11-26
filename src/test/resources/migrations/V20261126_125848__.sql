DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation DECIMAL(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(50),
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    is_contractor BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES employee_profiles(emp_id),
    start_date DATE,
    end_date DATE,
    estimated_cost DECIMAL(15, 2),
    priority_score INTEGER,
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_assigned VARCHAR(100),
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_level VARCHAR(20),
    completion_percentage INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT INSERT ON audit_logs TO service_app;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employee_profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);

INSERT INTO departments (name, office_location, budget_allocation, internal_code) VALUES ('Engineering', 'New York', 500000.00, 'ENG-001');
INSERT INTO departments (name, office_location, budget_allocation, internal_code) VALUES ('Marketing', 'San Francisco', 250000.00, 'MKT-002');
INSERT INTO departments (name, office_location, budget_allocation, internal_code) VALUES ('Sales', 'Chicago', 300000.00, 'SAL-003');

INSERT INTO employee_profiles (first_name, last_name, email, dept_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 'Manager');
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 'Developer');
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 'Coordinator');

INSERT INTO projects (project_name, owner_id, status, estimated_cost) VALUES ('Database Migration', 1, 'In Progress', 50000.00);
INSERT INTO projects (project_name, owner_id, status, estimated_cost) VALUES ('Cloud Infrastructure', 2, 'Planning', 120000.00);

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority_rank) VALUES (1, 2, 'Setup PostgreSQL schemas', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority_rank) VALUES (1, 2, 'Configure user roles', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority_rank) VALUES (2, 2, 'Provision EC2 instances', 1);

INSERT INTO audit_logs (entity_name, action_type, performed_by, details) VALUES ('departments', 'CREATE', 'admin', 'Initial setup of engineering department');
INSERT INTO audit_logs (entity_name, action_type, performed_by, details) VALUES ('projects', 'CREATE', 'admin', 'Setup project database migration');

UPDATE departments SET budget_allocation = 550000.00 WHERE internal_code = 'ENG-001';
UPDATE employee_profiles SET job_title = 'Senior Developer' WHERE first_name = 'Bob';
UPDATE projects SET status = 'Completed' WHERE project_name = 'Database Migration';
UPDATE project_tasks SET is_completed = TRUE WHERE task_description = 'Setup PostgreSQL schemas';
UPDATE audit_logs SET details = 'Updated budget for Engineering' WHERE entity_name = 'departments';

ALTER TABLE employee_profiles ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN risk_assessment VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);

INSERT INTO audit_logs (entity_name, action_type, performed_by, details) VALUES ('system', 'UPDATE', 'admin', 'Finalized schema migration');