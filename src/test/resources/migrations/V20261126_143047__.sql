DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES application_users(user_id),
    full_name VARCHAR(150),
    bio TEXT,
    date_of_birth DATE,
    department_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    estimated_end_date DATE,
    budget NUMERIC(15, 2),
    project_status VARCHAR(20) DEFAULT 'draft'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT NOT NULL,
    priority_level INTEGER DEFAULT 1,
    assigned_user_id INTEGER REFERENCES application_users(user_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES application_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE application_users TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO service_app_user;

GRANT SELECT ON TABLE application_users TO reporting_analyst;
GRANT SELECT ON TABLE user_profiles TO reporting_analyst;
GRANT SELECT ON TABLE projects TO reporting_analyst;
GRANT SELECT ON TABLE project_tasks TO reporting_analyst;
GRANT SELECT ON TABLE task_comments TO reporting_analyst;
GRANT SELECT ON TABLE project_assignments TO reporting_analyst;

INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO application_users (username, email) VALUES ('dev_user', 'dev@corp.com');
INSERT INTO application_users (username, email) VALUES ('analyst_1', 'analyst@corp.com');
INSERT INTO application_users (username, email) VALUES ('hr_manager', 'hr@corp.com');
INSERT INTO application_users (username, email) VALUES ('support_rep', 'support@corp.com');
INSERT INTO application_users (username, email) VALUES ('intern_user', 'intern@corp.com');
INSERT INTO application_users (username, email) VALUES ('observer', 'obs@corp.com');

INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Alpha', '2023-01-01', 50000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Infrastructure Update', '2023-06-01', 75000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Maintenance', '2024-01-01', 10000.00);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

INSERT INTO user_profiles (user_id, full_name, department_code) VALUES 
(1, 'Admin', 'ADMIN'),
(2, 'Dev', 'DEV'),
(3, 'Analyst One', 'ANLY'),
(4, 'Support Lead', 'SUPP'),
(5, 'Junior Intern', 'IT-DEPT'),
(6, 'External Observer', 'EXT');

INSERT INTO project_tasks (project_id, task_description, assigned_user_id) VALUES 
(1, 'Initial Setup', 1),
(1, 'Database Schema Design', 2),
(2, 'Network Config', 1),
(3, 'Backup cleanup', 1);

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES 
(1, 1, 'Project Manager'),
(1, 2, 'Lead Developer'),
(2, 1, 'Director'),
(3, 4, 'Support Lead'),
(3, 5, 'Intern');

UPDATE projects SET project_status = 'active' WHERE project_id = 1;
UPDATE projects SET project_status = 'active' WHERE project_id = 2;
UPDATE projects SET project_status = 'active' WHERE project_id = 3;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES 
(1, 1, 'Starting phase one'),
(2, 2, 'Dependencies verified'),
(3, 1, 'Infrastructure audit done'),
(4, 4, 'Handling tickets');