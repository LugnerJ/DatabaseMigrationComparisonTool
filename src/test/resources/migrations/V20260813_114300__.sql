DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department_code INTEGER,
    office_location VARCHAR(100),
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users_profiles(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date DATE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);
INSERT INTO users_profiles (username, email, department_code, office_location) VALUES ('admin_user', 'admin@corp.com', 101, 'Building A');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Database Migration Phase 1', CURRENT_DATE, 50000.00, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'Schema Design', 'Define table structures and indexes', 1, 40);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting the implementation phase now.');
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
ALTER TABLE users_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN hire_date DATE;
ALTER TABLE users_profiles ADD COLUMN clearance_level INTEGER;
ALTER TABLE users_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN original_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_ref VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
CREATE INDEX idx_user_email ON users_profiles(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_project ON project_assignments(project_id);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_user_dept ON users_profiles(department_code);
CREATE INDEX idx_projects_budget ON projects(budget);
CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_comment_author ON task_comments(author_id);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_title ON project_tasks(title);
CREATE INDEX idx_user_username ON users_profiles(username);
CREATE INDEX idx_project_date ON projects(start_date);
CREATE INDEX idx_comment_date ON task_comments(created_at);
CREATE INDEX idx_assignment_date ON project_assignments(assignment_date);
CREATE INDEX idx_project_type ON projects(project_type);
CREATE INDEX idx_task_complexity ON project_tasks(complexity_rating);
CREATE INDEX idx_user_clearance ON users_profiles(clearance_level);
CREATE INDEX idx_task_status_flag ON project_tasks(is_flagged);
CREATE INDEX idx_project_compliance ON projects(compliance_flag);
CREATE INDEX idx_comment_pinned ON task_comments(is_pinned);
CREATE INDEX idx_assignment_skill ON project_assignments(skill_level);
CREATE INDEX idx_user_hire_date ON users_profiles(hire_date);
CREATE INDEX idx_project_client ON projects(client_name);
CREATE INDEX idx_task_hours ON project_tasks(actual_hours);
CREATE INDEX idx_comment_thread ON task_comments(thread_id);
CREATE INDEX idx_assignment_rate ON project_assignments(hourly_rate);
CREATE INDEX idx_user_mgr ON users_profiles(manager_id);
CREATE INDEX idx_project_ref ON projects(external_reference);
CREATE INDEX idx_task_subtasks ON project_tasks(sub_task_count);
CREATE INDEX idx_comment_reaction ON task_comments(reaction_code);
CREATE INDEX idx_assignment_alloc ON project_assignments(allocation_percentage);
CREATE INDEX idx_user_job_title ON users_profiles(job_title);
CREATE INDEX idx_project_priority_score ON projects(priority_score);
CREATE INDEX idx_task_orig_est ON project_tasks(original_estimate);
CREATE INDEX idx_comment_attachment ON task_comments(attachment_ref);
CREATE INDEX idx_assignment_pm ON project_assignments(project_manager_id);
CREATE INDEX idx_user_active ON users_profiles(is_active);
CREATE INDEX idx_project_end_date ON projects(end_date);
CREATE INDEX idx_task_description_idx ON project_tasks(description);
CREATE INDEX idx_comment_text_idx ON task_comments(comment_text);
CREATE INDEX idx_assignment_notes_idx ON project_assignments(notes);