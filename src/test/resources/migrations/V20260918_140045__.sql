DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_reader;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT,
    department_id INT REFERENCES departments(department_id),
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    status VARCHAR(50),
    priority INT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    priority_level VARCHAR(20)
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO migration_admin;

GRANT SELECT ON TABLE departments TO migration_reader;
GRANT SELECT ON TABLE employees TO migration_reader;
GRANT SELECT ON TABLE projects TO migration_reader;
GRANT SELECT ON TABLE project_members TO migration_reader;
GRANT SELECT ON TABLE project_tasks TO migration_reader;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_of_experience INT;

ALTER TABLE projects ADD COLUMN budget_allocation INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);

ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INT;
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by INT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);

ALTER TABLE departments ALTER COLUMN department_name SET DATA TYPE VARCHAR(500);
ALTER TABLE employees ALTER COLUMN job_title SET DATA TYPE VARCHAR(200);
ALTER TABLE projects ALTER COLUMN status SET DATA TYPE VARCHAR(100);
ALTER TABLE project_members ALTER COLUMN role SET DATA TYPE VARCHAR(200);
ALTER TABLE project_tasks ALTER COLUMN priority_level SET DATA TYPE VARCHAR(50);

ALTER TABLE departments RENAME COLUMN internal_code TO department_code;
ALTER TABLE employees RENAME COLUMN emergency_contact TO emergency_name;
ALTER TABLE projects RENAME COLUMN documentation_url TO repo_link;
ALTER TABLE project_tasks RENAME COLUMN category TO task_category;
ALTER TABLE project_members RENAME COLUMN joined_date TO assignment_date;

ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);

ALTER TABLE projects ADD COLUMN cost_center_id INT;
ALTER TABLE projects ADD COLUMN regulatory_compliance VARCHAR(200);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE projects ADD COLUMN external_vendor VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_score INT;
ALTER TABLE project_tasks ADD COLUMN impact_factor INT;
ALTER TABLE project_tasks ADD COLUMN tool_used VARCHAR(100);

ALTER TABLE departments ADD COLUMN head_of_department_id INT;
ALTER TABLE departments ADD COLUMN active_projects_count INT;
ALTER TABLE departments ADD COLUMN historical_data_archive BOOLEAN;
ALTER TABLE departments ADD COLUMN security_level_required INT;
ALTER TABLE departments ADD COLUMN support_ticket_id INT;

ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN cert_level INT;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating INT;

ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN;
ALTER TABLE project_members ADD COLUMN reporting_line_manager_id INT;
ALTER TABLE project_members ADD COLUMN skill_tags TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);

ALTER TABLE projects ADD COLUMN sprint_length_days INT;
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack_primary VARCHAR(100);
ALTER TABLE projects ADD COLUMN tech_stack_secondary VARCHAR(100);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN error_log_ref VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN testing_cycle_id INT;