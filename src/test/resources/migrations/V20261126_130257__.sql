DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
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
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    allocated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON audit_logs TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON employees TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@example.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@example.com', 92000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@example.com', 75000);
INSERT INTO projects (department_id, project_name, status) VALUES (1, 'Cloud Migration', 'In Progress');
INSERT INTO projects (department_id, project_name, status) VALUES (1, 'Security Audit', 'Planned');
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Infrastructure Setup', 1);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Data Migration', 2);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (2, 2, 'Initial Scanning', 3);
INSERT INTO project_assignments (project_id, employee_id, role_assigned, allocated_hours) VALUES (1, 1, 'Lead', 40);
INSERT INTO project_assignments (project_id, employee_id, role_assigned, allocated_hours) VALUES (1, 2, 'Developer', 30);
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting infra setup');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Waiting for production access');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'Scanner configured');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN office_address TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN est_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE task_comments ADD COLUMN reactions INTEGER;
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_factor NUMERIC(3,2);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN client_ip VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE departments ADD COLUMN division_code CHAR(5);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE tasks ADD COLUMN validation_required BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours TEXT;
ALTER TABLE employees ADD COLUMN social_security_num VARCHAR(15);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_role_desc TEXT;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_end DATE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN overtime_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN regulatory_compliance BOOLEAN;
ALTER TABLE tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE audit_logs ADD COLUMN duration_ms INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE departments ADD COLUMN is_public BOOLEAN;
ALTER TABLE employees ADD COLUMN linkedin_profile TEXT;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE tasks ADD COLUMN reminder_date TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN payload_hash VARCHAR(64);
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE departments ADD COLUMN headquarters_id INTEGER;
ALTER TABLE employees ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE audit_logs ADD COLUMN retry_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5,2);
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(10)