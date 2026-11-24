DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(10)
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INT REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    is_full_time BOOLEAN,
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(100),
    address TEXT,
    date_of_birth DATE,
    ssn_hash TEXT,
    contract_type VARCHAR(50)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    budget_allocated NUMERIC(15, 2),
    client_name VARCHAR(255),
    department_id INT REFERENCES departments(dept_id),
    lead_emp_id INT REFERENCES employees(emp_id),
    tech_stack TEXT[],
    repo_url TEXT,
    documentation_link TEXT,
    is_confidential BOOLEAN DEFAULT FALSE,
    milestones_count INT
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_in_project VARCHAR(100),
    joined_date DATE,
    allocation_percentage INT,
    is_lead BOOLEAN,
    access_level VARCHAR(20),
    notes TEXT,
    performance_rating INT,
    last_reviewed DATE,
    reviewer_emp_id INT,
    team_name VARCHAR(100),
    capacity_hours INT,
    is_active BOOLEAN
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to_emp_id INT REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    priority VARCHAR(20),
    estimated_hours INT,
    actual_hours INT,
    tags TEXT[],
    is_blocked BOOLEAN,
    dependency_task_id INT,
    created_by_emp_id INT,
    completed_at TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    emp_id INT REFERENCES employees(emp_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN,
    reaction_emoji VARCHAR(10),
    visibility VARCHAR(20),
    parent_comment_id INT,
    attachment_ref TEXT
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    assignment_type VARCHAR(50),
    start_date TIMESTAMP,
    end_date TIMESTAMP,
    total_cost NUMERIC(15, 2),
    billable_hours INT,
    invoice_ref VARCHAR(100),
    internal_notes TEXT,
    audit_log_id INT,
    approved_by INT,
    is_remote BOOLEAN,
    region VARCHAR(50),
    currency_code VARCHAR(3)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO junior_developer;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, task_comments TO project_manager;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_level INT;
ALTER TABLE employees ADD COLUMN certifications TEXT[];
ALTER TABLE employees ADD COLUMN office_floor INT;
ALTER TABLE employees ADD COLUMN desk_number INT;
ALTER TABLE employees ADD COLUMN is_remote_worker BOOLEAN;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN secondary_lead_emp_id INT;
ALTER TABLE projects ADD COLUMN internal_code_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN sprint_length_days INT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE projects ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE departments ADD COLUMN regional_director_id INT;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE departments ADD COLUMN floor_level INT;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_service_desk BOOLEAN;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(50)