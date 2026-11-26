DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    status VARCHAR(50),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT, INSERT ON audit_logs TO analyst_user;
GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE tasks TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 300000.00);
INSERT INTO employees (first_name, last_name, department_id, email, hire_date, salary) VALUES ('John', 'Doe', 1, 'john.doe@corp.com', '2020-01-15', 85000.00);
INSERT INTO employees (first_name, last_name, department_id, email, hire_date, salary) VALUES ('Jane', 'Smith', 1, 'jane.smith@corp.com', '2019-05-20', 92000.00);
INSERT INTO projects (title, status, start_date, manager_id) VALUES ('Migration to Cloud', 'Active', '2023-01-01', 1);
INSERT INTO projects (title, status, start_date, manager_id) VALUES ('Mobile App Redesign', 'Planning', '2023-06-01', 2);
INSERT INTO tasks (project_id, assigned_to, task_name, priority, due_date) VALUES (1, 1, 'Database Refactor', 1, '2023-12-31');
INSERT INTO tasks (project_id, assigned_to, task_name, priority, due_date) VALUES (1, 2, 'API Security Review', 2, '2023-11-15');
INSERT INTO tasks (project_id, assigned_to, task_name, priority, due_date) VALUES (2, 2, 'UX Prototypes', 3, '2024-02-01');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial analysis completed.', 1);
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('tasks', 'INSERT', 'admin');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN server_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN deadline_extension_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN labels TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN error_code INTEGER;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN profit_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE audit_logs ADD COLUMN duration_ms INTEGER;
ALTER TABLE tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE audit_logs ADD COLUMN client_version VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE audit_logs ADD COLUMN application_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE projects ADD COLUMN legal_clearance_status BOOLEAN;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN access_key VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN environment_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN qa_passed BOOLEAN;
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN inventory_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN external_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_hash VARCHAR(64);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE departments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE employees ADD COLUMN home_country VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN log_priority INTEGER;
ALTER TABLE tasks ADD COLUMN recurring_task_id INTEGER;
ALTER TABLE projects ADD COLUMN security_scan_result BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE departments ADD COLUMN cluster_id INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN metadata_info TEXT;
ALTER TABLE tasks ADD COLUMN workflow_state VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN training_completed BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN service_node_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_needed BOOLEAN;
ALTER TABLE projects ADD COLUMN closure_date DATE;
ALTER TABLE departments ADD COLUMN waste_management_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN retirement_date DATE;
ALTER TABLE audit_logs ADD COLUMN database_name VARCHAR(100)