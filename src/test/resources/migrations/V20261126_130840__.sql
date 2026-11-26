DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_budgets;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_code VARCHAR(10)
);

CREATE TABLE project_budgets (
    budget_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    total_amount NUMERIC(15, 2),
    allocated_amount NUMERIC(15, 2),
    currency_code VARCHAR(3),
    fiscal_year INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_user_id INTEGER REFERENCES users_system(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_system(user_id),
    hours_logged NUMERIC(10, 2),
    work_date DATE
);

GRANT SELECT, INSERT, UPDATE ON users_system TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT SELECT, INSERT ON project_assignments TO developer_role;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

INSERT INTO users_system (username, email, role_name) VALUES ('admin_user', 'admin@corp.com', 'manager');
INSERT INTO users_system (username, email, role_name) VALUES ('dev_one', 'dev1@corp.com', 'developer');
INSERT INTO users_system (username, email, role_name) VALUES ('intern_a', 'intern@corp.com', 'intern');

INSERT INTO projects (name, description, status, department_code) VALUES ('Alpha', 'Core infrastructure', 'active', 'IT');
INSERT INTO projects (name, description, status, department_code) VALUES ('Beta', 'Customer portal', 'planned', 'SALES');

INSERT INTO project_budgets (project_id, total_amount, allocated_amount, currency_code, fiscal_year) VALUES (1, 50000.00, 10000.00, 'USD', 2024);
INSERT INTO project_budgets (project_id, total_amount, allocated_amount, currency_code, fiscal_year) VALUES (2, 25000.00, 5000.00, 'USD', 2024);

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup Database', 1, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'API Documentation', 2, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Login Page UI', 1, 40);

INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 1, 'admin');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 2, 'member');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (2, 3, 'read-only');

ALTER TABLE users_system ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_budgets ADD COLUMN audit_trail TEXT;
ALTER TABLE project_assignments ADD COLUMN status_log TEXT;
ALTER TABLE project_members ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_budgets ADD COLUMN department_head VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN approved_by_user_id INTEGER;
ALTER TABLE project_members ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE users_system ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_budgets ADD COLUMN vendor_name VARCHAR(150);
ALTER TABLE project_assignments ADD COLUMN complexity_adjusted_hours NUMERIC(10,2);
ALTER TABLE project_members ADD COLUMN skill_tags TEXT;
ALTER TABLE users_system ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN location_region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE project_budgets ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN submission_id UUID DEFAULT gen_random_uuid();
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE users_system ADD COLUMN salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN technical_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_budgets ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN quality_rating INTEGER;
ALTER TABLE project_members ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE users_system ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_budgets ADD COLUMN transaction_ref_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN extra_data TEXT;
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE users_system ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_budgets ADD COLUMN ledger_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE project_members ADD COLUMN onboarded_date DATE;
ALTER TABLE users_system ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_budgets ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_members ADD COLUMN project_role_desc TEXT;
ALTER TABLE users_system ADD COLUMN job_title VARCHAR(100)