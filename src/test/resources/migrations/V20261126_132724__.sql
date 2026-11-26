DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS manager_role;
DROP USER IF EXISTS dev_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    active_status BOOLEAN DEFAULT TRUE,
    address TEXT,
    emergency_contact VARCHAR(100),
    blood_type VARCHAR(5),
    degree_level VARCHAR(50),
    university_name VARCHAR(100),
    certification_count INTEGER DEFAULT 0,
    github_handle VARCHAR(100),
    slack_id VARCHAR(50),
    office_seat VARCHAR(10),
    daily_standup_time TIME,
    remote_allowed BOOLEAN DEFAULT TRUE,
    equipment_id VARCHAR(50),
    travel_eligibility BOOLEAN DEFAULT FALSE,
    preferred_language VARCHAR(50),
    bonus_tier INTEGER DEFAULT 1,
    pension_plan_id VARCHAR(20),
    is_mentor BOOLEAN DEFAULT FALSE,
    dietary_restriction VARCHAR(100),
    emergency_phone VARCHAR(20),
    last_login_ip VARCHAR(45),
    sso_enabled BOOLEAN DEFAULT TRUE,
    security_clearance_level INTEGER DEFAULT 0,
    internal_wiki_url TEXT,
    personal_web_url TEXT,
    total_vacation_days INTEGER DEFAULT 20,
    utilized_vacation_days INTEGER DEFAULT 0,
    overtime_eligible BOOLEAN DEFAULT FALSE,
    shift_pattern VARCHAR(50),
    probation_end_date DATE,
    performance_review_date DATE,
    salary_review_date DATE,
    contract_type VARCHAR(50),
    tax_id VARCHAR(50),
    bank_account_number VARCHAR(50),
    work_permits VARCHAR(200),
    direct_manager_id INTEGER,
    department_head_id INTEGER,
    team_id INTEGER,
    company_car_provided BOOLEAN DEFAULT FALSE,
    relocation_package_used BOOLEAN DEFAULT FALSE,
    stock_options_granted INTEGER DEFAULT 0,
    training_budget_used NUMERIC(10,2),
    has_security_token BOOLEAN DEFAULT TRUE,
    key_card_number VARCHAR(20),
    employee_handbook_signed BOOLEAN DEFAULT TRUE,
    nda_signed BOOLEAN DEFAULT TRUE,
    exit_interview_date DATE,
    termination_reason TEXT,
    rehire_eligible BOOLEAN DEFAULT TRUE,
    exit_survey_score INTEGER,
    alumni_status BOOLEAN DEFAULT FALSE,
    emergency_address TEXT,
    partner_name VARCHAR(100),
    children_count INTEGER DEFAULT 0,
    primary_language VARCHAR(50),
    secondary_language VARCHAR(50),
    favorite_team VARCHAR(100),
    hobby_tags TEXT,
    shoe_size INTEGER,
    shirt_size VARCHAR(5),
    has_parking_permit BOOLEAN DEFAULT FALSE,
    parking_spot_id VARCHAR(10),
    locker_id VARCHAR(10),
    access_badges_count INTEGER DEFAULT 1,
    wifi_access_enabled BOOLEAN DEFAULT TRUE,
    vpn_enabled BOOLEAN DEFAULT TRUE,
    multi_factor_auth_enabled BOOLEAN DEFAULT TRUE,
    profile_picture_url TEXT,
    personal_email VARCHAR(100),
    primary_phone_type VARCHAR(20),
    linkedin_profile_url TEXT,
    twitter_handle VARCHAR(50),
    biography TEXT,
    office_floor INTEGER,
    timezone_offset VARCHAR(10),
    work_from_home_percentage INTEGER,
    laptop_model VARCHAR(100),
    monitor_count INTEGER,
    peripheral_needs TEXT,
    office_furniture_needs TEXT,
    preferred_meeting_time TIME,
    lunch_preference VARCHAR(50),
    membership_id VARCHAR(50),
    social_security_number_masked VARCHAR(20) DEFAULT '***-**-****',
    emergency_contact_relationship VARCHAR(50),
    health_insurance_plan VARCHAR(100),
    life_insurance_beneficiary VARCHAR(100),
    dental_plan_active BOOLEAN DEFAULT TRUE,
    vision_plan_active BOOLEAN DEFAULT TRUE,
    retirement_contribution_percentage INTEGER,
    equity_vesting_schedule TEXT,
    next_salary_adjustment_date DATE,
    performance_rating_history TEXT,
    disciplinary_record_count INTEGER DEFAULT 0,
    last_training_session_date DATE,
    pending_task_count INTEGER DEFAULT 0,
    active_project_count INTEGER DEFAULT 0,
    team_lead_of_id INTEGER,
    project_lead_of_id INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(200),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    hours_estimated INTEGER,
    notes TEXT,
    severity VARCHAR(20),
    category VARCHAR(50),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE developer_role;
CREATE ROLE manager_role;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;

GRANT developer_role TO dev_user;

INSERT INTO departments (name, location, budget, manager_name) VALUES ('Engineering', 'Building A', 500000, 'Alice Smith');
INSERT INTO departments (name, location, budget, manager_name) VALUES ('Marketing', 'Building B', 200000, 'Bob Jones');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2022-01-15', 85000, 'Senior Developer');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', '2022-02-20', 90000, 'Lead Developer');
INSERT INTO projects (dept_id, title, description, status, priority) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to AWS', 'In Progress', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Setup VPC', 20, 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Configure S3 buckets', 15, 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Database migration', 40, 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'IAM user configuration', 10, 'Low');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Cleanup temporary files', 5, 'Low');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Security audit', 20, 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Document architecture', 15, 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Final testing', 30, 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Deployment', 5, 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Post-deployment monitoring', 20, 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Bug fix', 5, 'Low');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Cache optimization', 10, 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Load testing', 25, 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'CDN setup', 10, 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'SSL renewal', 2, 'Low');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Update firewall rules', 5, 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Backup verification', 8, 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Monitoring integration', 12, 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'User feedback review', 4, 'Low');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Log rotation setup', 3, 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Performance tuning', 15, 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Static asset optimization', 6, 'Low');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'API documentation', 10, 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Error reporting setup', 8, 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Database indexing', 12, 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Environment variable cleanup', 2, 'Low');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Readiness probes', 4, 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Health checks', 4, 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Session management', 10, 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Authentication provider switch', 20, 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Cookie configuration', 2, 'Low');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Headers security settings', 3, 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Refactoring legacy code', 50, 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Dependency updates', 8, 'Low');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Unit test coverage increase', 25, 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Integration tests setup', 20, 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Pipeline optimization', 15, 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Artifact management', 5, 'Low');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Release note generation', 2, 'Low');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Rollback strategy', 10, 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Deployment script audit', 5, 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Secret rotation', 4, 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Database schema cleanup', 6, 'Low');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 2, 'Data archival', 10, 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, task_name, hours_estimated, severity) VALUES (1, 1, 'Project closure report', 5, 'Low');