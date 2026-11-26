DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_limit DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(200),
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_row_id INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_title VARCHAR(50),
    assignment_date DATE DEFAULT CURRENT_DATE
);

INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (2, 'Marketing', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary) VALUES (101, 'John', 'Doe', 'j.doe@company.com', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, salary) VALUES (102, 'Jane', 'Smith', 'jane.s@company.com', 92000);
INSERT INTO projects (project_name, start_date, dept_id) VALUES ('Cloud Migration', '2023-01-01', 1);
INSERT INTO tasks (proj_id, assigned_to, title, priority) VALUES (1, 101, 'Setup VPC', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial phase started', 101);
INSERT INTO project_assignments (proj_id, emp_id, role_title) VALUES (1, 101, 'Lead Engineer');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects, tasks, task_comments TO project_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_comments ADD COLUMN read_receipt BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE employee_profiles ADD COLUMN internal_rank VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN cost_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_responsible VARCHAR(50);
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE employee_profiles ADD COLUMN certification_level VARCHAR(30);
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate DECIMAL(10, 2);
ALTER TABLE task_comments ADD COLUMN sentiment_score DECIMAL(3, 2);
ALTER TABLE audit_logs ADD COLUMN change_summary TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE audit_logs ADD COLUMN request_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employee_profiles ADD COLUMN language_skills TEXT[];
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN owner_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER REFERENCES task_comments(comment_id);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(30);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employee_profiles ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN affected_table_schema VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN linked_in_url TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN is_error BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_methodology VARCHAR(30);
ALTER TABLE tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN application_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE employee_profiles ADD COLUMN portfolio_url TEXT;
ALTER TABLE audit_logs ADD COLUMN query_fragment TEXT;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN archieved_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN start_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN environment VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN;
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE tasks ADD COLUMN color_hex VARCHAR(7);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE audit_logs ADD COLUMN database_node VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(30);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;