DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15, 2) DEFAULT 0.00,
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget DECIMAL(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft'
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO users (username, email, account_balance) VALUES ('admin', 'admin@system.com', 1000.00);
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Alpha Project', 'Core architecture', 50000.00);
INSERT INTO project_tasks (project_id, assigned_to, title, details, estimated_hours) VALUES (1, 1, 'Initialize Database', 'Setup schemas', 20);
INSERT INTO project_tasks (project_id, assigned_to, title, details, estimated_hours) VALUES (1, 1, 'API Design', 'Define endpoints', 40);
INSERT INTO project_tasks (project_id, assigned_to, title, details, estimated_hours) VALUES (1, 1, 'Auth Integration', 'Implement JWT', 30);
INSERT INTO project_tasks (project_id, assigned_to, title, details, estimated_hours) VALUES (1, 1, 'Testing', 'Unit tests', 15);
INSERT INTO project_tasks (project_id, assigned_to, title, details, estimated_hours) VALUES (1, 1, 'Deployment', 'CI/CD pipeline', 10);
INSERT INTO project_tasks (project_id, assigned_to, title, details, estimated_hours) VALUES (1, 1, 'Documentation', 'Draft API docs', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, details, estimated_hours) VALUES (1, 1, 'Frontend UI', 'Dashboard', 50);
INSERT INTO project_tasks (project_id, assigned_to, title, details, estimated_hours) VALUES (1, 1, 'Theme Engine', 'CSS variables', 10);
INSERT INTO project_tasks (project_id, assigned_to, title, details, estimated_hours) VALUES (1, 1, 'State Management', 'Redux setup', 25);
INSERT INTO project_tasks (project_id, assigned_to, title, details, estimated_hours) VALUES (1, 1, 'Logger', 'Winston integration', 5);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_members ADD COLUMN permissions_mask INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE users ADD COLUMN country VARCHAR(50);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_tasks ADD COLUMN effort_units VARCHAR(20) DEFAULT 'hours';
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE users ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN locked_until TIMESTAMP;
ALTER TABLE projects ADD COLUMN currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE users ADD COLUMN social_login_provider VARCHAR(50);
ALTER TABLE users ADD COLUMN social_id VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE users ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE users ADD COLUMN invited_by_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN escalation_level INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN profile_settings TEXT;
ALTER TABLE users ADD COLUMN notification_preferences TEXT;
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE users ADD COLUMN gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE users ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(project_id);
ALTER TABLE project_tasks ADD COLUMN estimated_cost DECIMAL(15, 2);
ALTER TABLE users ADD COLUMN workplace_address VARCHAR(255);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN site_location VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN external_reference VARCHAR(255);
ALTER TABLE users ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE users ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE projects ADD COLUMN kickoff_meeting_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE users ADD COLUMN education_level VARCHAR(50);
ALTER TABLE users ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE users ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE users ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE users ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE users ADD COLUMN remote_work_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN hardware_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN marketing_campaign VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE users ADD COLUMN project_experience_years INTEGER;
ALTER TABLE users ADD COLUMN availability_percent INTEGER DEFAULT 100;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN bug_severity VARCHAR(20);
ALTER TABLE users ADD COLUMN last_promotion_date DATE;
ALTER TABLE users ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_index INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN team_id INTEGER;
ALTER TABLE users ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN retest_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN contract_end_date DATE;
ALTER TABLE users ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN carbon_footprint_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE users ADD COLUMN workspace_id INTEGER;
ALTER TABLE users ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN operational_cost DECIMAL(15, 2);
ALTER TABLE project_tasks ADD COLUMN rollback_plan TEXT;
ALTER TABLE users ADD COLUMN medical_clearance_date DATE;
ALTER TABLE users ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_assurance_lead_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN final_output_url VARCHAR(500);