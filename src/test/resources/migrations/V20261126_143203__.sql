DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hashed_password VARCHAR(255) NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    role VARCHAR(50) DEFAULT 'employee',
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(200) NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE team_members (
    team_id INT REFERENCES project_teams(team_id),
    user_id INT REFERENCES users_auth(user_id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (team_id, user_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    team_id INT REFERENCES project_teams(team_id)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INT,
    assignee_id INT REFERENCES users_auth(user_id)
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    change_description TEXT,
    changed_by INT REFERENCES users_auth(user_id),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users_auth(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_auth(user_id),
    allocation_percentage INT DEFAULT 100
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT ON users_auth TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;
ALTER TABLE users_auth ADD COLUMN profile_bio TEXT;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(20) DEFAULT 'OPEN';
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP WITH TIME ZONE;
INSERT INTO departments (dept_name, dept_code, budget_cap) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (dept_name, dept_code, budget_cap) VALUES ('Design', 'DES', 200000.00);
INSERT INTO project_teams (team_name, dept_id) VALUES ('Core Engine', 1);
INSERT INTO users_auth (username, email, hashed_password, dept_id) VALUES ('admin_user', 'admin@corp.com', 'pwd123', 1);
INSERT INTO projects (project_name, budget, start_date, team_id) VALUES ('Database Migration', 15000.00, '2023-01-01', 1);
INSERT INTO project_tasks (project_id, title, priority, assignee_id) VALUES (1, 'Initial Schema Design', 1, 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting phase one of the schema design process.');
CREATE INDEX idx_project_tasks_assignee ON project_tasks(assignee_id);
CREATE INDEX idx_users_dept ON users_auth(dept_id);
CREATE INDEX idx_projects_team ON projects(team_id);
CREATE INDEX idx_task_comments_task ON task_comments(task_id);
CREATE INDEX idx_milestones_project ON project_milestones(project_id);
CREATE INDEX idx_history_task ON task_history(task_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_dept_code ON departments(dept_code);
CREATE INDEX idx_projects_status ON projects(status_code);
CREATE INDEX idx_tasks_priority ON project_tasks(priority);
CREATE INDEX idx_users_username ON users_auth(username);