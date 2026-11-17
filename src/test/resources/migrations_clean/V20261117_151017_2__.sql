DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address TEXT,
    bio TEXT,
    date_of_birth DATE,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20),
    social_security_number VARCHAR(11)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    priority_level INTEGER,
    budget_allocated INTEGER,
    tags VARCHAR(255),
    client_name VARCHAR(255),
    objective TEXT,
    milestones_total INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    is_billed BOOLEAN DEFAULT FALSE,
    compliance_code VARCHAR(50),
    risk_assessment_score INTEGER,
    last_audit_date TIMESTAMP,
    documentation_url VARCHAR(500),
    category_id INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    effort_estimate_hours INTEGER,
    actual_hours_spent INTEGER,
    severity_level VARCHAR(20),
    dependency_task_id INTEGER,
    created_by INTEGER REFERENCES employees(id),
    last_modified_by INTEGER REFERENCES employees(id),
    attachment_path VARCHAR(500),
    version_number INTEGER DEFAULT 1,
    environment_target VARCHAR(50),
    is_urgent BOOLEAN DEFAULT FALSE,
    feedback_notes TEXT,
    review_status VARCHAR(50),
    reviewer_id INTEGER REFERENCES employees(id),
    approval_date TIMESTAMP WITH TIME ZONE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;
GRANT SELECT ON TABLE employees TO project_manager;
GRANT SELECT ON TABLE departments TO project_manager;

GRANT SELECT ON TABLE projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN country_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;

ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN approval_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN cloud_resource_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN vpc_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN subnet_mask VARCHAR(20);
ALTER TABLE projects ADD COLUMN dns_zone VARCHAR(100);
ALTER TABLE projects ADD COLUMN staging_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN production_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN architecture_diagram_blob OID;

ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN epic_key VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN git_branch_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN pull_request_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN uat_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN deployment_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN error_log_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN documentation_updated BOOLEAN DEFAULT TRUE;