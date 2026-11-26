DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(100),
    city VARCHAR(50),
    postal_code VARCHAR(10),
    country VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    department VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER,
    manager_id INTEGER REFERENCES team_members(member_id),
    office_location VARCHAR(50),
    emergency_contact_name VARCHAR(50),
    emergency_contact_phone VARCHAR(20),
    skills TEXT[],
    years_of_experience INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20),
    priority INTEGER,
    client_name VARCHAR(100),
    lead_member_id INTEGER REFERENCES team_members(member_id),
    documentation_url TEXT,
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150),
    body TEXT,
    assigned_to INTEGER REFERENCES team_members(member_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20),
    severity VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    commented_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    reply_to_comment_id INTEGER REFERENCES task_comments(comment_id),
    attachment_path TEXT,
    edit_count INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    member_id INTEGER REFERENCES team_members(member_id),
    allocation_percentage INTEGER,
    assignment_start DATE,
    assignment_end DATE,
    assignment_role VARCHAR(50),
    is_primary BOOLEAN DEFAULT TRUE,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE team_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO application_manager;
GRANT SELECT ON TABLE users TO report_viewer;
GRANT SELECT ON TABLE team_members TO report_viewer;
GRANT SELECT ON TABLE projects TO report_viewer;
GRANT SELECT ON TABLE tasks TO report_viewer;
GRANT SELECT ON TABLE task_comments TO report_viewer;
GRANT SELECT ON TABLE project_assignments TO report_viewer;
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin', 'admin@corp.local', 'System', 'Admin');
INSERT INTO team_members (user_id, role_name, department) VALUES (1, 'Director', 'Management');
INSERT INTO projects (project_name, status, priority) VALUES ('Core Migration', 'Active', 1);
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Initial Schema Design', 'In Progress');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial migration script executed successfully');
INSERT INTO project_assignments (project_id, member_id, allocation_percentage) VALUES (1, 1, 100);
ALTER TABLE users ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE users ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(30);
ALTER TABLE team_members ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE team_members ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE team_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN target_environment VARCHAR(20);
ALTER TABLE projects ADD COLUMN quarterly_goal_ref VARCHAR(20)