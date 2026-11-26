DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    location VARCHAR(255)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    start_date DATE,
    deadline DATE,
    priority INTEGER,
    description TEXT
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (name, code, budget, location) VALUES ('Engineering', 'ENG', 500000, 'Building A');
INSERT INTO departments (name, code, budget, location) VALUES ('Marketing', 'MKT', 200000, 'Building B');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, 'Lead');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000, 'Dev');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000, 'Analyst');
INSERT INTO projects (department_id, name, status, start_date, priority, description) VALUES (1, 'Cloud Migration', 'In Progress', '2023-01-01', 1, 'Move to cloud infrastructure');
INSERT INTO projects (department_id, name, status, start_date, priority, description) VALUES (1, 'Security Audit', 'Planned', '2023-06-01', 2, 'Comprehensive security review');
INSERT INTO tasks (project_id, employee_id, title, status, due_date, estimated_hours) VALUES (1, 1, 'Database Schema', 'Active', '2023-07-01', 40);
INSERT INTO tasks (project_id, employee_id, title, status, due_date, estimated_hours) VALUES (1, 2, 'API Implementation', 'Active', '2023-07-15', 80);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Starting database design today.', 1);
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 2, 'Contributor');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (2, 2, 'Consultant');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN lead_employee_id INTEGER;
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN department_access BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN establishment_date DATE;
ALTER TABLE employees ADD COLUMN profile_image_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN reference_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN sub_project_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_exists BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN work_shift VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN shift_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_goal_date DATE;
ALTER TABLE tasks ADD COLUMN validation_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN weekly_hours_cap INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN remote_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_wiki_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE tasks ADD COLUMN automated_deployment_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN mentioned_users TEXT;
ALTER TABLE project_assignments ADD COLUMN contractor_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN contract_expiry_date DATE;
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE task_comments ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100)