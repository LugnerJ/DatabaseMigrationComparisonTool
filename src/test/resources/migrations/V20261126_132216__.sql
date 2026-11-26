DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    role VARCHAR(50),
    is_full_time BOOLEAN DEFAULT TRUE,
    address TEXT,
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(255),
    blood_type VARCHAR(5),
    years_of_experience INT,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority INT,
    owner_id INT REFERENCES employees(id),
    department_id INT REFERENCES departments(id),
    project_code VARCHAR(20),
    notes TEXT,
    is_confidential BOOLEAN DEFAULT FALSE,
    milestone_count INT,
    category VARCHAR(100),
    last_reviewed_by INT REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INT REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    status VARCHAR(50),
    difficulty_level INT,
    is_blocked BOOLEAN DEFAULT FALSE,
    created_by INT REFERENCES employees(id),
    tags TEXT[],
    review_required BOOLEAN DEFAULT TRUE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    sentiment_score FLOAT,
    visibility VARCHAR(20)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_in_project VARCHAR(100),
    assigned_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    allocation_percentage INT,
    notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT developer_role TO employee_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number INT;
ALTER TABLE employees ADD COLUMN current_project_count INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN personal_bio TEXT;
ALTER TABLE employees ADD COLUMN performance_rating FLOAT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN technology_stack TEXT[];
ALTER TABLE projects ADD COLUMN repo_url TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN jira_board_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN confluence_space_key VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN kpi_goal FLOAT;
ALTER TABLE projects ADD COLUMN kpi_current FLOAT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage FLOAT;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN test_coverage_percentage FLOAT;
ALTER TABLE tasks ADD COLUMN qa_owner_id INT REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN dev_ops_pipeline_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN time_spent_on_debugging INT;
ALTER TABLE tasks ADD COLUMN dependencies_ids INT[];
ALTER TABLE tasks ADD COLUMN sprint_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN story_points INT;
ALTER TABLE tasks ADD COLUMN architecture_document_link TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INT REFERENCES departments(id);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN hq_address TEXT;
ALTER TABLE departments ADD COLUMN hr_contact_id INT REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN average_salary_bracket VARCHAR(20);
ALTER TABLE departments ADD COLUMN software_budget NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN hardware_budget NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN travel_budget NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN training_budget NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN annual_goals TEXT;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;