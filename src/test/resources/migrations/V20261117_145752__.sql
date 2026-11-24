DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    user_role VARCHAR(50),
    department VARCHAR(100),
    employee_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    client_name VARCHAR(200),
    internal_code VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_system(user_id),
    role_in_project VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES users_system(user_id),
    estimated_hours INT,
    actual_hours INT,
    status_code VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users_system(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_id INT REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_system TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON users_system TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO users_system (username, email, user_role, department, employee_code) VALUES ('admin_user', 'admin@corp.com', 'admin', 'IT', 'EMP001');
INSERT INTO users_system (username, email, user_role, department, employee_code) VALUES ('pm_user', 'pm@corp.com', 'manager', 'Ops', 'EMP002');
INSERT INTO users_system (username, email, user_role, department, employee_code) VALUES ('dev_user', 'dev@corp.com', 'developer', 'Eng', 'EMP003');

INSERT INTO projects (project_name, budget, status, client_name, internal_code) VALUES ('Migration Alpha', 50000.00, 'in_progress', 'GlobalTech', 'PROJ001');
INSERT INTO projects (project_name, budget, status, client_name, internal_code) VALUES ('Beta Release', 75000.00, 'planning', 'DataCorp', 'PROJ002');

INSERT INTO project_tasks (project_id, task_title, priority, assigned_to, estimated_hours, status_code) VALUES (1, 'Schema design', 1, 3, 20, 'open');
INSERT INTO project_tasks (project_id, task_title, priority, assigned_to, estimated_hours, status_code) VALUES (1, 'User migration', 2, 3, 15, 'open');
INSERT INTO project_tasks (project_id, task_title, priority, assigned_to, estimated_hours, status_code) VALUES (2, 'Backup routine', 3, 3, 10, 'pending');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Design completed.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Looks good.');

ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_level INT;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN created_by INT;

INSERT INTO users_system (username, email, user_role, department, employee_code) VALUES ('temp_user', 'temp@corp.com', 'guest', 'General', 'TEMP001');
INSERT INTO users_system (username, email, user_role, department, employee_code) VALUES ('support_user', 'support@corp.com', 'support', 'Helpdesk', 'SUP001');
INSERT INTO users_system (username, email, user_role, department, employee_code) VALUES ('hr_user', 'hr@corp.com', 'hr', 'HR', 'HR001');

INSERT INTO projects (project_name, budget, status, client_name, internal_code) VALUES ('HR System Update', 10000.00, 'open', 'Internal', 'HR001');
INSERT INTO projects (project_name, budget, status, client_name, internal_code) VALUES ('Legacy Cleanup', 5000.00, 'paused', 'Internal', 'IT002');
INSERT INTO projects (project_name, budget, status, client_name, internal_code) VALUES ('Cloud Shift', 200000.00, 'active', 'TechCorp', 'CLOUD01');

INSERT INTO project_tasks (project_id, task_title, priority, assigned_to, estimated_hours, status_code) VALUES (3, 'Policy Audit', 1, 6, 40, 'open');
INSERT INTO project_tasks (project_id, task_title, priority, assigned_to, estimated_hours, status_code) VALUES (4, 'Cleanup script', 2, 3, 5, 'in_progress');
INSERT INTO project_tasks (project_id, task_title, priority, assigned_to, estimated_hours, status_code) VALUES (5, 'Azure migration', 1, 3, 100, 'pending');

ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE users_system ADD COLUMN home_address TEXT;
ALTER TABLE project_members ADD COLUMN position_title VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_code INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN department_owner VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE users_system ADD COLUMN skill_set TEXT;
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(200);
ALTER TABLE users_system ADD COLUMN birth_date DATE;
ALTER TABLE project_members ADD COLUMN access_level INT DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN urgency_level INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(200);