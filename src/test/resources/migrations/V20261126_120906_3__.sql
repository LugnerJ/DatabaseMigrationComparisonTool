DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS junior_analyst_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(20) UNIQUE
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    rank_level INTEGER,
    status_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200),
    deadline TIMESTAMP,
    priority_score INTEGER,
    assigned_lead INTEGER REFERENCES employees(emp_id),
    budget_allocated INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    difficulty_rating INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    affected_table VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT ON departments TO junior_analyst_user;
GRANT SELECT ON employees TO junior_analyst_user;
GRANT SELECT ON projects TO junior_analyst_user;
GRANT SELECT ON tasks TO junior_analyst_user;
GRANT SELECT ON task_comments TO junior_analyst_user;
INSERT INTO departments (name, budget, location, established_date, internal_code) VALUES ('Engineering', 500000, 'Building A', '2020-01-01', 'ENG01');
INSERT INTO departments (name, budget, location, established_date, internal_code) VALUES ('Human Resources', 100000, 'Building B', '2020-02-01', 'HR01');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, rank_level) VALUES ('John', 'Doe', 'john.doe@company.com', '2021-05-15', 85000, 1, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, rank_level) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2022-06-20', 95000, 1, 4);
INSERT INTO projects (title, deadline, priority_score, assigned_lead, budget_allocated) VALUES ('Migration Project', '2025-12-31 23:59:59', 10, 1, 50000);
INSERT INTO tasks (project_id, task_name, description, difficulty_rating, due_date) VALUES (1, 'Schema Design', 'Define tables and relationships', 5, '2024-12-01 17:00:00');
INSERT INTO tasks (project_id, task_name, description, difficulty_rating, due_date) VALUES (1, 'User Auth', 'Implement auth middleware', 7, '2024-12-15 17:00:00');
INSERT INTO task_comments (task_id, author_id, content, created_at) VALUES (1, 1, 'Initial schema looks good.', '2024-11-20 10:00:00');
INSERT INTO task_comments (task_id, author_id, content, created_at) VALUES (1, 2, 'Agreed, proceed with implementation.', '2024-11-20 11:00:00');
INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (1, 2, 'Senior Developer', 120);
INSERT INTO audit_logs (action_type, affected_table, actor_id) VALUES ('INSERT', 'departments', 1);
INSERT INTO audit_logs (action_type, affected_table, actor_id) VALUES ('INSERT', 'employees', 1);
INSERT INTO audit_logs (action_type, affected_table, actor_id) VALUES ('INSERT', 'projects', 1);
INSERT INTO audit_logs (action_type, affected_table, actor_id) VALUES ('INSERT', 'tasks', 1);
INSERT INTO audit_logs (action_type, affected_table, actor_id) VALUES ('INSERT', 'task_comments', 1);
INSERT INTO audit_logs (action_type, affected_table, actor_id) VALUES ('INSERT', 'project_assignments', 1);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE departments ADD COLUMN web_site VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE tasks ADD COLUMN automated_test_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN environment VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN version VARCHAR(10);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN weekly_hours INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE tasks ADD COLUMN estimation_hours INTEGER;
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocking_status BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN server_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN internal_rate INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN deployment_date DATE;
ALTER TABLE tasks ADD COLUMN resolution_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN application_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN desk_count INTEGER;
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN epic_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(5);
ALTER TABLE audit_logs ADD COLUMN error_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN license_plate VARCHAR(20);
ALTER TABLE projects ADD COLUMN portfolio_id INTEGER;
ALTER TABLE tasks ADD COLUMN ticket_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_person_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN workflow_state VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachments_included BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN launch_quarter VARCHAR(10);
ALTER TABLE tasks ADD COLUMN blockers_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN has_security_card_access BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN skill_tags VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_charter_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN custom_json_data VARCHAR(1000);
ALTER TABLE task_comments ADD COLUMN flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN source_module VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50)