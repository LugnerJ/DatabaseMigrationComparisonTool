DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS user_alice;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address VARCHAR(500),
    is_remote BOOLEAN DEFAULT FALSE,
    years_experience INTEGER DEFAULT 0,
    performance_rating SMALLINT,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated INTEGER,
    priority_level SMALLINT,
    project_lead_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id),
    documentation_url VARCHAR(1000),
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completion_percentage SMALLINT DEFAULT 0,
    is_blocked BOOLEAN DEFAULT FALSE,
    notes TEXT,
    severity_level VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assignment_start DATE,
    assignment_end DATE,
    hourly_rate_override INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER user_alice WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;

GRANT manager_role TO user_alice;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building_id INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN has_health_insurance BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN session_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN prefered_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(1000);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(1000);
ALTER TABLE projects ADD COLUMN jira_board_url VARCHAR(1000);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_company_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_hours_estimated INTEGER;
ALTER TABLE projects ADD COLUMN risk_factor SMALLINT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN is_automated_test BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN failure_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN success_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN last_tested_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN build_version VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN code_review_score SMALLINT;
ALTER TABLE project_tasks ADD COLUMN refactor_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN timezone VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month SMALLINT;
ALTER TABLE departments ADD COLUMN office_phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_international BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN support_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN hr_representative_id INTEGER;
ALTER TABLE departments ADD COLUMN legal_entity_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN registered_address VARCHAR(500);
ALTER TABLE departments ADD COLUMN vat_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN registration_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN industry_sector VARCHAR(100);