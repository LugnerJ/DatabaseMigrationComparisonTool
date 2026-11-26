DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_base;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users_base (
    user_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    username TEXT NOT NULL UNIQUE,
    email TEXT UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    title TEXT NOT NULL,
    description TEXT,
    budget_limit NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    priority_level INTEGER
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_base(user_id),
    biography TEXT,
    skills TEXT[],
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users_base(user_id),
    title TEXT,
    status TEXT,
    estimated_hours INTEGER,
    priority_code VARCHAR(10)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_base(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_base(user_id),
    role_name TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON organizations TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
ALTER TABLE organizations ADD COLUMN contact_email TEXT;
ALTER TABLE organizations ADD COLUMN registry_code TEXT;
ALTER TABLE users_base ADD COLUMN department TEXT;
ALTER TABLE users_base ADD COLUMN office_location TEXT;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_reference TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE user_profiles ADD COLUMN preferred_language TEXT;
ALTER TABLE user_profiles ADD COLUMN theme_preference TEXT;
ALTER TABLE project_milestones ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_milestones ADD COLUMN verification_status TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary_lead BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN access_level TEXT;
INSERT INTO organizations (org_name, contact_email, registry_code) VALUES ('Global Tech', 'info@global.tech', 'REG-001');
INSERT INTO users_base (username, email, department) VALUES ('admin_user', 'admin@global.tech', 'IT');
INSERT INTO projects (org_id, title, budget_limit) VALUES (1, 'Alpha Initiative', 50000.00);
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initial Setup', 'IN_PROGRESS');
INSERT INTO task_comments (task_id, content) VALUES (1, 'Task started today');
INSERT INTO user_profiles (user_id, biography) VALUES (1, 'Lead Architect');
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Alpha Launch');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Owner');
CREATE INDEX idx_org_name ON organizations(org_name);
CREATE INDEX idx_user_email ON users_base(email);
CREATE INDEX idx_project_title ON projects(title);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_milestone_project ON project_milestones(project_id);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_profile_user ON user_profiles(user_id);
CREATE INDEX idx_tasks_priority ON project_tasks(priority_code);
CREATE INDEX idx_projects_budget ON projects(budget_limit);
CREATE INDEX idx_users_dept ON users_base(department);
CREATE INDEX idx_org_active ON organizations(is_active);
CREATE INDEX idx_comments_created ON task_comments(created_at);
CREATE INDEX idx_milestone_deadline ON project_milestones(deadline);
CREATE INDEX idx_tasks_due ON project_tasks(due_date);
CREATE INDEX idx_assignments_role ON project_assignments(role_name);
CREATE INDEX idx_users_hire ON users_base(hire_date);
CREATE INDEX idx_projects_end ON projects(end_date);
CREATE INDEX idx_profiles_lang ON user_profiles(preferred_language);
CREATE INDEX idx_tasks_complex ON project_tasks(complexity_score);
CREATE INDEX idx_org_registry ON organizations(registry_code);
CREATE INDEX idx_projects_manager ON projects(project_manager_id);
CREATE INDEX idx_users_grade ON users_base(salary_grade);
CREATE INDEX idx_comments_public ON task_comments(is_public);
CREATE INDEX idx_milestones_priority ON project_milestones(priority_level);
CREATE INDEX idx_assignments_primary ON project_assignments(is_primary_lead);
CREATE INDEX idx_projects_client ON projects(client_reference);
CREATE INDEX idx_users_office ON users_base(office_location);
CREATE INDEX idx_profiles_last_login ON user_profiles(last_login)