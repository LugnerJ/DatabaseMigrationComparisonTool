DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name TEXT,
    office_location TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    region TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_full_time BOOLEAN DEFAULT TRUE,
    job_title TEXT,
    phone_number TEXT,
    emergency_contact TEXT,
    skills TEXT[],
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT,
    budget NUMERIC(15, 2),
    priority INTEGER,
    client_name TEXT,
    is_internal BOOLEAN,
    created_by TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_level TEXT,
    task_type TEXT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_name TEXT,
    allocation_percentage INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN status_code INTEGER;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE tasks ADD COLUMN created_by_user TEXT;
ALTER TABLE tasks ADD COLUMN modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN phone_extension TEXT;
ALTER TABLE departments ADD COLUMN building_code TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;

INSERT INTO departments (name, budget, manager_name, office_location, region) VALUES ('Engineering', 500000.00, 'Alice Smith', 'Building A', 'North');
INSERT INTO departments (name, budget, manager_name, office_location, region) VALUES ('Marketing', 250000.00, 'Bob Jones', 'Building B', 'South');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('John', 'Doe', 'jdoe@example.com', 1, '2023-01-15', 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('Jane', 'Smith', 'jsmith@example.com', 1, '2023-02-20', 'Junior Dev');

INSERT INTO projects (name, description, status, budget, priority) VALUES ('Alpha', 'Core Platform', 'Active', 100000.00, 1);
INSERT INTO projects (name, description, status, budget, priority) VALUES ('Beta', 'Market Expansion', 'Planned', 50000.00, 2);

INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Refactor DB', 'Improve performance', 1, '2024-12-31');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Write Tests', 'Increase coverage', 2, '2024-11-30');

INSERT INTO project_assignments (employee_id, project_id, role_name, allocation_percentage) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (employee_id, project_id, role_name, allocation_percentage) VALUES (2, 1, 'Support', 50);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting refactor now.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Need help with mock data.');

ALTER TABLE projects ADD COLUMN compliance_level TEXT;
ALTER TABLE employees ADD COLUMN preferred_language TEXT;
ALTER TABLE tasks ADD COLUMN audit_log TEXT;
ALTER TABLE departments ADD COLUMN tax_id TEXT;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead_email TEXT;
ALTER TABLE employees ADD COLUMN office_desk_number TEXT;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;