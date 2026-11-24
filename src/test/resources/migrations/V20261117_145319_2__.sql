DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL UNIQUE,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    office_location TEXT
);
CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    priority_level INTEGER DEFAULT 1
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    post_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users (username, password_hash, email) VALUES ('admin_user', 'iAmAHighlySecure!Password!1', 'admin@corp.com');
INSERT INTO users (username, password_hash, email) VALUES ('dev_user', 'iAmAHighlySecure!Password!1', 'dev@corp.com');
INSERT INTO departments (dept_name, budget, office_location) VALUES ('Engineering', 5000000.00, 'Building A');
INSERT INTO departments (dept_name, budget, office_location) VALUES ('Human Resources', 1000000.00, 'Building B');
INSERT INTO projects (project_name, manager_id) VALUES ('System Migration', 1);
INSERT INTO project_milestones (project_id, title) VALUES (1, 'Initial Setup');
INSERT INTO tasks (milestone_id, assigned_to, title) VALUES (1, 2, 'Setup Database');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Standard initial comment for audit trail');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Acknowledged and starting work');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_milestones_project ON project_milestones(project_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_emp_dept ON employee_details(dept_id);
GRANT SELECT ON users TO PUBLIC;
GRANT SELECT, INSERT, UPDATE ON projects TO PUBLIC;
GRANT SELECT, INSERT, UPDATE ON tasks TO PUBLIC;
GRANT SELECT, INSERT ON task_comments TO PUBLIC;
GRANT SELECT ON departments TO PUBLIC;
REVOKE ALL ON employee_details FROM PUBLIC;
ALTER TABLE users ADD COLUMN last_updated_by TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE users ADD COLUMN job_title TEXT;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT;
ALTER TABLE users ADD COLUMN theme_preference TEXT;
ALTER TABLE users ADD COLUMN timezone TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN actual_hours NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN category TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN external_reference TEXT;
ALTER TABLE tasks ADD COLUMN severity_level TEXT;
ALTER TABLE tasks ADD COLUMN blockage_reason TEXT;
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN actual_spend NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN project_status TEXT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE projects ADD COLUMN quality_score INTEGER;
ALTER TABLE projects ADD COLUMN delivery_phase TEXT;
ALTER TABLE projects ADD COLUMN technical_notes TEXT;
ALTER TABLE projects ADD COLUMN version_number TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code TEXT;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN standard_work_hours TEXT;
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE departments ADD COLUMN site_code TEXT;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE departments ADD COLUMN fax_number TEXT;
ALTER TABLE departments ADD COLUMN operational_status TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_scope TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE task_comments ADD COLUMN read_by_ids TEXT;
ALTER TABLE task_comments ADD COLUMN system_generated BOOLEAN;
ALTER TABLE task_comments ADD COLUMN verification_status TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN vacation_entitlement_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN certification_level TEXT;
ALTER TABLE project_assignments ADD COLUMN security_clearance TEXT;
ALTER TABLE project_assignments ADD COLUMN hardware_assigned_ids TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN contract_type TEXT