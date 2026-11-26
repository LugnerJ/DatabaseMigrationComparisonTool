DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    role_type TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_bio TEXT
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name TEXT NOT NULL,
    owner_id INT REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    status TEXT,
    priority INT
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assignment_date DATE,
    hours_allocated INT
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    completion_percentage INT
);
GRANT SELECT, INSERT, UPDATE ON departments TO service_user;
GRANT SELECT, INSERT, UPDATE ON users TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO users (user_id, username, email, department_id, role_type, profile_bio) VALUES (1, 'admin_user', 'admin@corp.com', 1, 'admin', 'System Administrator');
INSERT INTO users (user_id, username, email, department_id, role_type, profile_bio) VALUES (2, 'dev_lead', 'lead@corp.com', 1, 'lead', 'Lead Developer');
INSERT INTO projects (project_id, project_name, owner_id, start_date, end_date, status, priority) VALUES (101, 'Migration Alpha', 1, '2023-01-01', '2024-01-01', 'active', 1);
INSERT INTO projects (project_id, project_name, owner_id, start_date, end_date, status, priority) VALUES (102, 'Brand Refresh', 2, '2023-06-01', '2024-06-01', 'pending', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, due_date, completion_percentage) VALUES (1001, 101, 2, 'Setup Schema', '2023-02-01', 100);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, due_date, completion_percentage) VALUES (1002, 101, 1, 'Data Validation', '2023-03-01', 50);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, due_date, completion_percentage) VALUES (1003, 102, 2, 'Market Research', '2023-07-01', 25);
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN street_address TEXT;
ALTER TABLE users ADD COLUMN city TEXT;
ALTER TABLE users ADD COLUMN zip_code TEXT;
ALTER TABLE projects ADD COLUMN complexity_score INT;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE departments ADD COLUMN manager_name TEXT;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_members ADD COLUMN role_description TEXT;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN repo_url TEXT;
ALTER TABLE users ADD COLUMN twitter_handle TEXT;
ALTER TABLE users ADD COLUMN github_username TEXT;
ALTER TABLE users ADD COLUMN slack_id TEXT;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN region_code TEXT;
ALTER TABLE departments ADD COLUMN tax_id TEXT;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE departments ADD COLUMN website_url TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_factor TEXT;
ALTER TABLE projects ADD COLUMN milestones_met INT;
ALTER TABLE projects ADD COLUMN phase_name TEXT;
ALTER TABLE project_tasks ADD COLUMN approval_status TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT REFERENCES users(user_id);
ALTER TABLE project_members ADD COLUMN access_level TEXT;
ALTER TABLE project_members ADD COLUMN join_code TEXT;
ALTER TABLE users ADD COLUMN seniority_level TEXT;
ALTER TABLE users ADD COLUMN certification_status TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT;
ALTER TABLE users ADD COLUMN work_shift TEXT;
ALTER TABLE departments ADD COLUMN operating_hours TEXT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN building_name TEXT;
ALTER TABLE departments ADD COLUMN secondary_contact TEXT;
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE projects ADD COLUMN stakeholder_group TEXT;
ALTER TABLE projects ADD COLUMN meeting_cadence TEXT;
ALTER TABLE projects ADD COLUMN reporting_frequency TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_points INT;
ALTER TABLE project_tasks ADD COLUMN skill_required TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN quality_gate_score INT;
ALTER TABLE project_members ADD COLUMN invitation_sent_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN accepted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN note_from_manager TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_number TEXT;
ALTER TABLE users ADD COLUMN badge_number TEXT;
ALTER TABLE users ADD COLUMN access_card_id TEXT;
ALTER TABLE departments ADD COLUMN external_partner_name TEXT;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN payroll_system_id TEXT;
ALTER TABLE departments ADD COLUMN headcount_limit INT;
ALTER TABLE projects ADD COLUMN total_spend NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN roi_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN client_segment TEXT;
ALTER TABLE projects ADD COLUMN service_level_agreement_type TEXT;
ALTER TABLE project_tasks ADD COLUMN automated_test_result TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_env TEXT;
ALTER TABLE project_tasks ADD COLUMN ticket_reference_id TEXT;
ALTER TABLE project_tasks ADD COLUMN legacy_system_ref TEXT;
ALTER TABLE project_members ADD COLUMN vacation_overlap_alert BOOLEAN;
ALTER TABLE project_members ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE project_members ADD COLUMN equipment_issued_date DATE;
ALTER TABLE project_members ADD COLUMN security_clearance_level TEXT;