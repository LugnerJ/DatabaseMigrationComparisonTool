DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_viewer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    location_code VARCHAR(10),
    head_of_department VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_floor INT
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INT REFERENCES departments(id),
    status VARCHAR(50),
    role_level INT,
    last_login TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE,
    security_clearance INT DEFAULT 0
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT,
    manager_id INT REFERENCES users(id),
    budget_allocated NUMERIC(15, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    tags TEXT[]
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    estimated_hours FLOAT,
    actual_hours FLOAT,
    status VARCHAR(50),
    created_by INT REFERENCES users(id),
    priority_label VARCHAR(20)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_level VARCHAR(20)
);
CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    user_id INT REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completion_confirmed BOOLEAN DEFAULT FALSE
);
CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
INSERT INTO departments (name, budget, location_code, head_of_department, office_floor) VALUES ('Engineering', 5000000.00, 'ENG-01', 'Alice Smith', 3);
INSERT INTO departments (name, budget, location_code, head_of_department, office_floor) VALUES ('Human Resources', 1200000.00, 'HR-01', 'Bob Jones', 1);
INSERT INTO users (username, email, department_id, status, role_level, is_verified) VALUES ('admin_user', 'admin@company.com', 1, 'active', 10, TRUE);
INSERT INTO users (username, email, department_id, status, role_level, is_verified) VALUES ('dev_user', 'dev@company.com', 1, 'active', 5, TRUE);
INSERT INTO projects (title, description, start_date, priority, manager_id, budget_allocated) VALUES ('Migration Alpha', 'System database migration', '2023-01-01', 1, 1, 10000.00);
INSERT INTO tasks (project_id, title, description, deadline, estimated_hours, status, created_by) VALUES (1, 'Setup Tables', 'Initial schema creation', '2023-12-31', 40.0, 'todo', 1);
INSERT INTO tasks (project_id, title, description, deadline, estimated_hours, status, created_by) VALUES (1, 'User Auth', 'Implement security', '2023-12-31', 80.0, 'in-progress', 2);
INSERT INTO project_members (project_id, user_id, permission_level) VALUES (1, 1, 'admin');
INSERT INTO project_members (project_id, user_id, permission_level) VALUES (1, 2, 'member');
INSERT INTO task_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO task_assignments (task_id, user_id) VALUES (2, 2);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_phone_extension INT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_level INT;
ALTER TABLE tasks ADD COLUMN blocker_id INT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE task_assignments ADD COLUMN note TEXT;
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE users ADD COLUMN nickname VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN last_modified_by INT;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN hours_spent FLOAT;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE tasks ADD COLUMN milestone_id INT;
ALTER TABLE project_members ADD COLUMN access_granted_at TIMESTAMP;
ALTER TABLE task_assignments ADD COLUMN review_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_taxable BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN timezone VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN work_email VARCHAR(255);
ALTER TABLE task_assignments ADD COLUMN priority_modifier INT;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(255);
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE task_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_number INT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN development_stage VARCHAR(50);
ALTER TABLE tasks ADD COLUMN regression_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE task_assignments ADD COLUMN feedback_score INT;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(255);
ALTER TABLE users ADD COLUMN mailing_address TEXT;
ALTER TABLE projects ADD COLUMN security_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN department_access_id INT;
ALTER TABLE task_assignments ADD COLUMN assigned_role VARCHAR(100);
ALTER TABLE departments ADD COLUMN capacity INT;
ALTER TABLE users ADD COLUMN security_question_1 VARCHAR(255);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE task_assignments ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_level INT;
ALTER TABLE users ADD COLUMN security_question_2 VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN skills_list TEXT;
ALTER TABLE task_assignments ADD COLUMN team_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE project_members ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN internal_memo TEXT;
ALTER TABLE departments ADD COLUMN audit_date TIMESTAMP;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN legal_clearance_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_score INT;
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN performance_notes TEXT;
ALTER TABLE departments ADD COLUMN facility_type VARCHAR(50);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_members ADD COLUMN team_lead_id INT;
ALTER TABLE task_assignments ADD COLUMN deployment_status VARCHAR(50)