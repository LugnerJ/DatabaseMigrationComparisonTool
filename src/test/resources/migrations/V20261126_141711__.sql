DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS read_only_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department_code VARCHAR(50),
    last_login_attempt TIMESTAMP,
    profile_data VARCHAR(1000)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users_system(user_id),
    description VARCHAR(2000),
    priority_rating INTEGER,
    external_reference_code VARCHAR(100)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    assigned_role VARCHAR(100),
    join_date DATE DEFAULT CURRENT_DATE,
    hourly_rate NUMERIC(10, 2)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    deadline TIMESTAMP,
    assigned_user_id INTEGER REFERENCES users_system(user_id),
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    tags VARCHAR(500)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_system(user_id),
    comment_text VARCHAR(4000),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    member_id INTEGER REFERENCES project_members(member_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    allocation_percentage INTEGER,
    start_time TIMESTAMP,
    finish_time TIMESTAMP
);

GRANT SELECT ON users_system TO read_only_analyst;
GRANT SELECT ON projects TO read_only_analyst;
GRANT SELECT ON project_members TO read_only_analyst;
GRANT SELECT ON project_tasks TO read_only_analyst;
GRANT SELECT ON task_comments TO read_only_analyst;
GRANT SELECT ON project_assignments TO read_only_analyst;

GRANT ALL PRIVILEGES ON TABLE users_system TO application_manager;
GRANT ALL PRIVILEGES ON TABLE projects TO application_manager;
GRANT ALL PRIVILEGES ON TABLE project_members TO application_manager;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO application_manager;
GRANT ALL PRIVILEGES ON TABLE task_comments TO application_manager;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO application_manager;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO read_only_analyst;

ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_log VARCHAR(2000);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS kpi_target INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS vacation_days INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);

INSERT INTO users_system (username, email, department_code) VALUES ('admin_user', 'admin@corp.com', 'IT');
INSERT INTO projects (project_name, start_date, budget) VALUES ('System Migration', '2024-01-01', 50000.00);
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Schema Design', 5);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial migration started.');
INSERT INTO project_assignments (member_id, task_id, allocation_percentage) VALUES (1, 1, 100);

UPDATE users_system SET profile_data = 'Senior Database Engineer' WHERE username = 'admin_user';
UPDATE projects SET status = 'active' WHERE project_name = 'System Migration';
UPDATE project_tasks SET tags = 'high-priority, refactor' WHERE task_name = 'Schema Design';

DELETE FROM task_comments WHERE comment_text = 'deprecated';
DELETE FROM project_assignments WHERE allocation_percentage = 0;