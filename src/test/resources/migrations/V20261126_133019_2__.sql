DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(255),
    is_full_time BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    priority_level INTEGER,
    budget_allocated INTEGER,
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    priority VARCHAR(20),
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_by INTEGER REFERENCES employees(id),
    updated_by INTEGER REFERENCES employees(id)
);

CREATE TABLE task_assignments (
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255),
    PRIMARY KEY (task_id, employee_id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER DEFAULT 1,
    PRIMARY KEY (project_id, employee_id)
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_role;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT manager_role TO app_user;

INSERT INTO departments (name, code, budget, location) VALUES ('Engineering', 'ENG', 500000, 'Building A');
INSERT INTO departments (name, code, budget, location) VALUES ('Human Resources', 'HR', 100000, 'Building B');
INSERT INTO departments (name, code, budget, location) VALUES ('Marketing', 'MKT', 250000, 'Building C');
INSERT INTO departments (name, code, budget, location) VALUES ('Sales', 'SLS', 300000, 'Building D');
INSERT INTO departments (name, code, budget, location) VALUES ('Finance', 'FIN', 200000, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-01', 95000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-02-15', 85000, 'Software Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-05-10', 70000, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('David', 'Davis', 'david@company.com', 3, '2022-03-20', 75000, 'Marketing Analyst');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Eve', 'Evans', 'eve@company.com', 4, '2023-01-10', 80000, 'Sales Manager');

INSERT INTO projects (name, description, start_date, department_id, manager_id, status, priority_level) VALUES ('Alpha Project', 'Core Infrastructure', '2023-06-01', 1, 1, 'In Progress', 1);
INSERT INTO projects (name, description, start_date, department_id, manager_id, status, priority_level) VALUES ('Beta Project', 'Market Expansion', '2023-07-01', 3, 4, 'Planning', 2);
INSERT INTO projects (name, description, start_date, department_id, manager_id, status, priority_level) VALUES ('Gamma Project', 'Internal Tools', '2023-08-01', 1, 2, 'On Hold', 3);
INSERT INTO projects (name, description, start_date, department_id, manager_id, status, priority_level) VALUES ('Delta Project', 'Sales Strategy', '2023-09-01', 4, 5, 'Active', 1);
INSERT INTO projects (name, description, start_date, department_id, manager_id, status, priority_level) VALUES ('Epsilon Project', 'Budget Audit', '2023-10-01', 5, null, 'Initiated', 4);

INSERT INTO tasks (project_id, title, description, due_date, priority, status, estimated_hours, created_by) VALUES (1, 'Setup DB', 'Initialize schema', '2023-12-01', 'High', 'Completed', 20, 1);
INSERT INTO tasks (project_id, title, description, due_date, priority, status, estimated_hours, created_by) VALUES (1, 'API Design', 'Define endpoints', '2023-12-15', 'High', 'In Progress', 40, 1);
INSERT INTO tasks (project_id, title, description, due_date, priority, status, estimated_hours, created_by) VALUES (2, 'Competitor Analysis', 'Study rivals', '2023-12-20', 'Medium', 'Pending', 30, 4);
INSERT INTO tasks (project_id, title, description, due_date, priority, status, estimated_hours, created_by) VALUES (3, 'UI Mockups', 'Draft wireframes', '2023-12-25', 'Low', 'Pending', 50, 2);
INSERT INTO tasks (project_id, title, description, due_date, priority, status, estimated_hours, created_by) VALUES (4, 'Client Outreach', 'Call list update', '2023-12-30', 'High', 'Active', 10, 5);

INSERT INTO task_assignments (task_id, employee_id, role_description) VALUES (1, 1, 'Lead');
INSERT INTO task_assignments (task_id, employee_id, role_description) VALUES (2, 2, 'Developer');
INSERT INTO task_assignments (task_id, employee_id, role_description) VALUES (3, 4, 'Analyst');
INSERT INTO task_assignments (task_id, employee_id, role_description) VALUES (4, 2, 'Designer');
INSERT INTO task_assignments (task_id, employee_id, role_description) VALUES (5, 5, 'Sales Lead');

INSERT INTO project_members (project_id, employee_id, access_level) VALUES (1, 1, 3);
INSERT INTO project_members (project_id, employee_id, access_level) VALUES (1, 2, 2);
INSERT INTO project_members (project_id, employee_id, access_level) VALUES (2, 4, 3);
INSERT INTO project_members (project_id, employee_id, access_level) VALUES (3, 2, 3);
INSERT INTO project_members (project_id, employee_id, access_level) VALUES (4, 5, 3);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE project_members ADD COLUMN designation_in_project VARCHAR(100);
ALTER TABLE project_members ADD COLUMN contribution_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead_consultant BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN reported_hours_this_week INTEGER;
ALTER TABLE task_assignments ADD COLUMN current_phase VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN override_access_code INTEGER;
ALTER TABLE task_assignments ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE task_assignments ADD COLUMN remote_connection_token VARCHAR(255);
ALTER TABLE task_assignments ADD COLUMN verification_status BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN previous_assignment_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN skill_level_required INTEGER;
ALTER TABLE task_assignments ADD COLUMN internal_rating INTEGER;
ALTER TABLE task_assignments ADD COLUMN performance_notes TEXT;
ALTER TABLE task_assignments ADD COLUMN last_review_date DATE;
ALTER TABLE task_assignments ADD COLUMN is_temporary BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN assignment_type VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN billing_rate_code VARCHAR(10);
ALTER TABLE task_assignments ADD COLUMN project_phase_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN task_category VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN quality_control_passed BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN manager_approval_status BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN client_visibility_status BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN data_security_level INTEGER;
ALTER TABLE task_assignments ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN legacy_system_id VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN support_ticket_link VARCHAR(255);
ALTER TABLE task_assignments ADD COLUMN technical_debt_indicator BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN velocity_score NUMERIC(5,2);
ALTER TABLE task_assignments ADD COLUMN blockers_identified BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN blocker_details TEXT;
ALTER TABLE task_assignments ADD COLUMN resource_group_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN approval_date DATE;
ALTER TABLE task_assignments ADD COLUMN approved_by_user_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE task_assignments ADD COLUMN final_delivery_date DATE;
ALTER TABLE task_assignments ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN regional_restriction_code VARCHAR(10);
ALTER TABLE task_assignments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN accounting_code VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE task_assignments ADD COLUMN stability_index NUMERIC(4,2);
ALTER TABLE task_assignments ADD COLUMN review_cycle_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN development_branch_name VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN deployment_scheduled_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_assignments ADD COLUMN is_emergency_patch BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN patch_priority_level INTEGER;
ALTER TABLE task_assignments ADD COLUMN hardware_requirement_ids VARCHAR(255);
ALTER TABLE task_assignments ADD COLUMN software_stack_version VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN shift_pattern_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN training_required_flag BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN security_training_status VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN health_safety_compliance_date DATE;
ALTER TABLE task_assignments ADD COLUMN physical_access_card_id VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN locker_assignment_id VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN vehicle_registration_data VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN emergency_contact_priority INTEGER;
ALTER TABLE task_assignments ADD COLUMN medical_restriction_code VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN dietary_restriction_flag BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN uniform_size_code VARCHAR(10);
ALTER TABLE task_assignments ADD COLUMN shoe_size_code VARCHAR(10);
ALTER TABLE task_assignments ADD COLUMN emergency_service_access_code VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN social_security_number_masked VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN payroll_bank_code VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN benefit_eligibility_status VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN pension_plan_id VARCHAR(20)