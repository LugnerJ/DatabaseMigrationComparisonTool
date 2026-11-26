DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    bio TEXT,
    last_login TIMESTAMP,
    birth_date DATE,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments, user_profiles, projects, project_members, project_tasks TO manager_role;
GRANT SELECT ON departments, user_profiles, projects, project_members, project_tasks TO employee_role;
GRANT manager_role TO app_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Sales', 'SAL');

INSERT INTO user_profiles (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('bob_mkt', 'bob@company.com', 2);
INSERT INTO user_profiles (username, email, department_id) VALUES ('charlie_hr', 'charlie@company.com', 3);

INSERT INTO projects (title, description, start_date, budget, status) VALUES ('System Migration', 'Database migration project', '2023-01-01', 50000.00, 'In Progress');
INSERT INTO projects (title, description, start_date, budget, status) VALUES ('Brand Refresh', 'Update company logo', '2023-02-15', 20000.00, 'Planned');

INSERT INTO project_tasks (project_id, task_name, priority, deadline, estimated_hours) VALUES (1, 'Schema Design', 1, '2023-03-01', 40);
INSERT INTO project_tasks (project_id, task_name, priority, deadline, estimated_hours) VALUES (1, 'Data Import', 2, '2023-04-01', 60);
INSERT INTO project_tasks (project_id, task_name, priority, deadline, estimated_hours) VALUES (2, 'Design Draft', 1, '2023-05-01', 20);

ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE user_profiles ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES user_profiles(id);
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES user_profiles(id);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES user_profiles(id);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE user_profiles ADD COLUMN seniority_years INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES user_profiles(id);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE user_profiles ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN certification_date DATE;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN bug_reference_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE departments ADD COLUMN management_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN profit_center_id VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN skill_set_array TEXT;
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE user_profiles ADD COLUMN disciplinary_record TEXT;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE project_tasks ADD COLUMN effort_variance_pct NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN workspace_id INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE user_profiles ADD COLUMN entry_exam_score NUMERIC(4, 2);
ALTER TABLE projects ADD COLUMN quality_assurance_pass BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN salary_band VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE user_profiles ADD COLUMN background_check_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN testing_phase_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN project_logo_blob_ref VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);