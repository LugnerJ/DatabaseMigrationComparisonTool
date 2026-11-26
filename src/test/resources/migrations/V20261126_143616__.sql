DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    headquarters_address TEXT,
    internal_code VARCHAR(50)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line_1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    is_full_time BOOLEAN,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    client_name VARCHAR(255),
    project_lead_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    is_confidential BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE,
    phase VARCHAR(50),
    notes TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    details TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER,
    reviewer_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP WITH TIME ZONE,
    priority_label VARCHAR(20),
    milestone_name VARCHAR(255)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN employee_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN office_building_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN primary_skill_set TEXT;
ALTER TABLE employees ADD COLUMN secondary_skill_set TEXT;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN requires_audit BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE projects ADD COLUMN project_logo_path TEXT;
ALTER TABLE projects ADD COLUMN feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN;
ALTER TABLE projects ADD COLUMN payment_terms TEXT;
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN is_blocking BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN git_branch_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN rejection_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN time_spent_on_testing INTEGER;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;