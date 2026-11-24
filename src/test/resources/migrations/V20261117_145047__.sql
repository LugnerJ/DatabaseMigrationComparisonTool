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
    location TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    office_code VARCHAR(10)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title TEXT,
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact TEXT,
    notes TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(id),
    status TEXT DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title TEXT NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    complexity_score INTEGER,
    category TEXT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description TEXT,
    hours_allocated NUMERIC(5, 2),
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN slack_channel TEXT;
ALTER TABLE projects ADD COLUMN deployment_env TEXT;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN phone_extension INTEGER;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE departments ADD COLUMN building_id INTEGER;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Floor 1');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Floor 2');
INSERT INTO employees (first_name, last_name, email) VALUES ('John', 'Doe', 'john@example.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane@example.com');
INSERT INTO projects (title, status) VALUES ('Migration Project', 'active');
INSERT INTO tasks (title, project_id) VALUES ('Initial Setup', 1);
INSERT INTO task_comments (task_id, content) VALUES (1, 'Starting migration now');
INSERT INTO project_assignments (employee_id, project_id) VALUES (1, 1);