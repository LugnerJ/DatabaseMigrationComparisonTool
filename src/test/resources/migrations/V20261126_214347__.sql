DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    birth_date DATE,
    department VARCHAR(100),
    office_location VARCHAR(100),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    description TEXT,
    manager_id INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_assigned VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_user_id INTEGER REFERENCES system_users(user_id),
    completed_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    resource_type VARCHAR(50),
    resource_id INTEGER,
    allocated_hours INTEGER
);
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;
GRANT SELECT ON system_users TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
INSERT INTO system_users (username, email) VALUES ('admin_root', 'admin@internal.corp');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Alpha Migration', CURRENT_DATE, 50000.00, 'IN_PROGRESS');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (1, 'System', 'Administrator', 'IT');
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Initial Schema Setup', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Migration started successfully.');
INSERT INTO project_assignments (task_id, resource_type, resource_id, allocated_hours) VALUES (1, 'Server', 101, 40);
CREATE INDEX idx_user_username ON system_users(username);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_comment_task_id ON task_comments(task_id);
CREATE INDEX idx_assignment_task_id ON project_assignments(task_id);
CREATE INDEX idx_project_member_user ON project_members(user_id);
CREATE INDEX idx_project_member_proj ON project_members(project_id);
CREATE INDEX idx_task_assigned_user ON project_tasks(assigned_user_id);
CREATE INDEX idx_profile_user_id ON user_profiles(user_id);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_comment_user ON task_comments(user_id);
CREATE INDEX idx_assignment_resource ON project_assignments(resource_id);
CREATE INDEX idx_system_users_email ON system_users(email);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_task_comments_created ON task_comments(created_at);
CREATE INDEX idx_system_users_created ON system_users(created_at);
CREATE INDEX idx_projects_budget ON projects(budget);
CREATE INDEX idx_projects_dates ON projects(start_date, end_date);
CREATE INDEX idx_tasks_completion ON project_tasks(completed_at);
CREATE INDEX idx_user_profiles_dept ON user_profiles(department);
CREATE INDEX idx_user_profiles_location ON user_profiles(office_location);
CREATE INDEX idx_project_members_role ON project_members(role_assigned);
CREATE INDEX idx_assignments_type ON project_assignments(resource_type);
CREATE INDEX idx_system_users_active ON system_users(is_active);
CREATE INDEX idx_projects_manager_id ON projects(manager_id);
CREATE INDEX idx_task_assigned_user_id ON project_tasks(assigned_user_id);
CREATE INDEX idx_task_comments_user_id ON task_comments(user_id);
CREATE INDEX idx_project_members_project_id ON project_members(project_id);
CREATE INDEX idx_project_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_project_assignments_task_id ON project_assignments(task_id);
CREATE INDEX idx_user_profiles_user_id ON user_profiles(user_id);
CREATE INDEX idx_system_users_account_level ON system_users(account_level);
CREATE INDEX idx_projects_project_name ON projects(project_name);
CREATE INDEX idx_project_tasks_task_title ON project_tasks(task_title);
CREATE INDEX idx_task_comments_comment_text ON task_comments(comment_text);
CREATE INDEX idx_project_assignments_resource_type ON project_assignments(resource_type);
CREATE INDEX idx_user_profiles_first_name ON user_profiles(first_name);
CREATE INDEX idx_user_profiles_last_name ON user_profiles(last_name);
CREATE INDEX idx_project_members_joined_date ON project_members(joined_date);
CREATE INDEX idx_projects_start_date ON projects(start_date);
CREATE INDEX idx_projects_end_date ON projects(end_date);
CREATE INDEX idx_task_due_date_priority ON project_tasks(due_date, priority)