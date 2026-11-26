DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    job_title VARCHAR(100),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    joined_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    project_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    start_date DATE,
    end_date DATE,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    status VARCHAR(50),
    complexity_level INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, job_title, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 'Senior Developer', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, job_title, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 'DevOps Engineer', 105000);
INSERT INTO projects (department_id, project_name, status, priority) VALUES (1, 'Cloud Migration', 'In Progress', 1);
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 1, 'Refactor Database Schema', 'Pending');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Initial review of the schema');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');

INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO employees (department_id, first_name, last_name, email, job_title, salary) VALUES (3, 'Alice', 'Wonder', 'alice.w@corp.com', 'HR Manager', 85000);
INSERT INTO projects (department_id, project_name, status, priority) VALUES (3, 'Employee Wellness', 'Planned', 3);
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (2, 3, 'Draft wellness policy', 'Planned');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 3, 'Need to gather employee feedback first');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Project Coordinator');

INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building A', 300000.00);
INSERT INTO employees (department_id, first_name, last_name, email, job_title, salary) VALUES (4, 'Bob', 'Builder', 'bob.b@corp.com', 'Sales Rep', 70000);
INSERT INTO projects (department_id, project_name, status, priority) VALUES (4, 'Q4 Expansion', 'Active', 2);
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (3, 4, 'Generate lead report', 'Pending');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 4, 'Focusing on high priority accounts');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 4, 'Analyst');

ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Open';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN hire_date DATE;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN labels TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3,2);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5,2);
ALTER TABLE tasks ADD COLUMN risk_score INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_last4 VARCHAR(4);
ALTER TABLE tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN custom_tags TEXT;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN q_target VARCHAR(10);
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE projects ADD COLUMN privacy_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN effort_units VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE tasks ADD COLUMN original_estimate INTEGER;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE tasks ADD COLUMN internal_ref_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN workflow_id INTEGER;
ALTER TABLE tasks ADD COLUMN template_id INTEGER;
ALTER TABLE projects ADD COLUMN objective_key VARCHAR(50);
ALTER TABLE tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE projects ADD COLUMN feedback_summary TEXT;
ALTER TABLE tasks ADD COLUMN escalation_level INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE tasks ADD COLUMN effort_override NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE tasks ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN reporting_period VARCHAR(20);
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN priority_override INTEGER;
ALTER TABLE projects ADD COLUMN financial_category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN display_color VARCHAR(10);
ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE tasks ADD COLUMN flag_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN goal_definition TEXT;
ALTER TABLE tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE projects ADD COLUMN access_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN external_link TEXT;
ALTER TABLE projects ADD COLUMN security_label VARCHAR(50);
ALTER TABLE tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE projects ADD COLUMN review_interval_days INTEGER;
ALTER TABLE tasks ADD COLUMN auto_close_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN reference_url TEXT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sorting_index INTEGER;
ALTER TABLE projects ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN status_history TEXT;
ALTER TABLE tasks ADD COLUMN history_log TEXT;
ALTER TABLE projects ADD COLUMN migration_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN log_id INTEGER;
ALTER TABLE projects ADD COLUMN cleanup_date DATE;
ALTER TABLE tasks ADD COLUMN finalized_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sync_token VARCHAR(255);
ALTER TABLE tasks ADD COLUMN sync_id VARCHAR(255)