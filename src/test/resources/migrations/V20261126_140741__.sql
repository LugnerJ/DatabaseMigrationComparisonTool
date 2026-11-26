DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS reporting_user;

CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    department_code VARCHAR(50),
    office_location VARCHAR(100),
    preferred_language VARCHAR(10)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER,
    priority_level INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(100),
    joined_date DATE,
    assigned_capacity INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES users_system(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    complexity_score INTEGER,
    dependency_task_id INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_system(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_system(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE,
    assignment_type VARCHAR(50),
    is_temporary BOOLEAN DEFAULT FALSE,
    review_status VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON users_system TO application_svc;
GRANT SELECT, INSERT, UPDATE ON projects TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_svc;

GRANT SELECT ON users_system TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

INSERT INTO users_system (user_id, username, email, department_code, office_location, preferred_language) VALUES (1, 'admin_user', 'admin@corp.com', 'IT', 'HQ', 'en');
INSERT INTO projects (project_id, project_name, project_budget, status, priority_level) VALUES (101, 'Alpha Migration', 50000.00, 'in-progress', 1);
INSERT INTO project_tasks (task_id, project_id, task_title, task_description, estimated_hours, complexity_score) VALUES (1, 101, 'Cleanup', 'Remove old tables', 10, 3);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (5001, 1, 1, 'Initial migration step completed');
INSERT INTO project_assignments (assignment_id, task_id, user_id, assignment_type) VALUES (9001, 1, 1, 'lead');

ALTER TABLE users_system ADD COLUMN IF NOT EXISTS bio_text TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_code VARCHAR(64);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reactions_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS start_period DATE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS end_period DATE;

INSERT INTO users_system (user_id, username, email) VALUES (2, 'user_dev', 'dev@corp.com');
INSERT INTO users_system (user_id, username, email) VALUES (3, 'user_qa', 'qa@corp.com');
INSERT INTO users_system (user_id, username, email) VALUES (4, 'user_mgr', 'mgr@corp.com');
INSERT INTO users_system (user_id, username, email) VALUES (5, 'user_sec', 'sec@corp.com');
INSERT INTO users_system (user_id, username, email) VALUES (6, 'user_ops', 'ops@corp.com');
INSERT INTO users_system (user_id, username, email) VALUES (7, 'user_hr', 'hr@corp.com');
INSERT INTO users_system (user_id, username, email) VALUES (8, 'user_legal', 'legal@corp.com');
INSERT INTO users_system (user_id, username, email) VALUES (9, 'user_sales', 'sales@corp.com');
INSERT INTO users_system (user_id, username, email) VALUES (10, 'user_support', 'support@corp.com');

INSERT INTO projects (project_id, project_name) VALUES (102, 'Beta Integration');
INSERT INTO projects (project_id, project_name) VALUES (103, 'Gamma Deployment');
INSERT INTO projects (project_id, project_name) VALUES (104, 'Delta Architecture');
INSERT INTO projects (project_id, project_name) VALUES (105, 'Epsilon Security');
INSERT INTO projects (project_id, project_name) VALUES (106, 'Zeta Compliance');
INSERT INTO projects (project_id, project_name) VALUES (107, 'Eta Performance');
INSERT INTO projects (project_id, project_name) VALUES (108, 'Theta Analytics');
INSERT INTO projects (project_id, project_name) VALUES (109, 'Iota Maintenance');
INSERT INTO projects (project_id, project_name) VALUES (110, 'Kappa Strategy');

INSERT INTO project_tasks (task_id, project_id, task_title) VALUES (2, 102, 'Config');
INSERT INTO project_tasks (task_id, project_id, task_title) VALUES (3, 103, 'Build');
INSERT INTO project_tasks (task_id, project_id, task_title) VALUES (4, 104, 'Design');
INSERT INTO project_tasks (task_id, project_id, task_title) VALUES (5, 105, 'Audit');
INSERT INTO project_tasks (task_id, project_id, task_title) VALUES (6, 106, 'Verify');
INSERT INTO project_tasks (task_id, project_id, task_title) VALUES (7, 107, 'Optimize');
INSERT INTO project_tasks (task_id, project_id, task_title) VALUES (8, 108, 'Report');
INSERT INTO project_tasks (task_id, project_id, task_title) VALUES (9, 109, 'Patch');
INSERT INTO project_tasks (task_id, project_id, task_title) VALUES (10, 110, 'Review')