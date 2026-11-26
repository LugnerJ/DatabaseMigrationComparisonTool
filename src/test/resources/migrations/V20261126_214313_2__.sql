DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    due_date DATE,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Marketing', 'MKT', 'Building B', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2023-01-10', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, '2023-02-15', 92000);

INSERT INTO projects (project_name, start_date, end_date, priority, status, description) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 'Active', 'Moving legacy infrastructure to AWS');
INSERT INTO projects (project_name, start_date, end_date, priority, status, description) VALUES ('Internal Portal', '2024-03-01', '2024-06-30', 2, 'Planning', 'Developing a new employee portal');

INSERT INTO tasks (project_id, assigned_to, task_name, due_date, estimated_hours) VALUES (1, 1, 'Database Schema Design', '2024-02-01', 40);
INSERT INTO tasks (project_id, assigned_to, task_name, due_date, estimated_hours) VALUES (1, 2, 'IAM Role Configuration', '2024-02-15', 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Office';
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES employees(id);
ALTER TABLE task_comments ADD COLUMN importance_rating INTEGER DEFAULT 3;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER REFERENCES tasks(id);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN internal_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN request_id INTEGER;
ALTER TABLE task_comments ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN org_unit_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN recurring_pattern VARCHAR(100);
ALTER TABLE projects ADD COLUMN closure_date DATE;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN system_log_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN operational_region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_id INTEGER;
ALTER TABLE employees ADD COLUMN access_level_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE tasks ADD COLUMN status_update_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER REFERENCES employees(id);
ALTER TABLE task_comments ADD COLUMN is_visible_to_client BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_office_location VARCHAR(255);
ALTER TABLE tasks ADD COLUMN internal_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN display_order INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN previous_employment_years INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE tasks ADD COLUMN work_log_hours NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN impact_factor INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN moderation_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN skills_json VARCHAR(2000);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN dependency_ids VARCHAR(500);
ALTER TABLE projects ADD COLUMN branding_template VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE tasks ADD COLUMN auto_close_after_days INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hourly_limit INTEGER;
ALTER TABLE task_comments ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN governance_policy_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN escalation_contact_id INTEGER REFERENCES employees(id);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER REFERENCES task_comments(id);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE departments ADD COLUMN quality_score INTEGER;
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_list VARCHAR(1000);
ALTER TABLE project_assignments ADD COLUMN capacity_plan_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN certification_list VARCHAR(1000);
ALTER TABLE departments ADD COLUMN iso_standard_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN access_scope VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN preferred_shift VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN escalation_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN resource_group_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN client_access_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(50)