DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_editor;

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_bio TEXT,
    phone_number VARCHAR(20),
    department VARCHAR(50),
    office_location VARCHAR(100),
    salary_grade INTEGER,
    security_clearance_level INTEGER,
    emergency_contact_name VARCHAR(100),
    years_of_experience INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users_app(user_id),
    priority_rank INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    project_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    internal_notes TEXT,
    client_name VARCHAR(200)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES users_app(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    complexity_score INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP,
    parent_task_id INTEGER,
    expected_outcome TEXT,
    resource_allocation_percentage INTEGER,
    dependency_id INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    comment_body TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    visibility_level INTEGER,
    attachment_reference VARCHAR(255),
    ip_address VARCHAR(45),
    session_id VARCHAR(100),
    response_to_comment_id INTEGER,
    is_flagged BOOLEAN DEFAULT FALSE,
    sentiment_score NUMERIC(3, 2),
    character_count INTEGER,
    language_code VARCHAR(10)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_primary_lead BOOLEAN DEFAULT FALSE,
    hours_allocated_weekly INTEGER,
    access_permissions_mask INTEGER,
    contract_id VARCHAR(50),
    is_billable BOOLEAN DEFAULT TRUE,
    work_location_city VARCHAR(100),
    department_override VARCHAR(50),
    reporting_to_user_id INTEGER,
    notes TEXT,
    approval_status VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_app TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager;

GRANT SELECT, UPDATE ON TABLE tasks TO project_editor;
GRANT SELECT, INSERT ON TABLE task_comments TO project_editor;
GRANT SELECT ON TABLE projects TO project_editor;

ALTER TABLE users_app ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_rating VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);

INSERT INTO users_app (username, email, department) VALUES ('admin_sys', 'admin@corp.com', 'IT');
INSERT INTO projects (project_name, project_code, start_date) VALUES ('Quantum Arch', 'QA-001', '2023-01-01');
INSERT INTO tasks (task_title, status) VALUES ('Initial Setup', 'IN_PROGRESS');

INSERT INTO users_app (username, email, department) VALUES ('user_one', 'u1@corp.com', 'ENG');
INSERT INTO users_app (username, email, department) VALUES ('user_two', 'u2@corp.com', 'ENG');
INSERT INTO users_app (username, email, department) VALUES ('user_three', 'u3@corp.com', 'MKT');
INSERT INTO users_app (username, email, department) VALUES ('user_four', 'u4@corp.com', 'FIN');
INSERT INTO users_app (username, email, department) VALUES ('user_five', 'u5@corp.com', 'OPS');

INSERT INTO projects (project_name, project_code, start_date) VALUES ('Cloud Migration', 'CM-99', '2023-05-05');
INSERT INTO projects (project_name, project_code, start_date) VALUES ('Data Pipeline', 'DP-88', '2023-06-06');
INSERT INTO projects (project_name, project_code, start_date) VALUES ('Web Redesign', 'WR-77', '2023-07-07');

INSERT INTO tasks (task_title, status, complexity_score) VALUES ('Load Balancing', 'TODO', 5);
INSERT INTO tasks (task_title, status, complexity_score) VALUES ('Database Refactor', 'TODO', 8);
INSERT INTO tasks (task_title, status, complexity_score) VALUES ('UI Assets', 'DONE', 2);

INSERT INTO task_comments (comment_body, sentiment_score) VALUES ('Looks good', 0.8);
INSERT INTO task_comments (comment_body, sentiment_score) VALUES ('Need more info', 0.2);
INSERT INTO task_comments (comment_body, sentiment_score) VALUES ('Fixed it', 0.9);

ALTER TABLE users_app ADD COLUMN phone_work VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN read_by_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;

INSERT INTO users_app (username, email, department) VALUES ('user_six', 'u6@corp.com', 'HR');
INSERT INTO users_app (username, email, department) VALUES ('user_seven', 'u7@corp.com', 'HR');
INSERT INTO users_app (username, email, department) VALUES ('user_eight', 'u8@corp.com', 'ENG');

UPDATE projects SET status = 'ACTIVE' WHERE project_code = 'QA-001';
UPDATE tasks SET severity_rating = 'MEDIUM' WHERE complexity_score > 4;
UPDATE task_comments SET is_flagged = TRUE WHERE sentiment_score < 0.3;