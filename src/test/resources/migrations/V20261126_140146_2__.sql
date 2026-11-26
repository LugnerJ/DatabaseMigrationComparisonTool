DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS viewer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    established_date DATE,
    department_code VARCHAR(10) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name TEXT
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    full_name TEXT,
    role TEXT,
    department_id INTEGER,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    profile_summary TEXT,
    phone_number TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    priority_level INTEGER,
    owner_id INTEGER REFERENCES users(id),
    department_id INTEGER REFERENCES departments(id),
    status TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_role TEXT,
    join_date DATE,
    work_hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name TEXT NOT NULL,
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES users(id),
    is_completed BOOLEAN DEFAULT FALSE,
    priority TEXT,
    estimated_effort INTEGER
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE users TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_members TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO admin_user;

GRANT SELECT ON TABLE departments TO viewer_user;
GRANT SELECT ON TABLE users TO viewer_user;
GRANT SELECT ON TABLE projects TO viewer_user;
GRANT SELECT ON TABLE project_members TO viewer_user;
GRANT SELECT ON TABLE project_tasks TO viewer_user;

INSERT INTO departments (name, location, budget, department_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG');
INSERT INTO departments (name, location, budget, department_code) VALUES ('Marketing', 'Building B', 250000.00, 'MKT');
INSERT INTO departments (name, location, budget, department_code) VALUES ('Human Resources', 'Building C', 150000.00, 'HR');

INSERT INTO users (username, email, full_name, role) VALUES ('alice_dev', 'alice@company.com', 'Alice Developer', 'Senior Dev');
INSERT INTO users (username, email, full_name, role) VALUES ('bob_mark', 'bob@company.com', 'Bob Marketer', 'Lead Marketer');

INSERT INTO projects (title, description, start_date, budget_allocated, status) VALUES ('Cloud Migration', 'Migrate servers to cloud', '2023-01-01', 100000.00, 'In Progress');
INSERT INTO projects (title, description, start_date, budget_allocated, status) VALUES ('Campaign 2024', 'Annual brand campaign', '2023-06-01', 75000.00, 'Planning');

INSERT INTO project_tasks (project_id, task_name, description, is_completed) VALUES (1, 'Setup VPC', 'Configure networking', FALSE);
INSERT INTO project_tasks (project_id, task_name, description, is_completed) VALUES (1, 'Data Migration', 'Sync databases', FALSE);
INSERT INTO project_tasks (project_id, task_name, description, is_completed) VALUES (2, 'Design Banners', 'Visual assets', FALSE);

ALTER TABLE users ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_mail_address TEXT;
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE users ADD COLUMN office_building TEXT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE users ADD COLUMN salary_level INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name TEXT;
ALTER TABLE project_tasks ADD COLUMN tag TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE users ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE departments ADD COLUMN office_hours TEXT;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN primary_software_stack TEXT;
ALTER TABLE users ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE departments ADD COLUMN incident_response_contact TEXT;
ALTER TABLE users ADD COLUMN team_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE departments ADD COLUMN environmental_impact_rating TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT;
ALTER TABLE projects ADD COLUMN project_type TEXT;
ALTER TABLE project_tasks ADD COLUMN time_spent_minutes INTEGER;
ALTER TABLE departments ADD COLUMN energy_source TEXT;
ALTER TABLE users ADD COLUMN travel_availability BOOLEAN;
ALTER TABLE projects ADD COLUMN vendor_name TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN;
ALTER TABLE departments ADD COLUMN annual_audit_date DATE;
ALTER TABLE users ADD COLUMN passport_info_required BOOLEAN;
ALTER TABLE projects ADD COLUMN security_classification TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_weighting INTEGER;
ALTER TABLE departments ADD COLUMN meeting_room_capacity INTEGER;
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE departments ADD COLUMN accessibility_compliance_rating TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN status_log TEXT