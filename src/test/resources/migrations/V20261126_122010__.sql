DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS dev_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE dev_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY REFERENCES employees(id),
    social_security_number VARCHAR(20),
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(50),
    home_address TEXT,
    skills TEXT[]
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    assignment_date DATE,
    role_description TEXT
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO dev_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 200000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Support', 100000.00, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (1, 'Bob', 'Jones', 'bob@example.com', '2021-03-22');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (2, 'Charlie', 'Brown', 'charlie@example.com', '2019-11-05');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (3, 'Diana', 'Prince', 'diana@example.com', '2022-06-10');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (4, 'Edward', 'Norton', 'edward@example.com', '2023-01-20');

INSERT INTO projects (title, start_date, end_date, status, priority) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (title, start_date, end_date, status, priority) VALUES ('Mobile App Redesign', '2023-06-01', '2024-06-01', 'Planned', 2);
INSERT INTO projects (title, start_date, end_date, status, priority) VALUES ('Q4 Marketing Campaign', '2023-10-01', '2023-12-31', 'In Progress', 3);

INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (1, 'Architecture Design', '2023-03-01', TRUE);
INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (1, 'Data Migration', '2023-08-01', FALSE);
INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (2, 'Design Phase', '2023-09-01', FALSE);

INSERT INTO project_assignments (employee_id, project_id, assignment_date, role_description) VALUES (1, 1, '2023-01-05', 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, assignment_date, role_description) VALUES (2, 1, '2023-01-05', 'Developer');
INSERT INTO project_assignments (employee_id, project_id, assignment_date, role_description) VALUES (5, 3, '2023-10-02', 'Campaign Manager');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN head_employee_id INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_email VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE project_milestones ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN cost_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN dependencies TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN owner_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_update_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE project_milestones ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_compliance VARCHAR(50);
ALTER TABLE departments ADD COLUMN physical_address TEXT;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN summary TEXT;
ALTER TABLE project_assignments ADD COLUMN time_tracking_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_id_list TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN establishment_date DATE;
ALTER TABLE employees ADD COLUMN employment_category VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN verification_source VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN workspace_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN hr_contact_id INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE project_milestones ADD COLUMN impact_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE departments ADD COLUMN global_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN work_location_preference VARCHAR(50);
ALTER TABLE projects ADD COLUMN theme_color VARCHAR(10);
ALTER TABLE departments ADD COLUMN workflow_template_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN daily_hours_limit INTEGER;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE departments ADD COLUMN language_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER;
ALTER TABLE project_milestones ADD COLUMN validation_protocol VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN weekend_work_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE departments ADD COLUMN parent_division_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN task_management_tool_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_leader_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN escalation_path VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN legal_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN compliance_officer_id INTEGER;
ALTER TABLE employees ADD COLUMN contract_end_date DATE;
ALTER TABLE project_milestones ADD COLUMN technical_debt_note TEXT;
ALTER TABLE project_assignments ADD COLUMN communication_channel VARCHAR(50);
ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_office_allowance NUMERIC(10, 2);
ALTER TABLE project_milestones ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN training_requirements TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50)