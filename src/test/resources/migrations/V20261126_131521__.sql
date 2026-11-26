DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    preferences_theme VARCHAR(50),
    department_code VARCHAR(10),
    employee_grade INTEGER,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER,
    status VARCHAR(50),
    priority_level INTEGER,
    region_code VARCHAR(5),
    description TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    notes TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE,
    weekly_capacity_hours INTEGER,
    access_level VARCHAR(20),
    reporting_line_id INTEGER,
    is_lead BOOLEAN,
    skills_used TEXT
);
GRANT SELECT, INSERT, UPDATE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_members TO application_user;
GRANT SELECT ON TABLE users TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE tasks TO reporting_user;
GRANT SELECT ON TABLE project_members TO reporting_user;
INSERT INTO users (user_id, username, email, created_at) VALUES (1, 'admin', 'admin@example.com', CURRENT_TIMESTAMP);
INSERT INTO users (user_id, username, email, created_at) VALUES (2, 'dev_lead', 'lead@example.com', CURRENT_TIMESTAMP);
INSERT INTO projects (project_id, project_name, start_date, budget, manager_id) VALUES (101, 'Alpha Migration', '2023-01-01', 50000.00, 1);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, complexity_score) VALUES (5001, 101, 2, 'Setup DB', 5);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, complexity_score) VALUES (5002, 101, 2, 'Auth Config', 8);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, complexity_score) VALUES (5003, 101, 2, 'API Routing', 3);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, complexity_score) VALUES (5004, 101, 2, 'Log Setup', 2);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, complexity_score) VALUES (5005, 101, 2, 'Queue Setup', 6);
INSERT INTO project_members (project_id, user_id, role_name, joined_date) VALUES (101, 2, 'Developer', '2023-01-02');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN external_id VARCHAR(100);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE users ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN accounting_gl_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE projects ADD COLUMN kpi_target_value NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate_points INTEGER;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN git_branch_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN project_mentor_id INTEGER;
ALTER TABLE project_members ADD COLUMN work_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN onboarding_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN laptop_assigned_id VARCHAR(50);
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(400);
ALTER TABLE tasks ALTER COLUMN task_name TYPE VARCHAR(400);
ALTER TABLE project_members ALTER COLUMN role_name TYPE VARCHAR(200);
ALTER TABLE users RENAME COLUMN preferences_theme TO theme_settings;
ALTER TABLE projects RENAME COLUMN manager_id TO primary_owner_id;
ALTER TABLE tasks RENAME COLUMN complexity_score TO task_difficulty;
ALTER TABLE project_members RENAME COLUMN joined_date TO start_assignment_date;
ALTER TABLE users ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE project_members ALTER COLUMN is_lead SET DEFAULT FALSE;
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;