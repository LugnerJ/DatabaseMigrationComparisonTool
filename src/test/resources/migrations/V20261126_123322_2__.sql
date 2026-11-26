DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_users;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(200),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES company_users(user_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES company_users(user_id),
    assigned_role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES company_users(user_id),
    title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON company_users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON company_users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (2, 'Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (3, 'HR', 100000.00, 'Chicago');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (4, 'Sales', 300000.00, 'Austin');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (5, 'Research', 450000.00, 'Boston');

INSERT INTO company_users (username, email, full_name, dept_id, role) VALUES ('jdoe', 'jdoe@example.com', 'John Doe', 1, 'Lead Dev');
INSERT INTO company_users (username, email, full_name, dept_id, role) VALUES ('asmith', 'asmith@example.com', 'Alice Smith', 2, 'Manager');
INSERT INTO company_users (username, email, full_name, dept_id, role) VALUES ('bwayne', 'bwayne@example.com', 'Bruce Wayne', 1, 'Consultant');
INSERT INTO company_users (username, email, full_name, dept_id, role) VALUES ('ckent', 'ckent@example.com', 'Clark Kent', 5, 'Researcher');

INSERT INTO projects (project_name, manager_id, start_date, end_date, status, description) VALUES ('Cloud Migration', 1, '2023-01-01', '2024-01-01', 'Active', 'Moving to AWS');
INSERT INTO projects (project_name, manager_id, start_date, end_date, status, description) VALUES ('Q3 Campaign', 2, '2023-07-01', '2023-09-30', 'Planning', 'Seasonal marketing');

INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 1, 'Architect');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 3, 'Security Lead');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (2, 2, 'Project Lead');

INSERT INTO project_tasks (project_id, assigned_to, title, priority, due_date) VALUES (1, 1, 'Setup VPC', 1, '2023-02-01 10:00:00');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, due_date) VALUES (1, 3, 'Define IAM Policies', 1, '2023-02-15 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, due_date) VALUES (2, 2, 'Draft Social Copy', 2, '2023-07-15 09:00:00');

ALTER TABLE company_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN description_text TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE company_users ADD COLUMN hired_date DATE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE company_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE company_users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE company_users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_office_address TEXT;
ALTER TABLE project_tasks ADD COLUMN blockers VARCHAR(255);
ALTER TABLE company_users ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE company_users ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE company_users ADD COLUMN license_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE company_users ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE company_users ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE company_users ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN delivery_model VARCHAR(50);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE company_users ADD COLUMN language_skills TEXT;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE departments ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE company_users ADD COLUMN hobby_list TEXT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE company_users ADD COLUMN social_media_profile VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE company_users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_steps TEXT;
ALTER TABLE company_users ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN emergency_exit_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN impact_analysis TEXT;
ALTER TABLE company_users ADD COLUMN hardware_assigned TEXT;
ALTER TABLE projects ADD COLUMN sub_contractors TEXT;
ALTER TABLE departments ADD COLUMN environmental_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimation_methodology VARCHAR(50);
ALTER TABLE company_users ADD COLUMN security_badge_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN meeting_frequency VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE company_users ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE company_users ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_clearance_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN climate_control_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_points INTEGER;
ALTER TABLE company_users ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN reporting_format VARCHAR(50);
ALTER TABLE departments ADD COLUMN cleaning_service_provider VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN client_approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE company_users ADD COLUMN salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN milestone_delivery_date DATE;
ALTER TABLE departments ADD COLUMN visitor_policy TEXT;
ALTER TABLE project_tasks ADD COLUMN time_spent_minutes INTEGER;
ALTER TABLE company_users ADD COLUMN performance_rating NUMERIC(3,2);
ALTER TABLE projects ADD COLUMN project_version VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_level VARCHAR(20);
ALTER TABLE company_users ADD COLUMN referral_source VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN public_access_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
ALTER TABLE company_users ADD COLUMN preferred_work_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER;
ALTER TABLE departments ADD COLUMN key_access_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE company_users ADD COLUMN travel_preference VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN utility_provider VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id VARCHAR(50);