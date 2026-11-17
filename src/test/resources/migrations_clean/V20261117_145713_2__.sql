DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice_db_user;
DROP USER IF EXISTS bob_db_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_db_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_db_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_db_user;
GRANT developer_role TO bob_db_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', 85000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 95000.00, 1);
INSERT INTO projects (project_name, manager_id, status) VALUES ('Database Migration', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Data Import', 2, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Testing', 3, 30);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Documentation', 4, 15);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Deployment', 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Security Review', 1, 25);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Performance Tuning', 2, 35);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Backup Setup', 3, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'User Training', 4, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Final Cleanup', 5, 5);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN remarks TEXT;
ALTER TABLE project_tasks ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN cost_estimate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN vendor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN source_code_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN testing_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN modified_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_accessed TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN access_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN favorite BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN notify_on_change BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN notification_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN attachment_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN security_assessment_date DATE;
ALTER TABLE project_tasks ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN business_unit_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN contract_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tax_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE project_tasks ADD COLUMN geo_location_coordinates VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN encryption_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN data_retention_period_years INTEGER DEFAULT 7;
ALTER TABLE project_tasks ADD COLUMN access_roles_required TEXT[];
ALTER TABLE project_tasks ADD COLUMN last_modified_ip_address VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN hardware_requirement VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN software_dependency_list TEXT;
ALTER TABLE project_tasks ADD COLUMN service_level_agreement_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN build_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automated_test_run_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN client_feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN client_contact_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN task_owner_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN internal_routing_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN budget_center_id INTEGER;