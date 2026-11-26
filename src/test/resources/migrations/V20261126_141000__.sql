DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS audit_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    role VARCHAR(50),
    hired_date DATE,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE team_members (
    member_id INTEGER PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    join_date DATE,
    skills TEXT[]
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    due_date DATE
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    performed_by VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT SELECT, INSERT, UPDATE ON team_members TO application_user;
GRANT SELECT ON audit_logs TO audit_user;
INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Sales', 'London', 2000000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Berlin', 1000000.00);
INSERT INTO users (user_id, username, email, department_id, role, hired_date, is_admin) VALUES (1, 'admin_user', 'admin@company.com', 1, 'Manager', '2020-01-01', TRUE);
INSERT INTO users (user_id, username, email, department_id, role, hired_date, is_admin) VALUES (2, 'dev_lead', 'lead@company.com', 1, 'Lead Developer', '2020-05-15', FALSE);
INSERT INTO users (user_id, username, email, department_id, role, hired_date, is_admin) VALUES (3, 'sales_rep', 'rep@company.com', 2, 'Sales Associate', '2021-02-10', FALSE);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority) VALUES (101, 'Migration Alpha', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority) VALUES (102, 'Q3 Expansion', '2023-07-01', '2023-09-30', 2, 2);
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, status, due_date) VALUES (1001, 101, 'Setup DB', 'Initialize base schema', 2, 'Completed', '2023-01-15');
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, status, due_date) VALUES (1002, 101, 'Security Audit', 'Perform code review', 1, 'Pending', '2023-02-01');
INSERT INTO task_comments (comment_id, task_id, user_id, content) VALUES (5001, 1001, 2, 'Initial schema design finished.');
INSERT INTO task_comments (comment_id, task_id, user_id, content) VALUES (5002, 1001, 1, 'Reviewed and approved.');
INSERT INTO team_members (member_id, user_id, join_date, skills) VALUES (1, 2, '2020-05-15', ARRAY['PostgreSQL', 'SQL', 'Python']);
INSERT INTO project_assignments (assignment_id, project_id, user_id, role_assigned) VALUES (1, 101, 2, 'Tech Lead');
INSERT INTO project_assignments (assignment_id, project_id, user_id, role_assigned) VALUES (2, 101, 1, 'Product Owner');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'departments', 1, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'departments', 2, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'users', 1, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'users', 2, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'projects', 101, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'tasks', 1001, 'dev_lead');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'tasks', 1002, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'tasks', 1001, 'dev_lead');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE team_members ADD COLUMN availability_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN personal_bio TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE team_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE team_members ADD COLUMN office_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN tech_stack TEXT[];
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE team_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE tasks ADD COLUMN kanban_column VARCHAR(50);
ALTER TABLE users ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN operational_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE team_members ADD COLUMN certifications TEXT[];
ALTER TABLE task_comments ADD COLUMN view_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN geo_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN quality_score NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE team_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER REFERENCES task_comments(comment_id);
ALTER TABLE project_assignments ADD COLUMN project_phase_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE users ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE team_members ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE audit_logs ADD COLUMN environment_info VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_graph_node_id VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN overhead_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE team_members ADD COLUMN team_lead_user_id INTEGER REFERENCES users(user_id);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN work_arrangement VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN system_state_snapshot TEXT;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE team_members ADD COLUMN performance_review_date DATE;
ALTER TABLE task_comments ADD COLUMN moderation_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN server_node_id VARCHAR(50)