DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_editor;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 1)
);
CREATE TABLE task_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(100),
    PRIMARY KEY (project_id, user_id)
);
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_editor;
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Design', 'Building B', 250000.00);
INSERT INTO users_profiles (user_id, username, email, dept_id, bio) VALUES (101, 'alice_eng', 'alice@company.com', 1, 'Senior Backend Developer');
INSERT INTO users_profiles (user_id, username, email, dept_id, bio) VALUES (102, 'bob_design', 'bob@company.com', 2, 'Lead UI Designer');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (5001, 'Migration Alpha', '2023-01-01', '2023-12-31', 101, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (5002, 'UI Revamp', '2023-06-01', '2023-09-01', 102, 'Active');
INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (9001, 5001, 'Setup DB schemas', 1, 10.5);
INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (9002, 5001, 'Optimize queries', 2, 20.0);
INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (9003, 5002, 'Design wireframes', 1, 15.0);
INSERT INTO task_assignments (assignment_id, task_id, user_id) VALUES (1, 9001, 101);
INSERT INTO task_assignments (assignment_id, task_id, user_id) VALUES (2, 9002, 101);
INSERT INTO task_assignments (assignment_id, task_id, user_id) VALUES (3, 9003, 102);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (5001, 101, 'Lead');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (5002, 102, 'Lead');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES users_profiles(user_id);
ALTER TABLE task_assignments ADD COLUMN comment_notes TEXT;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE users_profiles ALTER COLUMN username SET NOT NULL;
ALTER TABLE users_profiles ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN audit_log_id INTEGER;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN classification VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE task_assignments ADD COLUMN hours_spent NUMERIC(5, 1);
ALTER TABLE project_members ADD COLUMN permission_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE tasks ADD COLUMN recurrence_pattern VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN status_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN effort_estimate NUMERIC(5, 1);
ALTER TABLE task_assignments ADD COLUMN work_phase VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_external BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE users_profiles ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN goal_statement TEXT;
ALTER TABLE tasks ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE task_assignments ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_members ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE tasks ADD COLUMN owner_id INTEGER REFERENCES users_profiles(user_id);
ALTER TABLE task_assignments ADD COLUMN start_timestamp TIMESTAMP;
ALTER TABLE project_members ADD COLUMN seniority_rank INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_ref_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN end_timestamp TIMESTAMP;
ALTER TABLE project_members ADD COLUMN group_id INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN folder_path TEXT;
ALTER TABLE tasks ADD COLUMN category_type VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE departments ADD COLUMN tax_identifier VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN display_order INTEGER;
ALTER TABLE task_assignments ADD COLUMN submission_date DATE;
ALTER TABLE project_members ADD COLUMN secondary_role VARCHAR(100);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blockers_count INTEGER;
ALTER TABLE task_assignments ADD COLUMN is_remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE tasks ADD COLUMN quality_control_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN access_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN platform_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_members ADD COLUMN vacation_days_balance INTEGER;
ALTER TABLE departments ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE users_profiles ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN skills_assessment_id INTEGER;
ALTER TABLE departments ADD COLUMN safety_protocol_version VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN security_question VARCHAR(255);
ALTER TABLE projects ADD COLUMN server_cluster_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE task_assignments ADD COLUMN invoice_reference VARCHAR(50);
ALTER TABLE project_members ADD COLUMN probation_end_date DATE;
ALTER TABLE departments ADD COLUMN vendor_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE projects ADD COLUMN database_schema_version VARCHAR(20);
ALTER TABLE tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE task_assignments ADD COLUMN approval_id INTEGER;
ALTER TABLE project_members ADD COLUMN contract_id INTEGER;
ALTER TABLE departments ADD COLUMN management_level_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN active_session_count INTEGER;
ALTER TABLE projects ADD COLUMN service_level_agreement VARCHAR(50);
ALTER TABLE tasks ADD COLUMN exception_handling_rule TEXT;
ALTER TABLE task_assignments ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;