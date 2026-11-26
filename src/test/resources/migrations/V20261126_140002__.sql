DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address TEXT,
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated INTEGER,
    department_owner_id INTEGER REFERENCES departments(id),
    project_lead_id INTEGER REFERENCES employees(id),
    priority_level INTEGER,
    is_confidential BOOLEAN DEFAULT FALSE,
    notes TEXT,
    tag_list TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER,
    complexity_score INTEGER,
    created_by_user VARCHAR(100),
    review_date DATE,
    archived_status BOOLEAN DEFAULT FALSE,
    task_description TEXT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT, UPDATE(is_completed, completion_percentage) ON project_tasks TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN skills_inventory TEXT;
ALTER TABLE employees ADD COLUMN language_proficiencies TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_profile_url TEXT;
ALTER TABLE employees ADD COLUMN github_profile_url TEXT;
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_messenger_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;

ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE projects ADD COLUMN software_stack_overview TEXT;
ALTER TABLE projects ADD COLUMN external_vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN repository_link TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN architectural_style VARCHAR(100);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN support_hours_coverage VARCHAR(100);
ALTER TABLE projects ADD COLUMN maintenance_window_start TIME;
ALTER TABLE projects ADD COLUMN maintenance_window_end TIME;
ALTER TABLE projects ADD COLUMN sla_agreement_percent NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN stakeholder_email_list TEXT;
ALTER TABLE projects ADD COLUMN disaster_recovery_plan TEXT;
ALTER TABLE projects ADD COLUMN encryption_standard VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN estimated_hours_required INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours_logged INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_assigned_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dev_assigned_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN branch_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN pull_request_url TEXT;
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN deployment_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN rollback_instructions TEXT;
ALTER TABLE project_tasks ADD COLUMN technical_debt_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN refactoring_needed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN documentation_updated BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN customer_facing_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN release_version VARCHAR(20);