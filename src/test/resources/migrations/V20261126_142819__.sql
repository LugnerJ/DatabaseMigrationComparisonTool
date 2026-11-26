DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    department_code VARCHAR(20)
);

CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    office_location VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    content TEXT,
    commented_by INTEGER REFERENCES users_profiles(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE
);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE projects TO app_user_admin;
GRANT ALL PRIVILEGES ON TABLE users_profiles TO app_user_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_user_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_user_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_user_admin;

GRANT SELECT ON TABLE projects TO app_user_read;
GRANT SELECT ON TABLE users_profiles TO app_user_read;
GRANT SELECT ON TABLE tasks TO app_user_read;
GRANT SELECT ON TABLE task_comments TO app_user_read;
GRANT SELECT ON TABLE project_assignments TO app_user_read;

INSERT INTO projects (project_id, project_name, budget, manager_name, department_code) VALUES (1, 'Alpha', 50000.00, 'John Doe', 'ENG');
INSERT INTO projects (project_id, project_name, budget, manager_name, department_code) VALUES (2, 'Beta', 75000.50, 'Jane Smith', 'MKT');
INSERT INTO projects (project_id, project_name, budget, manager_name, department_code) VALUES (3, 'Gamma', 120000.00, 'Bob Wilson', 'RND');
INSERT INTO projects (project_id, project_name, budget, manager_name, department_code) VALUES (4, 'Delta', 30000.00, 'Alice Brown', 'OPS');

INSERT INTO users_profiles (user_id, username, email, office_location) VALUES (101, 'jdoe', 'jdoe@example.com', 'NY');
INSERT INTO users_profiles (user_id, username, email, office_location) VALUES (102, 'jsmith', 'jsmith@example.com', 'SF');

INSERT INTO tasks (task_id, project_id, title, status, assigned_to) VALUES (1001, 1, 'Initial Setup', 'IN_PROGRESS', 101);
INSERT INTO tasks (task_id, project_id, title, status, assigned_to) VALUES (1002, 1, 'Configuration', 'PENDING', 102);

INSERT INTO task_comments (comment_id, task_id, content, commented_by) VALUES (1, 1001, 'Starting phase 1', 101);
INSERT INTO task_comments (comment_id, task_id, content, commented_by) VALUES (2, 1001, 'Still working on it', 101);

INSERT INTO project_assignments (assignment_id, project_id, user_id, role_description, hours_allocated) VALUES (1, 1, 101, 'Lead Dev', 40);
INSERT INTO project_assignments (assignment_id, project_id, user_id, role_description, hours_allocated) VALUES (2, 2, 102, 'Marketing Lead', 20);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN modified_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN required_clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN team_size INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);

ALTER TABLE users_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN bio TEXT;
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN salary_grade INTEGER;
ALTER TABLE users_profiles ADD COLUMN hire_date DATE;
ALTER TABLE users_profiles ADD COLUMN termination_date DATE;

ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_notes TEXT;
ALTER TABLE tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;

ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN device_info VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN audit_trail_id INTEGER;

ALTER TABLE project_assignments ADD COLUMN skill_set VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_rate NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN last_reviewed_by VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN external_id VARCHAR(100);