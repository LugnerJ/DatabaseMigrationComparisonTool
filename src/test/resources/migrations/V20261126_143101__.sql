DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS guest_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    employment_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER DEFAULT 1
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    estimated_end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    priority_level INTEGER DEFAULT 1,
    description TEXT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'OPEN'
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER guest_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO guest_user;
GRANT SELECT ON projects TO guest_user;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 1000000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 750000.00);
INSERT INTO users (username, email, department_id, first_name, last_name) VALUES ('john_doe', 'john@company.com', 1, 'John', 'Doe');
INSERT INTO users (username, email, department_id, first_name, last_name) VALUES ('jane_smith', 'jane@company.com', 1, 'Jane', 'Smith');
INSERT INTO projects (project_name, start_date, manager_id, description) VALUES ('Alpha Build', '2023-01-01', 1, 'Initial core development');
INSERT INTO projects (project_name, start_date, manager_id, description) VALUES ('Beta Release', '2023-06-01', 2, 'Feature enhancements');
INSERT INTO project_tasks (project_id, task_title, task_description, assigned_to, status) VALUES (1, 'Setup DB', 'Initialize PostgreSQL clusters', 1, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_title, task_description, assigned_to, status) VALUES (1, 'API Design', 'Design REST endpoints', 2, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_title, task_description, assigned_to, status) VALUES (2, 'Frontend UI', 'Implement dashboard', 2, 'OPEN');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Database setup complete');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Started working on endpoints');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 2, 'Frontend Lead');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER DEFAULT 5;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES users(id);
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN project_role_level INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN hidden_from_client BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_rating VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_timestamp TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parking_available BOOLEAN;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN feedback_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN report_reason VARCHAR(255);
ALTER TABLE users ADD COLUMN mailing_address TEXT;
ALTER TABLE users ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN internal_rate_of_return NUMERIC(10, 4);
ALTER TABLE project_assignments ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN elevator_access BOOLEAN;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN testing_phase_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE users ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap BOOLEAN;
ALTER TABLE departments ADD COLUMN service_level_agreement VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN patch_version_required BOOLEAN;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_size_bytes BIGINT;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN remote_work_permitted BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN DEFAULT FALSE;