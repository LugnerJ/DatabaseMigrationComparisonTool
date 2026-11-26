DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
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
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commented_by INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    old_status VARCHAR(20),
    new_status VARCHAR(20),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'London', 2000000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, 85000);
INSERT INTO projects (project_name, start_date, status) VALUES ('Cloud Migration', '2024-01-01', 'active');
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Configure AWS', 5);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE task_history ADD COLUMN author_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE tasks ADD COLUMN labels TEXT;
ALTER TABLE task_history ADD COLUMN reason_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_history ADD COLUMN delta_payload TEXT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN skype_handle VARCHAR(50);
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_history ADD COLUMN verification_hash VARCHAR(64);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE task_history ADD COLUMN session_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN device_type VARCHAR(30);
ALTER TABLE project_assignments ADD COLUMN vacation_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sub_project_id INTEGER;
ALTER TABLE task_history ADD COLUMN application_version VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE employees ADD COLUMN work_anniversary DATE;
ALTER TABLE departments ADD COLUMN fiscal_year_start VARCHAR(10);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE tasks ADD COLUMN target_group VARCHAR(50);
ALTER TABLE task_history ADD COLUMN is_manual BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN edited_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN secretary_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE task_history ADD COLUMN processor_node_id VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN entry_exit_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_donor BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN objective_key VARCHAR(50);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE task_history ADD COLUMN log_level VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_spam BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_external BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN retirement_age INTEGER DEFAULT 65;
ALTER TABLE departments ADD COLUMN corporate_group VARCHAR(50);
ALTER TABLE projects ADD COLUMN color_code VARCHAR(7);
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE task_history ADD COLUMN event_type VARCHAR(30);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN is_on_probation BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN reminder_at TIMESTAMP;
ALTER TABLE task_history ADD COLUMN original_value TEXT;
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE employees ADD COLUMN social_security_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN board_member_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE task_history ADD COLUMN client_ip VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN personal_web_site TEXT;
ALTER TABLE departments ADD COLUMN profit_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE task_history ADD COLUMN error_code INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(20);