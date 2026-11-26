DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_meta;
DROP TABLE IF EXISTS access_logs;
DROP TABLE IF EXISTS system_config;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(255),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1,
    expected_hours INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(200),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_meta (
    id SERIAL PRIMARY KEY,
    key_name VARCHAR(100) UNIQUE,
    key_value TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE access_logs (
    id SERIAL PRIMARY KEY,
    user_identifier VARCHAR(100),
    accessed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    action_type VARCHAR(50),
    target_object VARCHAR(100)
);

CREATE TABLE system_config (
    id SERIAL PRIMARY KEY,
    setting_key VARCHAR(100),
    setting_value VARCHAR(100),
    category VARCHAR(50)
);

CREATE TABLE audit_trail (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(20),
    executed_by VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) 
VALUES (1, 'Alice', 'Smith', 'alice.smith@corp.com', 95000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) 
VALUES (1, 'Bob', 'Jones', 'bob.jones@corp.com', 85000, 'Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) 
VALUES (2, 'Charlie', 'Davis', 'charlie.davis@corp.com', 75000, 'Marketing Lead');

INSERT INTO projects (owner_id, title, description, status) 
VALUES (1, 'Cloud Migration', 'Migrating legacy systems to cloud infrastructure', 'in-progress');

INSERT INTO project_milestones (project_id, milestone_name, deadline) 
VALUES (1, 'Phase 1 - Discovery', '2023-12-31');

INSERT INTO project_tasks (milestone_id, task_description, assigned_to, priority, expected_hours) 
VALUES (1, 'Analyze current architecture', 1, 1, 40);

INSERT INTO project_tasks (milestone_id, task_description, assigned_to, priority, expected_hours) 
VALUES (1, 'Prepare infrastructure plan', 2, 2, 60);

INSERT INTO project_assignments (project_id, employee_id, role_description) 
VALUES (1, 1, 'Project Manager');

INSERT INTO project_assignments (project_id, employee_id, role_description) 
VALUES (1, 2, 'Technical Developer');

INSERT INTO system_config (setting_key, setting_value, category) VALUES ('log_level', 'verbose', 'monitoring');
INSERT INTO system_config (setting_key, setting_value, category) VALUES ('max_connections', '100', 'network');
INSERT INTO system_config (setting_key, setting_value, category) VALUES ('timeout', '30', 'network');

INSERT INTO company_meta (key_name, key_value) VALUES ('hq_location', 'New York');
INSERT INTO company_meta (key_name, key_value) VALUES ('fiscal_year_start', '01-01');

INSERT INTO access_logs (user_identifier, action_type, target_object) VALUES ('admin', 'CREATE_TABLE', 'employees');
INSERT INTO access_logs (user_identifier, action_type, target_object) VALUES ('admin', 'INSERT_DATA', 'departments');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(100);
ALTER TABLE system_config ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_primary_role BOOLEAN DEFAULT TRUE;
ALTER TABLE company_meta ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_trail ADD COLUMN log_message TEXT;

INSERT INTO audit_trail (table_name, operation_type, executed_by, log_message) VALUES ('employees', 'INSERT', 'admin', 'Created initial employees');
INSERT INTO audit_trail (table_name, operation_type, executed_by, log_message) VALUES ('projects', 'INSERT', 'admin', 'Initialized project migration');

CREATE TABLE feature_toggles (
    id SERIAL PRIMARY KEY,
    feature_name VARCHAR(100) UNIQUE,
    is_enabled BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    bio TEXT,
    avatar_url VARCHAR(500)
);

INSERT INTO feature_toggles (feature_name, is_enabled) VALUES ('beta_reporting', TRUE);
INSERT INTO feature_toggles (feature_name, is_enabled) VALUES ('sso_login', FALSE);

INSERT INTO employee_profiles (employee_id, bio) VALUES (1, 'Senior engineer with 10 years of experience.');
INSERT INTO employee_profiles (employee_id, bio) VALUES (2, 'Junior developer focused on backend.');

CREATE TABLE workflow_steps (
    id SERIAL PRIMARY KEY,
    step_name VARCHAR(100),
    sequence_order INTEGER
);

INSERT INTO workflow_steps (step_name, sequence_order) VALUES ('Draft', 1);
INSERT INTO workflow_steps (step_name, sequence_order) VALUES ('Review', 2);
INSERT INTO workflow_steps (step_name, sequence_order) VALUES ('Approve', 3);
INSERT INTO workflow_steps (step_name, sequence_order) VALUES ('Finalize', 4);

CREATE TABLE department_reports (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    report_data TEXT,
    generated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO department_reports (department_id, report_data) VALUES (1, 'Monthly performance report');
INSERT INTO department_reports (department_id, report_data) VALUES (2, 'Q3 Marketing analysis');

CREATE TABLE client_contacts (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(200),
    phone_number VARCHAR(50),
    related_project_id INTEGER REFERENCES projects(id)
);

INSERT INTO client_contacts (full_name, phone_number, related_project_id) VALUES ('John Doe', '555-0199', 1);
INSERT INTO client_contacts (full_name, phone_number, related_project_id) VALUES ('Jane Roe', '555-0122', 1);

CREATE TABLE server_clusters (
    id SERIAL PRIMARY KEY,
    cluster_name VARCHAR(100),
    region VARCHAR(100),
    node_count INTEGER
);

INSERT INTO server_clusters (cluster_name, region, node_count) VALUES ('cluster-us-east', 'us-east-1', 5);
INSERT INTO server_clusters (cluster_name, region, node_count) VALUES ('cluster-eu-west', 'eu-west-1', 3);

CREATE TABLE maintenance_schedule (
    id SERIAL PRIMARY KEY,
    cluster_id INTEGER REFERENCES server_clusters(id),
    scheduled_time TIMESTAMP WITH TIME ZONE,
    notes TEXT
);

INSERT INTO maintenance_schedule (cluster_id, scheduled_time, notes) VALUES (1, '2024-01-01 02:00:00', 'Patching node kernel');
INSERT INTO maintenance_schedule (cluster_id, scheduled_time, notes) VALUES (2, '2024-01-05 03:00:00', 'Database maintenance');

CREATE TABLE support_tickets (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    ticket_subject VARCHAR(255),
    urgency_level VARCHAR(20),
    resolved BOOLEAN DEFAULT FALSE
);

INSERT INTO support_tickets (employee_id, ticket_subject, urgency_level) VALUES (1, 'Laptop issue', 'medium');
INSERT INTO support_tickets (employee_id, ticket_subject, urgency_level) VALUES (2, 'Access denied', 'high');