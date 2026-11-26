DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS junior_dev;
DROP ROLE IF EXISTS senior_dev;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    experience_years INTEGER,
    status VARCHAR(20),
    hired_date DATE,
    metadata_info TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    lead_id INTEGER REFERENCES user_profiles(id),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    description TEXT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_user_id INTEGER REFERENCES user_profiles(id),
    estimated_hours INTEGER,
    difficulty_level INTEGER,
    tags TEXT[],
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE analyst_role;
CREATE ROLE junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE ROLE senior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON user_profiles TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO junior_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO senior_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO senior_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO senior_dev;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Analytics', 'ANA', 250000.00);
INSERT INTO user_profiles (username, email, department_id, experience_years, status) VALUES ('dev_one', 'dev1@company.com', 1, 3, 'ACTIVE');
INSERT INTO user_profiles (username, email, department_id, experience_years, status) VALUES ('lead_one', 'lead1@company.com', 1, 10, 'ACTIVE');
INSERT INTO projects (name, lead_id, start_date, priority, description) VALUES ('Migration Project', 2, '2023-01-01', 5, 'Heavy data lifting');
INSERT INTO project_tasks (project_id, task_name, assigned_user_id, estimated_hours, difficulty_level) VALUES (1, 'Schema Design', 1, 40, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_user_id, estimated_hours, difficulty_level) VALUES (1, 'Data Import', 1, 20, 2);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Project Lead');
ALTER TABLE departments ADD COLUMN internal_note TEXT;
ALTER TABLE departments ADD COLUMN audit_trail_id UUID;
ALTER TABLE user_profiles ADD COLUMN bio TEXT;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES user_profiles(id);
ALTER TABLE project_assignments ADD COLUMN efficiency_score INTEGER;
INSERT INTO departments (name, code, budget, internal_note) VALUES ('QA', 'QA01', 150000.00, 'Quality assurance team');
INSERT INTO user_profiles (username, email, department_id, experience_years, status, bio) VALUES ('qa_tester', 'qa@company.com', 3, 2, 'ACTIVE', 'Focus on integration tests');
INSERT INTO projects (name, lead_id, start_date, priority, description, budget_estimate) VALUES ('Security Audit', 2, '2023-06-01', 10, 'Pentesting system', 50000.00);
INSERT INTO project_tasks (project_id, task_name, assigned_user_id, estimated_hours, difficulty_level, due_date) VALUES (2, 'Dependency Check', 1, 15, 1, '2023-07-01');
INSERT INTO project_assignments (project_id, user_id, role_description, efficiency_score) VALUES (2, 1, 'Tester', 95);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
INSERT INTO departments (name, code, budget) VALUES ('Operations', 'OPS', 400000.00);
INSERT INTO user_profiles (username, email, department_id, experience_years, status) VALUES ('ops_guy', 'ops@company.com', 4, 5, 'ACTIVE');
INSERT INTO projects (name, lead_id, start_date, priority, description) VALUES ('Infrastructure Update', 2, '2023-09-01', 8, 'Server migration');
INSERT INTO project_tasks (project_id, task_name, assigned_user_id, estimated_hours, difficulty_level) VALUES (3, 'Patching', 3, 10, 2);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 3, 'Operator');
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(10);
INSERT INTO departments (name, code, budget, region_code) VALUES ('Sales', 'SAL', 600000.00, 'US');
INSERT INTO user_profiles (username, email, department_id, experience_years, status) VALUES ('sales_lead', 'sales@company.com', 5, 8, 'ACTIVE');
INSERT INTO projects (name, lead_id, start_date, priority, description) VALUES ('Q4 Goal Setting', 2, '2023-10-01', 6, 'Sales targets');
INSERT INTO project_tasks (project_id, task_name, assigned_user_id, estimated_hours, difficulty_level) VALUES (4, 'Forecasting', 4, 50, 4);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (4, 4, 'Sales Strategist');
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN git_repository_link TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE;