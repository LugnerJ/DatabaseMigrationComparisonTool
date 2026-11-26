DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget_code INT,
    head_count INT,
    office_location VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT,
    status_code VARCHAR(10),
    is_manager BOOLEAN DEFAULT FALSE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INT,
    budget_total INT,
    manager_id INT REFERENCES employees(emp_id),
    status VARCHAR(50),
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    title VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_history (
    history_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    change_type VARCHAR(50),
    changed_by INT REFERENCES employees(emp_id),
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(emp_id),
    content TEXT,
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_hidden BOOLEAN DEFAULT FALSE,
    edit_count INT DEFAULT 0
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    hours_allocated INT,
    start_date DATE,
    end_date DATE,
    is_primary_lead BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN version_number FLOAT;
ALTER TABLE projects ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN confidentiality_level INT;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN server_cluster_id INT;
ALTER TABLE projects ADD COLUMN storage_limit_gb INT;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN;
ALTER TABLE projects ADD COLUMN billable_rate_multiplier FLOAT;
ALTER TABLE projects ADD COLUMN tax_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN is_blocker BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN environment_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_number INT;
ALTER TABLE project_tasks ADD COLUMN github_issue_url TEXT;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INT;
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE task_comments ADD COLUMN edit_log TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN reference_link TEXT;
ALTER TABLE task_comments ADD COLUMN sender_ip_address VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN browser_agent TEXT;
ALTER TABLE task_comments ADD COLUMN response_time_ms INT;
ALTER TABLE task_comments ADD COLUMN sentiment_score FLOAT;
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN skill_level INT;
ALTER TABLE project_assignments ADD COLUMN daily_capacity_percentage INT;
ALTER TABLE project_assignments ADD COLUMN override_rate_daily FLOAT;
ALTER TABLE project_assignments ADD COLUMN equipment_issued_id INT;
ALTER TABLE project_assignments ADD COLUMN office_desk_number INT;
ALTER TABLE project_assignments ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN has_remote_access BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN vpn_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hardware_requested BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN;
ALTER TABLE departments ADD COLUMN building_id INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN division_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_id INT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN language_primary VARCHAR(20);
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN vat_registration_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN legal_entity_name VARCHAR(255);