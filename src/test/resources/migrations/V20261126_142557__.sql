DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS viewer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    role VARCHAR(50),
    active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours NUMERIC(10, 2),
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO admin_user;

GRANT SELECT ON departments TO viewer_user;
GRANT SELECT ON users TO viewer_user;
GRANT SELECT ON projects TO viewer_user;
GRANT SELECT ON project_members TO viewer_user;
GRANT SELECT ON project_tasks TO viewer_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Research', 450000.00);
INSERT INTO departments (name, budget) VALUES ('Support', 150000.00);

INSERT INTO users (username, email, full_name, role) VALUES ('alice_eng', 'alice@example.com', 'Alice Engineer', 'Manager');
INSERT INTO users (username, email, full_name, role) VALUES ('bob_mark', 'bob@example.com', 'Bob Marketer', 'Lead');
INSERT INTO users (username, email, full_name, role) VALUES ('charlie_ops', 'charlie@example.com', 'Charlie Ops', 'Associate');
INSERT INTO users (username, email, full_name, role) VALUES ('diana_res', 'diana@example.com', 'Diana Researcher', 'Principal');
INSERT INTO users (username, email, full_name, role) VALUES ('edward_supp', 'edward@example.com', 'Edward Support', 'Junior');

INSERT INTO projects (department_id, name, description, status) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to cloud', 'In Progress');
INSERT INTO projects (department_id, name, description, status) VALUES (2, 'Brand Refresh', 'New logo and color scheme', 'Planning');
INSERT INTO projects (department_id, name, description, status) VALUES (3, 'Logistics AI', 'Optimize delivery routes', 'In Progress');
INSERT INTO projects (department_id, name, description, status) VALUES (4, 'Deep Learning', 'Neural network experimentation', 'Active');
INSERT INTO projects (department_id, name, description, status) VALUES (5, 'User Portal', 'Upgrade help desk portal', 'On Hold');

INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (1, 1, 'Architecture Design', 1, 40.00);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (1, 1, 'Server Setup', 2, 20.00);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (2, 2, 'Design Draft', 1, 30.00);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (3, 3, 'Data Cleaning', 2, 50.00);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (4, 4, 'Research Paper', 3, 100.00);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (5, 5, 'UI Mockups', 1, 15.00);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN salary NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_worked NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN iso_code VARCHAR(10);
ALTER TABLE users ADD COLUMN gender VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN target_budget NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_office_id INTEGER;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE users ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE users ADD COLUMN home_address TEXT;
ALTER TABLE users ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN is_subsidiary BOOLEAN;
ALTER TABLE users ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE users ADD COLUMN jira_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependency_ids TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN fiscal_year_end INTEGER;
ALTER TABLE users ADD COLUMN internal_rank INTEGER;
ALTER TABLE users ADD COLUMN probation_end_date DATE;
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE departments ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE users ADD COLUMN access_level_id INTEGER;
ALTER TABLE users ADD COLUMN work_shift VARCHAR(50);
ALTER TABLE projects ADD COLUMN board_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE users ADD COLUMN time_zone_offset INTEGER;
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE users ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE users ADD COLUMN emergency_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN alias_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE users ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN hardware_assigned VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE departments ADD COLUMN overhead_percentage NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN medical_condition_alert VARCHAR(255);
ALTER TABLE users ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE users ADD COLUMN personal_web_url VARCHAR(500);
ALTER TABLE users ADD COLUMN skills_list TEXT;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users ADD COLUMN parking_spot_id VARCHAR(50);
ALTER TABLE users ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE users ADD COLUMN education_level VARCHAR(100);
ALTER TABLE users ADD COLUMN certification_list TEXT;
ALTER TABLE projects ADD COLUMN client_industry VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN testing_requirements TEXT;
ALTER TABLE departments ADD COLUMN internal_phone_ext INTEGER;
ALTER TABLE users ADD COLUMN hobbies_list TEXT;
ALTER TABLE users ADD COLUMN blood_type VARCHAR(10);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN original_due_date DATE;
ALTER TABLE departments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN library_card_number VARCHAR(100);
ALTER TABLE users ADD COLUMN favorite_food VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_website_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN testing_status VARCHAR(50)