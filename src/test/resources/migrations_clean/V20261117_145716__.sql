DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS migration_app_user;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(500),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_id INT REFERENCES system_users(user_id)
);

CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    dept_id INT NOT NULL REFERENCES departments(dept_id),
    user_id INT NOT NULL REFERENCES system_users(user_id),
    role_title VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES system_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT NOT NULL REFERENCES project_tasks(task_id),
    author_id INT NOT NULL REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES system_users(user_id),
    allocated_hours INT
);

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO system_users (username, email, full_name) VALUES ('admin_sys', 'admin@corp.com', 'System Admin');
INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO projects (project_name, status) VALUES ('Migration Alpha', 'Active');

INSERT INTO system_users (username, email, full_name) VALUES ('dev_lead', 'lead@corp.com', 'Tech Lead');
INSERT INTO system_users (username, email, full_name) VALUES ('dev_junior', 'jr@corp.com', 'Junior Dev');
INSERT INTO system_users (username, email, full_name) VALUES ('pm_user', 'pm@corp.com', 'Project Manager');
INSERT INTO system_users (username, email, full_name) VALUES ('hr_user', 'hr@corp.com', 'HR Admin');
INSERT INTO system_users (username, email, full_name) VALUES ('sec_user', 'sec@corp.com', 'Security Analyst');
INSERT INTO system_users (username, email, full_name) VALUES ('qa_user', 'qa@corp.com', 'QA Engineer');
INSERT INTO system_users (username, email, full_name) VALUES ('db_admin', 'dba@corp.com', 'Database Admin');
INSERT INTO system_users (username, email, full_name) VALUES ('analyst_user', 'data@corp.com', 'Data Analyst');
INSERT INTO system_users (username, email, full_name) VALUES ('support_user', 'help@corp.com', 'Support Lead');
INSERT INTO system_users (username, email, full_name) VALUES ('ops_user', 'ops@corp.com', 'Ops Lead');

INSERT INTO departments (dept_name, location) VALUES ('Research', 'Building B');
INSERT INTO departments (dept_name, location) VALUES ('Sales', 'Building C');
INSERT INTO departments (dept_name, location) VALUES ('Finance', 'Building A');
INSERT INTO departments (dept_name, location) VALUES ('HR', 'Building D');
INSERT INTO departments (dept_name, location) VALUES ('QA', 'Building E');

INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Schema Creation', 'Drafting migration scripts');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'User Setup', 'Configuring permissions');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Testing', 'Running unit tests');

INSERT INTO project_assignments (project_id, user_id, allocated_hours) VALUES (1, 1, 40);
INSERT INTO project_assignments (project_id, user_id, allocated_hours) VALUES (1, 2, 80);
INSERT INTO project_assignments (project_id, user_id, allocated_hours) VALUES (1, 3, 20);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial task defined');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Working on it');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Permissions look good');

ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE system_users ADD COLUMN address TEXT;
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN established_year INT;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_user_username ON system_users(username);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assign_user ON project_assignments(user_id);
CREATE INDEX idx_assign_proj ON project_assignments(project_id);
CREATE INDEX idx_user_email ON system_users(email);
CREATE INDEX idx_dept_manager ON departments(manager_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);