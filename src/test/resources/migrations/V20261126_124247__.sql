DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS report_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    office_location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    cost_center INTEGER,
    regional_code CHAR(3),
    last_audit DATE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    phone_number VARCHAR(50),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    employee_level INTEGER,
    performance_rating INTEGER,
    termination_date DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(id),
    budget_allocated NUMERIC(15, 2),
    confidentiality_level VARCHAR(20),
    client_name VARCHAR(255),
    region VARCHAR(100),
    project_type VARCHAR(50),
    is_internal BOOLEAN
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    task_description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    progress_percentage INTEGER,
    priority_level VARCHAR(20),
    blocked_by_task_id INTEGER,
    created_by INTEGER,
    updated_at TIMESTAMP,
    status_code VARCHAR(10)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    commenter_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP,
    is_pinned BOOLEAN,
    attachment_path VARCHAR(500),
    visibility_mode VARCHAR(20),
    revision_number INTEGER,
    reaction_count INTEGER
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date DATE,
    role_description VARCHAR(255),
    allocation_percentage INTEGER,
    is_lead BOOLEAN,
    assignment_type VARCHAR(50),
    billing_rate NUMERIC(10, 2),
    department_override_id INTEGER REFERENCES departments(id)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON tasks TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
GRANT SELECT ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT analyst_role TO report_user;
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN is_verified BOOLEAN;
ALTER TABLE departments ADD COLUMN secondary_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE departments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN organizational_unit_id INTEGER;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN secondary_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN milestone_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN effort_variance INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN system_message_flag BOOLEAN;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN location_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN timesheet_approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER