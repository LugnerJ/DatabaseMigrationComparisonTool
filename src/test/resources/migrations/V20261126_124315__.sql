DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary_grade SMALLINT,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    department_id INTEGER REFERENCES departments(department_id),
    budget_allocated NUMERIC(15, 2),
    priority_level SMALLINT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_by VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commented_by VARCHAR(50),
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_name VARCHAR(255),
    file_size_bytes BIGINT,
    upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_history (
    history_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    changed_field VARCHAR(50),
    old_value VARCHAR(255),
    new_value VARCHAR(255),
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assignment_start_date DATE,
    assignment_end_date DATE,
    is_primary_lead BOOLEAN
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (1, 'Engineering', 500000.00, 'US-NY');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (2, 'Sales', 250000.00, 'US-CA');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (3, 'HR', 100000.00, 'US-TX');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (4, 'Marketing', 300000.00, 'US-FL');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (5, 'Support', 150000.00, 'US-WA');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email) VALUES (1, 1, 'John', 'Doe', 'john.doe@corp.com');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email) VALUES (2, 1, 'Jane', 'Smith', 'jane.smith@corp.com');
INSERT INTO projects (project_id, project_name, department_id, status) VALUES (1, 'Cloud Migration', 1, 'Active');
INSERT INTO projects (project_id, project_name, department_id, status) VALUES (2, 'Q4 Sales Drive', 2, 'Planning');
INSERT INTO tasks (task_id, project_id, assigned_to, task_name) VALUES (1, 1, 1, 'Setup VPC');
INSERT INTO tasks (task_id, project_id, assigned_to, task_name) VALUES (2, 1, 2, 'Configure Load Balancers');
INSERT INTO tasks (task_id, project_id, assigned_to, task_name) VALUES (3, 2, NULL, 'Prepare slides');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (1, 1, 'VPC configuration completed.');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (2, 1, 'Added subnets.');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (3, 2, 'Pending review.');
INSERT INTO task_attachments (attachment_id, task_id, file_name) VALUES (1, 1, 'network_diagram.pdf');
INSERT INTO task_attachments (attachment_id, task_id, file_name) VALUES (2, 2, 'lb_specs.docx');
INSERT INTO task_history (history_id, task_id, changed_field, new_value) VALUES (1, 1, 'is_completed', 'true');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (1, 1, 1, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (2, 1, 2, 'DevOps Engineer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN file_path TEXT;
ALTER TABLE task_history ADD COLUMN user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percent INTEGER DEFAULT 100;

ALTER TABLE departments RENAME COLUMN department_name TO name;
ALTER TABLE employees RENAME COLUMN first_name TO given_name;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE tasks RENAME COLUMN task_name TO summary;

ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN active_status SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN progress_percentage SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN team_size INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_attachments ADD COLUMN uploaded_by INTEGER;
ALTER TABLE task_attachments ADD COLUMN file_type VARCHAR(20);
ALTER TABLE task_history ADD COLUMN summary_note TEXT;
ALTER TABLE task_history ADD COLUMN session_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billable BOOLEAN DEFAULT TRUE;

ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_ref INTEGER;
ALTER TABLE task_comments ADD COLUMN hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE task_attachments ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_history ADD COLUMN client_ip VARCHAR(45);
ALTER TABLE task_history ADD COLUMN request_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100)