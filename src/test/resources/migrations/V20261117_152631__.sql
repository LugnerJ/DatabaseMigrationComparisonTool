DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_app;
DROP USER IF EXISTS analyst_app;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    department VARCHAR(100),
    joining_date DATE DEFAULT CURRENT_DATE,
    performance_rating INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    status VARCHAR(50) DEFAULT 'OPEN',
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_type VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON team_members TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_app;

GRANT SELECT ON users TO analyst_app;
GRANT SELECT ON projects TO analyst_app;
GRANT SELECT ON tasks TO analyst_app;
GRANT SELECT ON task_comments TO analyst_app;

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@company.com', 'ADMIN');
INSERT INTO users (username, email, role) VALUES ('manager_one', 'manager1@company.com', 'MANAGER');
INSERT INTO users (username, email, role) VALUES ('analyst_one', 'analyst1@company.com', 'ANALYST');

INSERT INTO projects (project_name, budget, start_date, manager_id) VALUES ('Alpha Project', 50000.00, '2023-01-01', 2);
INSERT INTO projects (project_name, budget, start_date, manager_id) VALUES ('Beta Project', 75000.00, '2023-06-01', 2);

INSERT INTO tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Requirement analysis', 1, 3);
INSERT INTO tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Database design', 2, 3);
INSERT INTO tasks (project_id, task_description, priority, assigned_to) VALUES (2, 'Frontend prototype', 1, 3);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial requirements drafted', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Looks good to me', 3);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Schema defined', 2);

INSERT INTO project_assignments (project_id, user_id, role_type) VALUES (1, 3, 'Lead Analyst');
INSERT INTO project_assignments (project_id, user_id, role_type) VALUES (2, 3, 'Lead Analyst');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'PLANNING';
ALTER TABLE team_members ADD COLUMN bio TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sensitivity_level INTEGER DEFAULT 0;
ALTER TABLE team_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE team_members ADD COLUMN reports_to INTEGER;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_factor NUMERIC(3, 2);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE team_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE team_members ADD COLUMN certifications TEXT;
ALTER TABLE users ADD COLUMN skills_summary TEXT;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_ids TEXT;
ALTER TABLE project_assignments ADD COLUMN work_allocation_pct INTEGER;
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN confidentiality_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE team_members ADD COLUMN vacation_days_left INTEGER DEFAULT 20;
ALTER TABLE users ADD COLUMN employee_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN tag_list TEXT;
ALTER TABLE tasks ADD COLUMN target_environment VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN review_date DATE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE team_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER;