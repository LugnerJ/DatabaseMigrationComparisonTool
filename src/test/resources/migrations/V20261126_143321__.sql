DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    bio TEXT,
    phone_number VARCHAR(20),
    employment_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users_profiles(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_profiles(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER DEFAULT 0
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT developer_role TO app_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Product', 'PRD');
INSERT INTO departments (name, code) VALUES ('HR', 'HRM');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');

INSERT INTO users_profiles (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users_profiles (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO users_profiles (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 2);
INSERT INTO users_profiles (username, email, department_id) VALUES ('david', 'david@company.com', 3);
INSERT INTO users_profiles (username, email, department_id) VALUES ('eve', 'eve@company.com', 2);

INSERT INTO projects (name, owner_id, budget, status) VALUES ('Migration V1', 1, 50000.00, 'in-progress');
INSERT INTO projects (name, owner_id, budget, status) VALUES ('Cloud Infra', 2, 120000.00, 'planning');
INSERT INTO projects (name, owner_id, budget, status) VALUES ('UI Overhaul', 3, 75000.00, 'completed');

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Schema design', 1, 'done');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Data migration', 1, 'in-progress');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (2, 2, 'K8s cluster setup', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (3, 3, 'Design tokens', 3, 'done');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (3, 5, 'Component library', 2, 'done');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN language_preference VARCHAR(10) DEFAULT 'en';
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER DEFAULT 100;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN audit_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES users_profiles(id);
ALTER TABLE project_tasks ADD COLUMN architecture_doc_url VARCHAR(500);
ALTER TABLE users_profiles ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN jira_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN github_username VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_members ADD COLUMN skills TEXT[];
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_logic TEXT;
ALTER TABLE project_tasks ADD COLUMN rollback_script_path VARCHAR(500);
ALTER TABLE users_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN years_of_experience INTEGER;
ALTER TABLE users_profiles ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN work_hours_per_week INTEGER;
ALTER TABLE project_members ADD COLUMN direct_report_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholders TEXT[];
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN performance_impact_metric VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN primary_device_type VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;