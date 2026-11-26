DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS department_lead;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER department_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    location VARCHAR(100),
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    internal_code VARCHAR(50),
    headquarters_address TEXT,
    contact_email VARCHAR(255)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT,
    total_estimated_hours INT,
    status VARCHAR(50),
    client_name VARCHAR(255),
    notes TEXT,
    department_id INT,
    is_funded BOOLEAN DEFAULT FALSE,
    project_type VARCHAR(100)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    department_id INT,
    performance_score FLOAT,
    is_full_time BOOLEAN,
    emergency_contact VARCHAR(255),
    office_floor INT,
    skills_summary TEXT
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INT,
    project_id INT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT,
    hours_allocated INT,
    is_lead BOOLEAN DEFAULT FALSE,
    completion_percentage INT,
    phase_name VARCHAR(50),
    approval_status VARCHAR(50),
    reviewer_notes TEXT,
    attachment_path VARCHAR(500)
);
INSERT INTO departments (name, budget, location, description) VALUES ('Engineering', 500000.00, 'Building A', 'Core development team');
INSERT INTO departments (name, budget, location, description) VALUES ('Marketing', 250000.00, 'Building B', 'Brand and outreach');
INSERT INTO departments (name, budget, location, description) VALUES ('Human Resources', 100000.00, 'Building C', 'Staff management');
INSERT INTO projects (title, start_date, status, client_name) VALUES ('Database Migration', '2023-01-01', 'In Progress', 'Internal IT');
INSERT INTO projects (title, start_date, status, client_name) VALUES ('Market Research', '2023-02-15', 'Planning', 'External Client');
INSERT INTO employees (first_name, last_name, email, hire_date, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-05-10', 'Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 'Manager');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 2, 'Strategy Lead');
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO department_lead;
GRANT SELECT ON project_assignments TO department_lead;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN vacation_days_remaining INT;
ALTER TABLE employees ADD COLUMN social_security_suffix VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN sprint_length_days INT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN room_capacity INT;
ALTER TABLE departments ADD COLUMN has_security_badge_access BOOLEAN;
ALTER TABLE departments ADD COLUMN janitorial_schedule VARCHAR(100);
ALTER TABLE departments ADD COLUMN fire_safety_officer VARCHAR(100);
ALTER TABLE departments ADD COLUMN archive_location VARCHAR(200);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN team_slack_channel VARCHAR(100);
ALTER TABLE departments ADD COLUMN annual_audit_month INT;
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN priority_level INT;
ALTER TABLE project_assignments ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN actual_cost NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN client_feedback_score INT;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hardware_requirements TEXT;
ALTER TABLE project_assignments ADD COLUMN software_stack_list TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_comment TEXT;
ALTER TABLE project_assignments ADD COLUMN internal_ticket_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN secondary_reviewer VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN audit_trail_log TEXT;
ALTER TABLE project_assignments ADD COLUMN hardware_asset_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN travel_expenses NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN task_category VARCHAR(50)