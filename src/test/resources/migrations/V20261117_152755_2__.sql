DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    head_of_department TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_code INTEGER,
    regional_hq TEXT,
    cost_center_id INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title TEXT,
    phone_number TEXT,
    contract_type TEXT,
    emergency_contact TEXT,
    is_manager BOOLEAN DEFAULT FALSE,
    security_clearance_level INTEGER,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status TEXT,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(id),
    client_name TEXT,
    project_code TEXT UNIQUE,
    notes TEXT,
    milestone_count INTEGER,
    internal_ref_number TEXT
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    category TEXT,
    dependency_task_id INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    verification_status TEXT
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE,
    sentiment_score NUMERIC(3, 2),
    flagged_for_review BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_primary_assignment BOOLEAN
);
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
INSERT INTO departments (name, budget, location, head_of_department) VALUES ('Engineering', 500000.00, 'New York', 'Alice Smith');
INSERT INTO departments (name, budget, location, head_of_department) VALUES ('Human Resources', 150000.00, 'San Francisco', 'Bob Jones');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'jdoe@example.com', 1, '2023-01-15', 85000, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jsmith@example.com', 2, '2022-11-20', 70000, 'HR Manager');
INSERT INTO projects (project_name, start_date, end_date, budget_allocated, status, project_code) VALUES ('Migration Alpha', '2024-01-01', '2024-12-31', 200000, 'In Progress', 'PROJ-001');
INSERT INTO projects (project_name, start_date, end_date, budget_allocated, status, project_code) VALUES ('Cloud Shift', '2024-02-01', '2024-06-01', 50000, 'Planning', 'PROJ-002');
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, complexity_score, category) VALUES (1, 'Schema Design', 1, '2024-03-01', 8, 'Backend');
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, complexity_score, category) VALUES (1, 'Data Migration', 1, '2024-04-01', 7, 'Database');
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage, start_date) VALUES (1, 1, 'Lead Architect', 100, '2024-01-01');
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN priority_label TEXT DEFAULT 'Medium';
ALTER TABLE departments ADD COLUMN tax_id TEXT;
ALTER TABLE projects ADD COLUMN business_unit TEXT;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN access_key_id TEXT;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN last_edited TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN github_username TEXT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN regional_code TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN clearance_date DATE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_type TEXT;
ALTER TABLE departments ADD COLUMN audit_trail_id TEXT;
ALTER TABLE projects ADD COLUMN legacy_system_id TEXT;
ALTER TABLE employees ADD COLUMN shift_pattern TEXT;
ALTER TABLE tasks ADD COLUMN risk_factor INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE tasks ADD COLUMN review_comments TEXT;
ALTER TABLE task_comments ADD COLUMN resolution_status TEXT;