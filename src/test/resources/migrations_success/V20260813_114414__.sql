DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    code TEXT NOT NULL UNIQUE,
    location TEXT DEFAULT 'Headquarters',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    deadline DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    client_name TEXT,
    notes TEXT
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    log_entry TEXT,
    entry_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_by TEXT
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_logs TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT, INSERT, UPDATE ON tasks TO junior_dev;
GRANT SELECT, INSERT ON task_logs TO junior_dev;
INSERT INTO departments (name, code, budget_limit) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget_limit) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 60000, 'Junior Dev');
INSERT INTO projects (project_name, client_name, priority) VALUES ('Cloud Migration', 'Client A', 1);
INSERT INTO projects (project_name, client_name, priority) VALUES ('Mobile App', 'Client B', 2);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Refactor DB', 1, 40);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Write Tests', 2, 20);
INSERT INTO task_logs (task_id, log_entry, modified_by) VALUES (1, 'Started working', 'Alice');
INSERT INTO task_logs (task_id, log_entry, modified_by) VALUES (1, 'Completed phase 1', 'Alice');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Contributor');
ALTER TABLE employees ADD COLUMN performance_rating INTEGER DEFAULT 3;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE task_logs ADD COLUMN hours_spent INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_value NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN severity TEXT DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN head_of_dept TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE tasks ADD COLUMN phase TEXT DEFAULT 'development';
ALTER TABLE projects ADD COLUMN region TEXT DEFAULT 'North America';
ALTER TABLE task_logs ADD COLUMN verification_status TEXT DEFAULT 'pending';
ALTER TABLE departments ADD COLUMN region_code TEXT;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 5;
ALTER TABLE task_logs ADD COLUMN attachment_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER DEFAULT 2024;
ALTER TABLE employees ADD COLUMN office_building TEXT;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE projects ADD COLUMN contract_type TEXT;
ALTER TABLE task_logs ADD COLUMN comment_thread_id INTEGER;
ALTER TABLE departments ADD COLUMN division TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE tasks ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_level TEXT DEFAULT 'low';
ALTER TABLE task_logs ADD COLUMN remote_access BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN deadline_extension INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE task_logs ADD COLUMN sync_status TEXT DEFAULT 'synced';
ALTER TABLE departments ADD COLUMN operational_cost NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE employees ADD COLUMN internal_id TEXT;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE projects ADD COLUMN sustainability_impact TEXT;
ALTER TABLE task_logs ADD COLUMN ip_address TEXT;
ALTER TABLE departments ADD COLUMN compliance_level TEXT;
ALTER TABLE employees ADD COLUMN secondary_email TEXT;
ALTER TABLE tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE projects ADD COLUMN budget_currency TEXT DEFAULT 'USD';
ALTER TABLE task_logs ADD COLUMN duration_seconds INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN previous_dept_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_code TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_logs ADD COLUMN signature_hash TEXT;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE employees ADD COLUMN work_from_home BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER DEFAULT 0;
ALTER TABLE task_logs ADD COLUMN hardware_id TEXT;
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE employees ADD COLUMN training_hours INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE task_logs ADD COLUMN security_clearance TEXT;
ALTER TABLE departments ADD COLUMN sector TEXT;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE tasks ADD COLUMN validation_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN market_segment TEXT;
ALTER TABLE task_logs ADD COLUMN session_id TEXT;
ALTER TABLE departments ADD COLUMN tax_id TEXT;
ALTER TABLE employees ADD COLUMN language_spoken TEXT;
ALTER TABLE tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE task_logs ADD COLUMN device_type TEXT;