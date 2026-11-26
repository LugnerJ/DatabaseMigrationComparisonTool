DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE,
    rank_level INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocation INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER,
    estimated_hours INTEGER,
    due_date DATE
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    join_date DATE
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    table_name VARCHAR(100),
    user_name VARCHAR(100),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON audit_logs TO project_manager;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_tasks TO developer_role;
GRANT SELECT ON project_members TO developer_role;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, rank_level) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', 1, 95000, '2020-01-15', 5);
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, rank_level) VALUES ('Bob', 'Jones', 'bob.jones@corp.com', 1, 85000, '2021-03-22', 4);
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, rank_level) VALUES ('Charlie', 'Brown', 'charlie.brown@corp.com', 2, 75000, '2022-06-01', 3);
INSERT INTO projects (title, description, start_date, end_date, budget_allocation, status) VALUES ('Cloud Migration', 'Moving internal servers to AWS', '2023-01-01', '2023-12-31', 100000, 'In Progress');
INSERT INTO projects (title, description, start_date, end_date, budget_allocation, status) VALUES ('Internal Audit', 'Reviewing financial processes', '2023-05-01', '2023-08-01', 50000, 'Planning');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, estimated_hours, due_date) VALUES (1, 'Architectural Review', 1, 1, 40, '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, estimated_hours, due_date) VALUES (1, 'Database Migration', 2, 2, 80, '2023-03-01');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, estimated_hours, due_date) VALUES (2, 'Document Retrieval', 3, 3, 20, '2023-06-01');
INSERT INTO project_members (project_id, employee_id, role_description, join_date) VALUES (1, 1, 'Lead Architect', '2023-01-01');
INSERT INTO project_members (project_id, employee_id, role_description, join_date) VALUES (1, 2, 'Developer', '2023-01-05');
INSERT INTO project_members (project_id, employee_id, role_description, join_date) VALUES (2, 3, 'Auditor', '2023-05-01');
INSERT INTO audit_logs (event_type, table_name, user_name, details) VALUES ('INSERT', 'employees', 'admin', 'Created initial records');
INSERT INTO audit_logs (event_type, table_name, user_name, details) VALUES ('INSERT', 'projects', 'admin', 'Created project phase 1');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ALTER COLUMN budget_allocation TYPE NUMERIC(18, 2);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12, 2);
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_members ADD COLUMN availability_percentage INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN internal_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id TEXT;
ALTER TABLE departments ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN department_assignment_date DATE;
ALTER TABLE projects ADD COLUMN archieved BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certification_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE project_members ADD COLUMN seniority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN server_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN currency VARCHAR(5);
ALTER TABLE audit_logs ADD COLUMN session_id TEXT;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_key TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN revenue_center_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE projects ADD COLUMN website_url TEXT;
ALTER TABLE audit_logs ADD COLUMN error_code INTEGER;
ALTER TABLE employees ADD COLUMN subscription_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN template_id INTEGER;
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE project_members ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN estimated_roi NUMERIC(10, 2);
ALTER TABLE audit_logs ADD COLUMN request_path TEXT;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE project_tasks ADD COLUMN automated BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN facilities_id INTEGER;
ALTER TABLE project_members ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN sustainability_impact INTEGER;
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN platform VARCHAR(50);
ALTER TABLE employees ADD COLUMN team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN ticket_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_members ADD COLUMN team_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE employees ADD COLUMN home_office_address TEXT;
ALTER TABLE project_tasks ADD COLUMN technical_debt_index INTEGER;
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN assignment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE employees ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE project_members ADD COLUMN contract_expiry_date DATE;
ALTER TABLE projects ADD COLUMN governance_model VARCHAR(100)