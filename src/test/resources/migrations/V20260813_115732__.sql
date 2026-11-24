DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_manager;
DROP USER IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER migration_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;

ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000.00, 'Building A', 'ENG-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 250000.00, 'Building B', 'MKT-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 300000.00, 'Building C', 'SLS-01');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2023-01-15', 85000, 'Software Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2022-11-20', 95000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Bob', 'Johnson', 'bob.j@corp.com', '2023-03-10', 70000, 'Marketing Specialist');

INSERT INTO projects (title, description, start_date, end_date, priority, status) VALUES ('Database Migration', 'Migrate legacy data', '2024-01-01', '2024-12-31', 1, 'active');
INSERT INTO projects (title, description, start_date, end_date, priority, status) VALUES ('Q1 Campaign', 'Marketing launch', '2024-02-01', '2024-04-01', 2, 'active');

INSERT INTO tasks (project_id, title, description, due_date, assigned_to, difficulty_level) VALUES (1, 'Schema Design', 'Create initial tables', '2024-01-15', 1, 5);
INSERT INTO tasks (project_id, title, description, due_date, assigned_to, difficulty_level) VALUES (1, 'Data Import', 'Load sample data', '2024-01-20', 2, 3);
INSERT INTO tasks (project_id, title, description, due_date, assigned_to, difficulty_level) VALUES (2, 'Asset Creation', 'Design graphics', '2024-02-15', 3, 2);

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Lead');

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Design is ready for review', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Started migration process', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Waiting for marketing brief', 3);

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE departments ADD COLUMN sector TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN workload_percent INTEGER;

UPDATE projects SET target_market = 'Global' WHERE id = 1;
UPDATE projects SET target_market = 'North America' WHERE id = 2;
UPDATE departments SET sector = 'Technology' WHERE name = 'Engineering';
UPDATE departments SET sector = 'Services' WHERE name = 'Marketing';
UPDATE departments SET sector = 'Retail' WHERE name = 'Sales';

ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE departments ADD COLUMN region_code TEXT;
ALTER TABLE employees ADD COLUMN office_room_number TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN external_id UUID;
ALTER TABLE employees ADD COLUMN social_security_number TEXT;
ALTER TABLE departments ADD COLUMN tax_id_number TEXT;
ALTER TABLE tasks ADD COLUMN verification_status TEXT;

ALTER TABLE employees ADD COLUMN emergency_phone TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email TEXT;
ALTER TABLE departments ADD COLUMN department_email TEXT;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE task_comments ADD COLUMN read_by_recipient BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN contribution_summary TEXT;
ALTER TABLE employees ADD COLUMN certification_level TEXT;
ALTER TABLE projects ADD COLUMN funding_source TEXT;
ALTER TABLE departments ADD COLUMN headquarters_city TEXT;
ALTER TABLE tasks ADD COLUMN environment_type TEXT;

ALTER TABLE tasks ADD COLUMN last_updated_by_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN last_performance_review DATE;
ALTER TABLE departments ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN overtime_hours INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN previous_company TEXT;
ALTER TABLE projects ADD COLUMN vendor_name TEXT;
ALTER TABLE tasks ADD COLUMN platform_scope TEXT;
ALTER TABLE departments ADD COLUMN is_corporate BOOLEAN DEFAULT TRUE;