DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_role;
DROP ROLE IF EXISTS api_service_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(id),
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE worker_role;
CREATE ROLE api_service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO worker_role;
GRANT SELECT, INSERT ON TABLE task_comments TO worker_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO api_service_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Tokyo', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Berlin', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Austin', 100000.00);

INSERT INTO users (username, email, department_id, bio) VALUES ('alice_eng', 'alice@company.com', 1, 'Senior Engineer');
INSERT INTO users (username, email, department_id, bio) VALUES ('bob_mkt', 'bob@company.com', 2, 'Marketing Lead');
INSERT INTO users (username, email, department_id, bio) VALUES ('charlie_hr', 'charlie@company.com', 3, 'HR Manager');
INSERT INTO users (username, email, department_id, bio) VALUES ('david_sales', 'david@company.com', 4, 'Sales Associate');
INSERT INTO users (username, email, department_id, bio) VALUES ('eve_sup', 'eve@company.com', 5, 'Support Tech');

INSERT INTO projects (title, description, status, manager_id) VALUES ('Core Migration', 'Database migration project', 'active', 1);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Brand Launch', 'Marketing campaign launch', 'planned', 2);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Staffing Update', 'Quarterly recruiting plan', 'active', 3);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Q3 Sales Blast', 'Sales outreach project', 'active', 4);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Support Portal', 'Self-service ticketing', 'planned', 5);

INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Schema Creation', 10, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Data Backup', 9, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (2, 'Social Media Post', 5, 2);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (3, 'Interview scheduling', 8, 3);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (4, 'Client Emails', 7, 4);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (5, 'FAQ Documentation', 6, 5);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Final Verification', 10, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (2, 'Drafting Ads', 4, 2);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (3, 'Reviewing Resumes', 5, 3);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (4, 'Lead Qualification', 8, 4);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting schema work.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Backup complete.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'Post ready for review.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 3, 'Scheduled 5 interviews.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 4, '100 emails sent.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (6, 5, 'FAQ live.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (7, 1, 'Verified.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (8, 2, 'Ad creative approved.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (9, 3, 'Resumes sorted.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (10, 4, 'High quality leads.');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Project Lead');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 3, 'Coordinator');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (4, 4, 'Sales Manager');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (5, 5, 'Tech Support');

ALTER TABLE users ADD COLUMN age INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE users ADD COLUMN preference_code INTEGER;

ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE projects ADD COLUMN target_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN approval_needed BOOLEAN;

ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;

ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN availability_start TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN availability_end TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN skill_level VARCHAR(50);

ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE departments ADD COLUMN region_id INTEGER;

ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN employee_id SERIAL;
ALTER TABLE users ADD COLUMN hire_date DATE;

ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_compliant BOOLEAN;
ALTER TABLE projects ADD COLUMN quality_standard_id INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;

ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN source_branch VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(10);

ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_flag VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_marked_as_spam BOOLEAN;
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(5);
ALTER TABLE task_comments ADD COLUMN character_count INTEGER;

ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN report_to_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN location_id INTEGER;

ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE departments ADD COLUMN portal_url TEXT;

GRANT manager_role TO api_service_user;
GRANT worker_role TO api_service_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM worker_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO worker_role;
GRANT USAGE ON SCHEMA public TO worker_role;
GRANT USAGE ON SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO api_service_user;

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_assignment_project ON project_assignments(project_id);
CREATE INDEX idx_comment_author ON task_comments(author_id);
CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_project_title ON projects(title);
CREATE INDEX idx_task_title ON project_tasks(title);
CREATE INDEX idx_dept_location ON departments(location);
CREATE INDEX idx_assignment_role ON project_assignments(role_name);