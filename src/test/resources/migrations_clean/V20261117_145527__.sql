DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    office_location TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    cost_center_code INTEGER
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    hire_date DATE,
    position_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    allocated_budget NUMERIC(15, 2),
    owner_id INTEGER REFERENCES employees(employee_id),
    description TEXT,
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    deadline TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER,
    task_category VARCHAR(100)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_pinned BOOLEAN DEFAULT FALSE,
    visibility_scope VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE,
    hours_per_week INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    department_override INTEGER
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
INSERT INTO departments (name, budget, manager_name) VALUES ('Engineering', 500000.00, 'Alice Smith');
INSERT INTO departments (name, budget, manager_name) VALUES ('Marketing', 250000.00, 'Bob Jones');
INSERT INTO departments (name, budget, manager_name) VALUES ('Human Resources', 100000.00, 'Charlie Day');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 85000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', 92000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Emily', 'Davis', 'edavis@corp.com', 75000.00);
INSERT INTO projects (project_name, status, priority, allocated_budget) VALUES ('Cloud Migration', 'In Progress', 1, 150000.00);
INSERT INTO projects (project_name, status, priority, allocated_budget) VALUES ('Q4 Marketing Campaign', 'Planned', 2, 80000.00);
INSERT INTO projects (project_name, status, priority, allocated_budget) VALUES ('Internal Portal Redesign', 'Completed', 3, 50000.00);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Analyze Infrastructure', 40);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 2, 'Design Architecture', 60);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 3, 'Draft Content Strategy', 20);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Initial assessment complete.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Architecture proposal ready for review.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Infrastructure Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Systems Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Marketing Coordinator');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE projects ADD COLUMN regulatory_region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(255);
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE departments ADD COLUMN operational_hours_end TIME;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_reference TEXT;
ALTER TABLE project_assignments ADD COLUMN reporting_period_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE task_comments ALTER COLUMN is_pinned SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN is_lead SET DEFAULT FALSE;
ALTER TABLE employees RENAME COLUMN first_name TO given_name;
ALTER TABLE employees RENAME COLUMN last_name TO surname;
ALTER TABLE projects RENAME COLUMN allocated_budget TO base_budget;
ALTER TABLE tasks RENAME COLUMN title TO task_label;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE task_comments RENAME COLUMN comment_body TO body_text;
ALTER TABLE project_assignments RENAME COLUMN role_description TO role_label;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN author_ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN hourly_billable_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE projects ADD COLUMN governance_board_approval BOOLEAN;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN vendor_contact_list TEXT;
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_milestone_target DATE;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN physical_access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN time_logged_on_site INTEGER;
ALTER TABLE task_comments ADD COLUMN read_by_recipient BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN approved_by_manager_id INTEGER;