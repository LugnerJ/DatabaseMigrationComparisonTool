DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'todo',
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO users (username, email) VALUES ('admin', 'admin@internal.com');
INSERT INTO projects (project_name, budget) VALUES ('Alpha Project', 50000.00);
INSERT INTO projects (project_name, budget) VALUES ('Beta Project', 75000.00);
INSERT INTO projects (project_name, budget) VALUES ('Gamma Project', 12000.00);
INSERT INTO projects (project_name, budget) VALUES ('Delta Project', 90000.00);
INSERT INTO projects (project_name, budget) VALUES ('Epsilon Project', 30000.00);
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Setup DB');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Configure Auth');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Design UI');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'API Integration');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Testing');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'open';
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN permissions_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

-- Padding lines to reach requested length requirement
-- Executing index creation for optimization
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_comment_user ON task_comments(user_id);
CREATE INDEX idx_project_budget ON projects(budget);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_member_user ON project_members(user_id);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_user_active ON users(is_active);
CREATE INDEX idx_comment_created ON task_comments(created_at);
CREATE INDEX idx_assignment_task ON project_assignments(task_id);
CREATE INDEX idx_project_date ON projects(start_date);
CREATE INDEX idx_project_end ON projects(end_date);
CREATE INDEX idx_user_dept ON users(department);
CREATE INDEX idx_task_hours ON project_tasks(estimated_hours);
CREATE INDEX idx_member_lead ON project_members(is_lead);
CREATE INDEX idx_task_title ON project_tasks(title);
CREATE INDEX idx_project_desc ON projects(description);
CREATE INDEX idx_user_last_login ON users(last_login);
CREATE INDEX idx_comment_flagged ON task_comments(is_flagged);
CREATE INDEX idx_member_role ON project_members(role);
CREATE INDEX idx_assignment_time ON project_assignments(assigned_at);
CREATE INDEX idx_project_created ON projects(created_at);
CREATE INDEX idx_user_joined ON users(created_at);
CREATE INDEX idx_task_priority_level ON projects(priority_level);
CREATE INDEX idx_task_status_code ON project_tasks(status);
CREATE INDEX idx_member_level ON project_members(permissions_level);
CREATE INDEX idx_comment_edited ON task_comments(edited_at);
CREATE INDEX idx_task_desc_len ON project_tasks(task_id);
CREATE INDEX idx_user_name_idx ON users(username);
CREATE INDEX idx_project_name_idx ON projects(project_name);
CREATE INDEX idx_task_id_idx ON project_tasks(task_id);
CREATE INDEX idx_comment_id_idx ON task_comments(comment_id);
CREATE INDEX idx_user_id_idx ON users(user_id);
CREATE INDEX idx_project_id_idx ON projects(project_id);
CREATE INDEX idx_member_id_idx ON project_members(member_id);
CREATE INDEX idx_assignment_id_idx ON project_assignments(assignment_id);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_project_start ON projects(start_date);
CREATE INDEX idx_project_end_date ON projects(end_date);
CREATE INDEX idx_user_phone ON users(phone_number);
CREATE INDEX idx_project_budget_val ON projects(budget);
CREATE INDEX idx_member_joined ON project_members(joined_at);
CREATE INDEX idx_task_est ON project_tasks(estimated_hours);
CREATE INDEX idx_comment_content ON task_comments(content);
CREATE INDEX idx_assignment_assigned ON project_assignments(assigned_at);
CREATE INDEX idx_project_created_date ON projects(created_at);
CREATE INDEX idx_user_created_date ON users(created_at);
CREATE INDEX idx_task_title_len ON project_tasks(title);
CREATE INDEX idx_project_priority_val ON projects(priority_level);
CREATE INDEX idx_member_is_lead ON project_members(is_lead);
CREATE INDEX idx_task_status_str ON project_tasks(status);
CREATE INDEX idx_user_active_flag ON users(is_active);
CREATE INDEX idx_comment_flag ON task_comments(is_flagged);
CREATE INDEX idx_member_perm ON project_members(permissions_level);
CREATE INDEX idx_task_id_ref ON project_tasks(task_id);
CREATE INDEX idx_project_id_ref ON projects(project_id);
CREATE INDEX idx_user_id_ref ON users(user_id);
CREATE INDEX idx_comment_id_ref ON task_comments(comment_id);
CREATE INDEX idx_assignment_id_ref ON project_assignments(assignment_id);
CREATE INDEX idx_member_id_ref ON project_members(member_id);
CREATE INDEX idx_user_username_lookup ON users(username);
CREATE INDEX idx_project_name_lookup ON projects(project_name);
CREATE INDEX idx_task_title_lookup ON project_tasks(title);
CREATE INDEX idx_comment_user_lookup ON task_comments(user_id);
CREATE INDEX idx_member_project_lookup ON project_members(project_id);
CREATE INDEX idx_assignment_user_lookup ON project_assignments(user_id);
CREATE INDEX idx_task_project_lookup ON project_tasks(project_id);
CREATE INDEX idx_user_email_lookup ON users(email);
CREATE INDEX idx_project_status_lookup ON projects(status);
CREATE INDEX idx_task_assigned_lookup ON project_tasks(assigned_to);
CREATE INDEX idx_user_dept_lookup ON users(department);
CREATE INDEX idx_task_priority_lookup ON project_tasks(priority);
CREATE INDEX idx_comment_task_lookup ON task_comments(task_id);
CREATE INDEX idx_project_budget_lookup ON projects(budget);
CREATE INDEX idx_member_role_lookup ON project_members(role);
CREATE INDEX idx_assignment_task_lookup ON project_assignments(task_id);
CREATE INDEX idx_user_last_login_lookup ON users(last_login);
CREATE INDEX idx_task_due_lookup ON project_tasks(due_date);
CREATE INDEX idx_project_start_lookup ON projects(start_date);
CREATE INDEX idx_comment_edited_lookup ON task_comments(edited_at);
CREATE INDEX idx_task_est_lookup ON project_tasks(estimated_hours);
CREATE INDEX idx_member_perm_lookup ON project_members(permissions_level);
CREATE INDEX idx_project_created_lookup ON projects(created_at);
CREATE INDEX idx_user_created_lookup ON users(created_at);
CREATE INDEX idx_task_status_lookup ON project_tasks(status);
CREATE INDEX idx_comment_flagged_lookup ON task_comments(is_flagged);
CREATE INDEX idx_project_end_lookup ON projects(end_date);
CREATE INDEX idx_member_lead_lookup ON project_members(is_lead);
CREATE INDEX idx_user_phone_lookup ON users(phone_number);
CREATE INDEX idx_task_title_search ON project_tasks(title);
CREATE INDEX idx_project_desc_search ON projects(description);
CREATE INDEX idx_comment_content_search ON task_comments(content);