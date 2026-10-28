DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    location_code INT,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    manager_name VARCHAR(100),
    office_floor INT
);
CREATE TABLE profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(150),
    phone_number VARCHAR(20),
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    is_verified BOOLEAN DEFAULT FALSE,
    avatar_url VARCHAR(500),
    preferences TEXT,
    department_id INT REFERENCES departments(id)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    slug VARCHAR(255) UNIQUE NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority INT DEFAULT 1,
    status VARCHAR(50),
    owner_id INT REFERENCES profiles(id),
    budget_allocated NUMERIC(15, 2),
    notes TEXT,
    tags TEXT[]
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    profile_id INT REFERENCES profiles(id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INT DEFAULT 1
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES profiles(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INT DEFAULT 0,
    estimated_hours INT,
    actual_hours INT,
    milestone_name VARCHAR(100),
    internal_ref VARCHAR(50)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO departments (name, budget, location_code, description, manager_name, office_floor) 
VALUES ('Engineering', 500000.00, 101, 'Core Product Development', 'Alice Smith', 3);
INSERT INTO departments (name, budget, location_code, description, manager_name, office_floor) 
VALUES ('Marketing', 250000.00, 202, 'Brand Management', 'Bob Jones', 2);
INSERT INTO departments (name, budget, location_code, description, manager_name, office_floor) 
VALUES ('Operations', 150000.00, 303, 'Logistics and Support', 'Charlie Brown', 1);
INSERT INTO profiles (username, email, full_name, bio, department_id) 
VALUES ('jsmith', 'jsmith@example.com', 'John Smith', 'Senior Developer', 1);
INSERT INTO profiles (username, email, full_name, bio, department_id) 
VALUES ('kjohnson', 'kjohnson@example.com', 'Karen Johnson', 'Marketing Director', 2);
INSERT INTO projects (title, slug, start_date, priority, status, budget_allocated) 
VALUES ('Cloud Migration', 'cloud-migration-2024', '2024-01-01', 5, 'IN_PROGRESS', 100000.00);
INSERT INTO projects (title, slug, start_date, priority, status, budget_allocated) 
VALUES ('Brand Overhaul', 'brand-2024', '2024-03-15', 3, 'PLANNING', 50000.00);
INSERT INTO project_tasks (project_id, title, description, complexity_score, estimated_hours) 
VALUES (1, 'Database Refactor', 'Rewrite storage layer', 8, 40);
INSERT INTO project_tasks (project_id, title, description, complexity_score, estimated_hours) 
VALUES (1, 'API Documentation', 'Update Swagger docs', 3, 10);
INSERT INTO project_tasks (project_id, title, description, complexity_score, estimated_hours) 
VALUES (2, 'Market Analysis', 'Review competitors', 5, 20);
ALTER TABLE profiles ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN version INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE profiles ADD COLUMN salary_level INT;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN last_active TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN error_count INT DEFAULT 0;
ALTER TABLE profiles ADD COLUMN external_id UUID;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN comments TEXT;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(30);
ALTER TABLE departments ADD COLUMN site_id INT;
ALTER TABLE profiles ADD COLUMN security_level INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_team_id INT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE profiles ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN creation_reason TEXT;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_id INT;
ALTER TABLE profiles ADD COLUMN active_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE profiles ADD COLUMN portal_access BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE departments ADD COLUMN building_id INT;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE profiles ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE departments ADD COLUMN service_level_agreement VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN incident_priority INT;
ALTER TABLE profiles ADD COLUMN department_alias VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN team_capacity INT;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automated_test_result VARCHAR(20);
ALTER TABLE profiles ADD COLUMN profile_visibility_mode VARCHAR(20);
ALTER TABLE projects ADD COLUMN engagement_type VARCHAR(30);
ALTER TABLE departments ADD COLUMN primary_product_line VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN temp_access_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_head_id INT;
ALTER TABLE project_tasks ADD COLUMN performance_metric_id INT;
ALTER TABLE profiles ADD COLUMN office_id INT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN environmental_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE profiles ADD COLUMN session_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_id INT;
ALTER TABLE departments ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN profile_theme VARCHAR(20);
ALTER TABLE projects ADD COLUMN industry_sector VARCHAR(50);
ALTER TABLE departments ADD COLUMN sector_id INT;
ALTER TABLE project_tasks ADD COLUMN task_owner_role VARCHAR(50);
ALTER TABLE profiles ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN reporting_line_manager VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_execution_id VARCHAR(100)