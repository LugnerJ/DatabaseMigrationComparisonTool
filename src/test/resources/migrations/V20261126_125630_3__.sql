DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizational_units;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE organizational_units (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10),
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    unit_id INT REFERENCES organizational_units(id),
    name VARCHAR(255) NOT NULL,
    head_of_department VARCHAR(255),
    office_location TEXT,
    contact_email VARCHAR(255),
    established_date DATE,
    internal_code VARCHAR(50)
);
CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    username VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    email VARCHAR(255),
    phone_number VARCHAR(20),
    date_of_birth DATE,
    hire_date DATE,
    salary_level INT,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users_profiles(id),
    title VARCHAR(500) NOT NULL,
    summary TEXT,
    start_date DATE,
    end_date DATE,
    priority_level VARCHAR(20),
    estimated_cost NUMERIC(15, 2),
    status VARCHAR(50),
    is_confidential BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users_profiles(id),
    role_description VARCHAR(255),
    joined_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assignee_id INT REFERENCES users_profiles(id),
    task_name VARCHAR(255),
    task_description TEXT,
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    status VARCHAR(50),
    completion_percentage INT,
    priority_score INT
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON organizational_units TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
INSERT INTO organizational_units (name, description, region_code, budget_limit) VALUES ('Operations', 'Core business operations', 'EU', 500000.00);
INSERT INTO organizational_units (name, description, region_code, budget_limit) VALUES ('Development', 'Software development team', 'NA', 750000.00);
INSERT INTO departments (unit_id, name, head_of_department, office_location) VALUES (1, 'Logistics', 'Alice Smith', 'Building A');
INSERT INTO departments (unit_id, name, head_of_department, office_location) VALUES (2, 'Backend', 'Bob Jones', 'Building B');
INSERT INTO users_profiles (department_id, username, full_name, email, salary_level) VALUES (1, 'asmith', 'Alice Smith', 'asmith@company.com', 5);
INSERT INTO users_profiles (department_id, username, full_name, email, salary_level) VALUES (2, 'bjones', 'Bob Jones', 'bjones@company.com', 6);
INSERT INTO projects (owner_id, title, summary, start_date, status) VALUES (1, 'Supply Chain Upgrade', 'Modernizing the supply chain', '2023-01-01', 'In Progress');
INSERT INTO projects (owner_id, title, summary, start_date, status) VALUES (2, 'Cloud Migration', 'Moving servers to AWS', '2023-02-01', 'Planned');
INSERT INTO project_members (project_id, user_id, role_description, joined_date) VALUES (1, 1, 'Lead', '2023-01-01');
INSERT INTO project_members (project_id, user_id, role_description, joined_date) VALUES (2, 2, 'Lead', '2023-02-01');
INSERT INTO project_tasks (project_id, assignee_id, task_name, estimated_hours, status) VALUES (1, 1, 'Requirements Gathering', 40, 'Completed');
INSERT INTO project_tasks (project_id, assignee_id, task_name, estimated_hours, status) VALUES (2, 2, 'Design Docs', 80, 'In Progress');
ALTER TABLE organizational_units ADD COLUMN internal_note TEXT;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE organizational_units ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_members ADD COLUMN access_level INT;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE organizational_units ADD COLUMN head_office_address TEXT;
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level INT;
ALTER TABLE project_members ADD COLUMN certification_held BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_id INT;
ALTER TABLE organizational_units ADD COLUMN founding_year INT;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE users_profiles ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN project_history_count INT;
ALTER TABLE project_tasks ADD COLUMN audit_trail_json TEXT;
ALTER TABLE organizational_units ADD COLUMN iso_standard_compliant BOOLEAN;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN roadmap_link VARCHAR(500);
ALTER TABLE project_members ADD COLUMN assigned_seat_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_score INT;
ALTER TABLE organizational_units ADD COLUMN external_reporting_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN printer_ip VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN personal_web_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN training_completed_date DATE;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE organizational_units ADD COLUMN region_manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN inventory_count INT;
ALTER TABLE users_profiles ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN last_audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN escalation_contact VARCHAR(255);
ALTER TABLE organizational_units ADD COLUMN sustainability_rating INT;
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN home_office_city VARCHAR(100);
ALTER TABLE projects ADD COLUMN billing_department_id INT;
ALTER TABLE project_members ADD COLUMN entry_exit_badge_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE organizational_units ADD COLUMN sector_type VARCHAR(100);
ALTER TABLE departments ADD COLUMN fire_safety_contact VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN bio_summary TEXT;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN disciplinary_record_count INT;
ALTER TABLE project_tasks ADD COLUMN bug_tracker_id VARCHAR(50);
ALTER TABLE organizational_units ADD COLUMN office_capacity INT;
ALTER TABLE departments ADD COLUMN parking_zone VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN parent_project_id INT;
ALTER TABLE project_members ADD COLUMN previous_role_id INT;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50)