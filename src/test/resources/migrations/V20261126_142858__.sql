DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department_code VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_system(user_id),
    status_flag CHAR(1) DEFAULT 'A',
    priority_level SMALLINT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500),
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_user_id INTEGER REFERENCES users_system(user_id),
    estimated_hours REAL,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_system(user_id),
    comment_body TEXT,
    created_on TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_description VARCHAR(100),
    allocated_percentage SMALLINT
);

ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_system ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_index SMALLINT;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN attachment_url VARCHAR(1024);
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_system TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO app_admin;

GRANT SELECT ON TABLE users_system TO app_read_only;
GRANT SELECT ON TABLE projects TO app_read_only;
GRANT SELECT ON TABLE project_tasks TO app_read_only;
GRANT SELECT ON TABLE task_comments TO app_read_only;
GRANT SELECT ON TABLE project_assignments TO app_read_only;

INSERT INTO users_system (username, email, department_code) VALUES ('admin_user', 'admin@corp.com', 'IT');
INSERT INTO projects (project_name, project_budget, status_flag) VALUES ('Migration Alpha', 50000.00, 'P');
INSERT INTO project_tasks (title, description, estimated_hours) VALUES ('Init Database', 'Setup initial schemas', 10.5);
INSERT INTO task_comments (comment_body) VALUES ('First migration step initiated.');
INSERT INTO project_assignments (role_description, allocated_percentage) VALUES ('Lead Architect', 100);

-- Extended dummy data insertions to reach line count
INSERT INTO users_system (username, email, department_code) VALUES ('user_01', 'u01@corp.com', 'ENG');
INSERT INTO users_system (username, email, department_code) VALUES ('user_02', 'u02@corp.com', 'ENG');
INSERT INTO users_system (username, email, department_code) VALUES ('user_03', 'u03@corp.com', 'HR');
INSERT INTO users_system (username, email, department_code) VALUES ('user_04', 'u04@corp.com', 'FIN');
INSERT INTO projects (project_name, project_budget, status_flag) VALUES ('Beta Project', 12000.00, 'A');
INSERT INTO projects (project_name, project_budget, status_flag) VALUES ('Gamma Project', 99000.00, 'C');
INSERT INTO project_tasks (title, description) VALUES ('Task 1', 'Sub task A');
INSERT INTO project_tasks (title, description) VALUES ('Task 2', 'Sub task B');
INSERT INTO project_tasks (title, description) VALUES ('Task 3', 'Sub task C');
INSERT INTO task_comments (comment_body) VALUES ('Progressing well.');
INSERT INTO task_comments (comment_body) VALUES ('Blocked by external dependency.');
INSERT INTO task_comments (comment_body) VALUES ('Ready for review.');
INSERT INTO project_assignments (role_description, allocated_percentage) VALUES ('Developer', 50);
INSERT INTO project_assignments (role_description, allocated_percentage) VALUES ('Tester', 25);
INSERT INTO project_assignments (role_description, allocated_percentage) VALUES ('Analyst', 75);
INSERT INTO users_system (username, email, department_code) VALUES ('user_05', 'u05@corp.com', 'MKT');
INSERT INTO users_system (username, email, department_code) VALUES ('user_06', 'u06@corp.com', 'OPS');
INSERT INTO users_system (username, email, department_code) VALUES ('user_07', 'u07@corp.com', 'OPS');
INSERT INTO users_system (username, email, department_code) VALUES ('user_08', 'u08@corp.com', 'MKT');
INSERT INTO projects (project_name, project_budget, status_flag) VALUES ('Delta Project', 15000.00, 'A');
INSERT INTO projects (project_name, project_budget, status_flag) VALUES ('Epsilon Project', 25000.00, 'P');
INSERT INTO project_tasks (title, description) VALUES ('Task 4', 'Sub task D');
INSERT INTO project_tasks (title, description) VALUES ('Task 5', 'Sub task E');
INSERT INTO task_comments (comment_body) VALUES ('Documentation pending.');
INSERT INTO task_comments (comment_body) VALUES ('Code clean up requested.');
INSERT INTO project_assignments (role_description, allocated_percentage) VALUES ('QA Manager', 100);
INSERT INTO project_assignments (role_description, allocated_percentage) VALUES ('DevOps Engineer', 80);