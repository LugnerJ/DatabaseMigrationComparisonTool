DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER,
    budget NUMERIC(15, 2)
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    assigned_user_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    access_level VARCHAR(20)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE ON department_staff TO app_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_admin;

GRANT SELECT ON users TO app_read_only;
GRANT SELECT ON departments TO app_read_only;
GRANT SELECT ON department_staff TO app_read_only;
GRANT SELECT ON projects TO app_read_only;
GRANT SELECT ON project_tasks TO app_read_only;
GRANT SELECT ON task_comments TO app_read_only;
GRANT SELECT ON project_assignments TO app_read_only;

INSERT INTO users (user_id, username, email) VALUES (1, 'admin_user', 'admin@corp.com');
INSERT INTO users (user_id, username, email) VALUES (2, 'dev_user', 'dev@corp.com');
INSERT INTO departments (dept_id, dept_name, manager_id, budget) VALUES (10, 'Engineering', 1, 500000.00);
INSERT INTO departments (dept_id, dept_name, manager_id, budget) VALUES (20, 'Design', 2, 250000.00);
INSERT INTO projects (project_id, project_name, status) VALUES (101, 'Migration V1', 'ACTIVE');
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (1001, 101, 'Setup Database', 1);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (1002, 101, 'Grant Privileges', 2);
INSERT INTO task_comments (comment_id, task_id, comment_text, created_at) VALUES (501, 1001, 'Initial phase started', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, comment_text, created_at) VALUES (502, 1002, 'Privileges applied successfully', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (project_id, user_id, access_level) VALUES (101, 1, 'OWNER');
INSERT INTO project_assignments (project_id, user_id, access_level) VALUES (101, 2, 'CONTRIBUTOR');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address VARCHAR(500);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN team_size INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;
ALTER TABLE project_assignments ADD COLUMN department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER;
ALTER TABLE department_staff ADD COLUMN start_date DATE;
ALTER TABLE department_staff ADD COLUMN end_date DATE;
ALTER TABLE department_staff ADD COLUMN base_salary NUMERIC(15, 2);
ALTER TABLE department_staff ADD COLUMN job_grade VARCHAR(10);
ALTER TABLE department_staff ADD COLUMN direct_report_id INTEGER;