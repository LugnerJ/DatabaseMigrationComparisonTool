DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS application_user;

CREATE TABLE company_departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(user_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assigned VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    due_date TIMESTAMP,
    complexity_score INTEGER,
    remarks TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON company_departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;

INSERT INTO company_departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO company_departments (department_id, name, location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO user_profiles (user_id, username, email, department_id) VALUES (101, 'john_doe', 'john@example.com', 1);
INSERT INTO user_profiles (user_id, username, email, department_id) VALUES (102, 'jane_smith', 'jane@example.com', 1);
INSERT INTO projects (project_id, title, manager_id, priority_level) VALUES (1001, 'Migration Alpha', 101, 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, complexity_score) VALUES (5001, 1001, 102, 'Database Design', 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, complexity_score) VALUES (5002, 1001, 101, 'Indexing', 5);

ALTER TABLE user_profiles ADD COLUMN internal_rating INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE company_departments ADD COLUMN manager_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE user_profiles ADD COLUMN salary_level INTEGER;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN project_role_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN office_desk_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE company_departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE company_departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN certification_date DATE;
ALTER TABLE projects ADD COLUMN technical_debt_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN completion_log TEXT;
ALTER TABLE company_departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN client_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN risk_assessment_score INTEGER;