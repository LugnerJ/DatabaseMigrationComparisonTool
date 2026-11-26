DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role_name VARCHAR(50),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(id),
    status VARCHAR(20),
    priority INTEGER
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_role VARCHAR(50),
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    created_by INTEGER REFERENCES users(id),
    status VARCHAR(20)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES users(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    resource_name VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON users TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN classification_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE users ADD COLUMN account_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(20);
ALTER TABLE users ADD COLUMN password_hash TEXT;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN payment_terms TEXT;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN last_password_reset TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE task_comments ADD COLUMN signature_data TEXT;
ALTER TABLE project_assignments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_name VARCHAR(100);
ALTER TABLE users ADD COLUMN sso_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN legal_reference VARCHAR(255);
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN invoice_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_mask INTEGER;
ALTER TABLE project_assignments ADD COLUMN procurement_id VARCHAR(50)