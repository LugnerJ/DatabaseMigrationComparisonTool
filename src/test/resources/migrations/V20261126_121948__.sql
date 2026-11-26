DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS reader_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    joined_date DATE DEFAULT CURRENT_DATE,
    account_status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    last_login_attempt TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    lead_user_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE ROLE reader_role;
CREATE ROLE analyst_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO reader_role;
GRANT SELECT ON users TO reader_role;
GRANT SELECT ON projects TO reader_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO analyst_role;
GRANT reader_role TO analyst_role;
GRANT analyst_role TO developer_user;

INSERT INTO departments (department_name) VALUES ('Engineering'), ('Sales'), ('Marketing'), ('Human Resources'), ('Research'), ('Operations'), ('Finance'), ('Support'), ('IT'), ('Legal');

INSERT INTO users (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1), ('bob_sales', 'bob@company.com', 2), ('charlie_hr', 'charlie@company.com', 4), ('dave_ops', 'dave@company.com', 6), ('eve_research', 'eve@company.com', 5);

INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'Alice', 'Engineer', 'Lead developer'), (2, 'Bob', 'Salesman', 'Top sales performer'), (3, 'Charlie', 'HR', 'Hiring manager'), (4, 'Dave', 'Ops', 'Systems reliability'), (5, 'Eve', 'Researcher', 'Data analytics');

INSERT INTO projects (project_name, lead_user_id, budget, status) VALUES ('Cloud Migration', 1, 50000.00, 'in-progress'), ('Market Expansion', 2, 25000.00, 'planning'), ('HR Portal', 3, 10000.00, 'completed'), ('System Cleanup', 4, 5000.00, 'active'), ('New Product R&D', 5, 100000.00, 'active');

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 1, 'Setup clusters', 5), (2, 2, 'Contact vendors', 3), (3, 3, 'Draft policy', 2), (4, 4, 'Delete logs', 1), (5, 5, 'Review papers', 4);

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN project_tags TEXT[];
ALTER TABLE users ADD COLUMN authentication_token VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) SELECT 1, 1, 'Refactor code', 2 FROM users WHERE username = 'alice_dev';
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) SELECT 2, 2, 'Follow up emails', 1 FROM users WHERE username = 'bob_sales';
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) SELECT 3, 3, 'Schedule interviews', 3 FROM users WHERE username = 'charlie_hr';
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) SELECT 4, 4, 'Monitor uptime', 4 FROM users WHERE username = 'dave_ops';
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) SELECT 5, 5, 'Analyze results', 5 FROM users WHERE username = 'eve_research';

UPDATE users SET account_status = 'active' WHERE department_id IN (1, 5, 6);
UPDATE projects SET status = 'closed' WHERE budget < 6000.00;
UPDATE user_profiles SET internal_rank = 10 WHERE bio LIKE '%Lead%';
UPDATE departments SET is_active = FALSE WHERE department_name = 'Legal';
UPDATE project_tasks SET is_completed = TRUE WHERE priority < 2;

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_dept_name ON departments(department_name);

CREATE VIEW active_users_view AS SELECT username, email FROM users WHERE account_status = 'active';
CREATE VIEW project_summary_view AS SELECT project_name, budget FROM projects WHERE status = 'active';
CREATE VIEW task_report_view AS SELECT task_description, priority FROM project_tasks WHERE is_completed = FALSE;
CREATE VIEW high_priority_tasks AS SELECT * FROM project_tasks WHERE priority > 4;
CREATE VIEW department_overview AS SELECT department_name, is_active FROM departments;