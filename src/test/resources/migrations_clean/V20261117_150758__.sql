DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    location TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title TEXT,
    phone_number TEXT,
    address TEXT,
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact_name TEXT,
    emergency_contact_phone TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    client_name TEXT,
    contract_value INTEGER,
    lead_developer_id INTEGER REFERENCES employees(id),
    created_by TEXT,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status TEXT DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    category TEXT,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocked_reason TEXT,
    complexity_score INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    is_internal_note BOOLEAN DEFAULT FALSE,
    attachment_path TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    allocation_percentage INTEGER DEFAULT 100,
    start_date DATE,
    end_date DATE,
    is_primary_assignment BOOLEAN DEFAULT TRUE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, code, location, budget, manager_name) VALUES ('Engineering', 'ENG', 'Building A', 5000000.00, 'John Smith');
INSERT INTO departments (name, code, location, budget, manager_name) VALUES ('Human Resources', 'HR', 'Building B', 1000000.00, 'Jane Doe');
INSERT INTO departments (name, code, location, budget, manager_name) VALUES ('Marketing', 'MKT', 'Building C', 2500000.00, 'Bob Wilson');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Engineer', 'alice@company.com', '2020-01-01', 95000, 'Senior Dev');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Charlie', 'Coder', 'charlie@company.com', '2021-05-15', 75000, 'Junior Dev');

INSERT INTO projects (name, description, status, priority, client_name, lead_developer_id) VALUES ('Phoenix', 'Core Migration', 'active', 2, 'BigCorp', 1);
INSERT INTO projects (name, description, status, priority, client_name, lead_developer_id) VALUES ('Horizon', 'UI Refresh', 'planned', 1, 'SmallCo', 2);

INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours) VALUES (1, 'Database Schema', 'Design tables', 1, '2024-12-01 17:00:00+00', 'in_progress', 40);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours) VALUES (1, 'Indexing', 'Optimize queries', 1, '2024-12-15 17:00:00+00', 'pending', 20);

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN preferred_name TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN version_number TEXT DEFAULT '1.0.0';
ALTER TABLE projects ADD COLUMN repo_url TEXT;
ALTER TABLE projects ADD COLUMN slack_channel TEXT;
ALTER TABLE tasks ADD COLUMN severity TEXT DEFAULT 'medium';
ALTER TABLE tasks ADD COLUMN epic_name TEXT;
ALTER TABLE tasks ADD COLUMN last_updated_by TEXT;
ALTER TABLE tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN remote_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN work_shift TEXT;
ALTER TABLE project_assignments ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE projects ADD COLUMN methodology TEXT;
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE projects ADD COLUMN cost_center TEXT;
ALTER TABLE projects ADD COLUMN business_unit TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status TEXT;
ALTER TABLE tasks ADD COLUMN test_coverage_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_env TEXT;
ALTER TABLE tasks ADD COLUMN api_endpoint TEXT;
ALTER TABLE tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE departments ADD COLUMN cost_code TEXT;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE departments ADD COLUMN tax_id TEXT;
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_allocation_code TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_logged_total INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE task_comments ADD COLUMN original_text_snapshot TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;