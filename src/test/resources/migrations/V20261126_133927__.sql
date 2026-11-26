DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_directory;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS editor_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_directory (
    user_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users_directory(user_id)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    due_date DATE NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_directory(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_directory(user_id),
    role_assigned VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_directory(user_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE editor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users_directory TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO editor_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO editor_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO editor_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO editor_user;

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;

ALTER TABLE users_directory ADD COLUMN hire_date DATE;
ALTER TABLE users_directory ADD COLUMN job_title VARCHAR(100);
ALTER TABLE users_directory ADD COLUMN office_floor INTEGER;
ALTER TABLE users_directory ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE users_directory ADD COLUMN emergency_contact_phone VARCHAR(20);

ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5, 1);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(5, 1);
ALTER TABLE project_tasks ADD COLUMN dependencies_ids INTEGER[];
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;

ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachments_url TEXT;

ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN weekly_commitment_hours NUMERIC(4, 1);
ALTER TABLE project_members ADD COLUMN reporting_line_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(100);

ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_weight NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN task_complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes_on_assignment TEXT;