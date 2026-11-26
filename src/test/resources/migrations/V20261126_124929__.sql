DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER REFERENCES tasks(id);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN contact_person_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percent INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN mood_index INTEGER;
ALTER TABLE project_assignments ADD COLUMN skills_required TEXT;
ALTER TABLE project_assignments ADD COLUMN override_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE task_comments ADD COLUMN digital_signature BYTEA;
ALTER TABLE task_comments ADD COLUMN flagged_as_spam BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_access_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN audit_trail_id UUID;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN governance_policy VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE tasks ADD COLUMN automation_script_id INTEGER;
ALTER TABLE tasks ADD COLUMN execution_priority INTEGER;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN secondary_department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level_bits INTEGER;
ALTER TABLE employees ADD COLUMN tax_residency VARCHAR(5);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_hold BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE departments ADD COLUMN cluster_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN cross_reference_url VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_role_description TEXT