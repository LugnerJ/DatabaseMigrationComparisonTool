DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE alice_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE bob_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    established_date DATE,
    internal_code CHAR(5),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    performance_score INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 TEXT,
    address_line2 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code CHAR(2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(emp_id),
    title VARCHAR(200),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    risk_level VARCHAR(20),
    client_name VARCHAR(255),
    objective TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    status VARCHAR(50),
    is_blocked BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER,
    category VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    is_internal BOOLEAN DEFAULT FALSE,
    sent_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    likes_count INTEGER DEFAULT 0
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    assignment_start DATE,
    assignment_end DATE,
    allocation_percentage NUMERIC(5, 2),
    is_primary BOOLEAN DEFAULT TRUE
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN linked_in_profile TEXT;
ALTER TABLE employees ADD COLUMN github_profile TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN password_expiry_date DATE;
ALTER TABLE employees ADD COLUMN is_account_locked BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE projects ADD COLUMN jira_ticket_link TEXT;
ALTER TABLE projects ADD COLUMN confluence_page_link TEXT;
ALTER TABLE projects ADD COLUMN slack_channel_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE projects ADD COLUMN quarterly_review_month INTEGER;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_retention_policy VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_folder_path TEXT;
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN warranty_expiry_date DATE;
ALTER TABLE projects ADD COLUMN support_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN incident_response_plan TEXT;
ALTER TABLE projects ADD COLUMN contingency_fund NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN data_backup_schedule VARCHAR(100);