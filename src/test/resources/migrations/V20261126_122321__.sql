DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    role_name VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours REAL,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    feedback_notes TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date DATE DEFAULT CURRENT_DATE,
    role_description VARCHAR(255),
    access_level INTEGER
);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
INSERT INTO users (username, email, department, role_name) VALUES ('admin_user', 'admin@corp.com', 'IT', 'Administrator');
INSERT INTO users (username, email, department, role_name) VALUES ('dev_one', 'dev1@corp.com', 'Engineering', 'Developer');
INSERT INTO projects (project_name, start_date, budget, priority_level, status) VALUES ('System Migration', '2023-01-01', 50000.00, 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Initial Setup', 'Initialize DB structure', 2, 20.5);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Data Import', 'Load initial records', 2, 15.0);
INSERT INTO project_members (project_id, user_id, role_description, access_level) VALUES (1, 2, 'Lead Developer', 5);
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET tags = 'Infrastructure, Migration, Critical' WHERE project_name = 'System Migration';
UPDATE project_tasks SET complexity_score = 8 WHERE title = 'Initial Setup';
UPDATE project_tasks SET complexity_score = 5 WHERE title = 'Data Import';
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_member_user ON project_members(user_id);
CREATE INDEX idx_projects_name ON projects(project_name);
CREATE INDEX idx_tasks_due ON project_tasks(due_date);
CREATE INDEX idx_users_role ON users(role_name);
CREATE INDEX idx_projects_priority ON projects(priority_level);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_users_department ON users(department);
CREATE INDEX idx_projects_start ON projects(start_date);
CREATE INDEX idx_tasks_status ON project_tasks(is_completed);
CREATE INDEX idx_members_role ON project_members(role_description);
CREATE INDEX idx_users_active ON users(is_active);
CREATE INDEX idx_projects_budget ON projects(budget);
CREATE INDEX idx_tasks_complexity ON project_tasks(complexity_score);
CREATE INDEX idx_members_date ON project_members(joined_date);
CREATE INDEX idx_users_phone ON users(phone_number);
CREATE INDEX idx_projects_category ON projects(category);
CREATE INDEX idx_tasks_rank ON project_tasks(priority_rank);
CREATE INDEX idx_members_level ON project_members(access_level);
CREATE INDEX idx_users_city ON users(city);
CREATE INDEX idx_projects_region ON projects(region);
CREATE INDEX idx_tasks_dependency ON project_tasks(dependency_task_id);
CREATE INDEX idx_users_postal ON users(postal_code);
CREATE INDEX idx_projects_end ON projects(end_date);
CREATE INDEX idx_tasks_title ON project_tasks(title);
CREATE INDEX idx_members_id ON project_members(member_id);
CREATE INDEX idx_users_id ON users(user_id);
CREATE INDEX idx_projects_id ON projects(project_id);
CREATE INDEX idx_tasks_id ON project_tasks(task_id);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_feedback ON project_tasks(feedback_notes);
CREATE INDEX idx_users_created ON users(created_at);
CREATE INDEX idx_projects_tags ON projects(tags);
CREATE INDEX idx_tasks_desc ON project_tasks(description);
CREATE INDEX idx_users_name ON users(username);
CREATE INDEX idx_projects_data ON projects(start_date, end_date);
CREATE INDEX idx_tasks_workload ON project_tasks(estimated_hours);
CREATE INDEX idx_members_join ON project_members(joined_date);
CREATE INDEX idx_users_login ON users(last_login);
CREATE INDEX idx_projects_financials ON projects(budget, priority_level);
CREATE INDEX idx_tasks_completion ON project_tasks(is_completed, due_date);
CREATE INDEX idx_members_link ON project_members(project_id, user_id);
CREATE INDEX idx_users_org ON users(department, role_name);
CREATE INDEX idx_projects_mgt ON projects(owner_id, status);
CREATE INDEX idx_tasks_tracking ON project_tasks(project_id, assigned_to);
CREATE INDEX idx_members_auth ON project_members(user_id, access_level);
CREATE INDEX idx_users_contact ON users(email, phone_number);
CREATE INDEX idx_projects_info ON projects(project_name, category);
CREATE INDEX idx_tasks_analysis ON project_tasks(complexity_score, priority_rank);
CREATE INDEX idx_members_assignment ON project_members(project_id, role_description);
CREATE INDEX idx_users_profile ON users(username, city, postal_code);
CREATE INDEX idx_projects_timing ON projects(start_date, status);
CREATE INDEX idx_tasks_scheduling ON project_tasks(due_date, estimated_hours);
CREATE INDEX idx_members_history ON project_members(joined_date, member_id);
CREATE INDEX idx_users_meta ON users(is_active, created_at);
CREATE INDEX idx_projects_tags_idx ON projects(tags);
CREATE INDEX idx_tasks_notes ON project_tasks(feedback_notes);
CREATE INDEX idx_members_meta ON project_members(member_id, joined_date);
CREATE INDEX idx_users_base ON users(user_id, username);
CREATE INDEX idx_projects_base ON projects(project_id, project_name);
CREATE INDEX idx_tasks_base ON project_tasks(task_id, project_id);
CREATE INDEX idx_members_base ON project_members(member_id, project_id);