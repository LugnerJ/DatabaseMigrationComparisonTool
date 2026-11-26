DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10),
    description TEXT,
    manager_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    emergency_contact VARCHAR(255),
    is_full_time BOOLEAN
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    assigned_to INT REFERENCES employees(id),
    title VARCHAR(255),
    status VARCHAR(50),
    priority INT,
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    description TEXT,
    tags TEXT,
    project_code VARCHAR(50),
    is_completed BOOLEAN DEFAULT FALSE,
    milestone_id INT,
    created_by VARCHAR(100),
    updated_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    task_id INT REFERENCES tasks(id),
    role_description TEXT,
    hours_allocated INT,
    start_date DATE,
    end_date DATE,
    is_billable BOOLEAN,
    rate_multiplier FLOAT,
    comments TEXT,
    approval_status VARCHAR(50),
    revision_number INT DEFAULT 1,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO departments (name, budget, location, region_code, description) VALUES ('Engineering', 5000000.00, 'New York', 'US-NY', 'Main software development team');
INSERT INTO departments (name, budget, location, region_code, description) VALUES ('Human Resources', 1000000.00, 'London', 'UK-LON', 'Employee relations and management');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, is_full_time) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2023-01-15', 85000.00, 'Senior Developer', TRUE);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, is_full_time) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', '2023-02-20', 92000.00, 'Lead Architect', TRUE);

INSERT INTO tasks (assigned_to, title, status, priority, estimated_hours, description, project_code) VALUES (1, 'Implement Auth Module', 'IN_PROGRESS', 1, 40, 'Integrate OAuth2 authentication', 'PROJ-001');
INSERT INTO tasks (assigned_to, title, status, priority, estimated_hours, description, project_code) VALUES (2, 'Design Database Schema', 'COMPLETED', 2, 20, 'Define relational models', 'PROJ-001');

INSERT INTO project_assignments (employee_id, task_id, role_description, hours_allocated, is_billable, rate_multiplier) VALUES (1, 1, 'Frontend Integration', 40, TRUE, 1.2);
INSERT INTO project_assignments (employee_id, task_id, role_description, hours_allocated, is_billable, rate_multiplier) VALUES (2, 2, 'System Architecture', 20, TRUE, 1.5);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN laptop_serial VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;

ALTER TABLE tasks ADD COLUMN bug_severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE tasks ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN branch_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN deployment_target VARCHAR(100);
ALTER TABLE tasks ADD COLUMN code_review_score INT;
ALTER TABLE tasks ADD COLUMN test_coverage_pct FLOAT;
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN qa_owner VARCHAR(100);
ALTER TABLE tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_high_priority BOOLEAN;
ALTER TABLE tasks ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE tasks ADD COLUMN story_points INT;
ALTER TABLE tasks ADD COLUMN effort_category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN release_version VARCHAR(50);
ALTER TABLE tasks ADD COLUMN build_number VARCHAR(50);
ALTER TABLE tasks ADD COLUMN peer_reviewer VARCHAR(100);
ALTER TABLE tasks ADD COLUMN architectural_impact TEXT;