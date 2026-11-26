DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_name VARCHAR(50),
    entity_id INTEGER,
    performed_by VARCHAR(50),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    assignment_role VARCHAR(50),
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Sales', 'Building C', 300000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2019-06-10', 65000);

INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Database Migration', '2023-01-01', '2024-01-01', 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Cloud Infrastructure', '2023-06-01', '2024-06-01', 'Planned');

INSERT INTO tasks (project_id, assigned_to, task_description, priority, deadline) VALUES (1, 1, 'Setup PostgreSQL instances', 1, '2023-02-01 17:00:00+00');
INSERT INTO tasks (project_id, assigned_to, task_description, priority, deadline) VALUES (1, 2, 'Migrate existing schema', 1, '2023-03-01 17:00:00+00');
INSERT INTO tasks (project_id, assigned_to, task_description, priority, deadline) VALUES (2, 2, 'Configure AWS VPC', 2, '2023-07-01 17:00:00+00');

INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial setup complete.');
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Waiting for security review.');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Data mapping in progress.');

INSERT INTO project_assignments (employee_id, project_id, assignment_role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, assignment_role) VALUES (2, 1, 'Data Engineer');
INSERT INTO project_assignments (employee_id, project_id, assignment_role) VALUES (2, 2, 'Cloud Specialist');

INSERT INTO audit_logs (event_type, entity_name, entity_id, performed_by) VALUES ('INSERT', 'departments', 1, 'admin');
INSERT INTO audit_logs (event_type, entity_name, entity_id, performed_by) VALUES ('INSERT', 'employees', 1, 'admin');
INSERT INTO audit_logs (event_type, entity_name, entity_id, performed_by) VALUES ('INSERT', 'projects', 1, 'admin');
INSERT INTO audit_logs (event_type, entity_name, entity_id, performed_by) VALUES ('INSERT', 'tasks', 1, 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_owner_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN status_code INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN response_time_ms INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN access_rights VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_hours_per_week INTEGER;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_group VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_path VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN pinned_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;