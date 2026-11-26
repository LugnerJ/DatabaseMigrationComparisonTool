DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    status TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

INSERT INTO departments (name, location, budget, manager_name) VALUES ('Engineering', 'Building A', 500000.00, 'Alice Smith');
INSERT INTO departments (name, location, budget, manager_name) VALUES ('Design', 'Building B', 200000.00, 'Bob Jones');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000, 1, 'active');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status) VALUES ('Jane', 'Roe', 'jane.roe@example.com', '2021-03-22', 92000, 1, 'active');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status) VALUES ('Sam', 'Smith', 'sam.smith@example.com', '2022-07-01', 75000, 2, 'active');

INSERT INTO projects (title, description, start_date, end_date, priority_level) VALUES ('Database Migration', 'Migrate old data to new schema', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (title, description, start_date, end_date, priority_level) VALUES ('Mobile App', 'Develop internal mobile app', '2023-06-01', '2024-06-01', 2);

INSERT INTO tasks (project_id, title, details, assigned_to, due_date) VALUES (1, 'Schema Design', 'Create ERD diagrams', 1, '2023-02-01 17:00:00');
INSERT INTO tasks (project_id, title, details, assigned_to, due_date) VALUES (1, 'Data Migration', 'Execute migration scripts', 2, '2023-03-01 17:00:00');
INSERT INTO tasks (project_id, title, details, assigned_to, due_date) VALUES (2, 'UI Mockups', 'Design mobile interfaces', 3, '2023-07-01 17:00:00');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial draft completed.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Looks good, proceeding to next phase.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Migration started.');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Data Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'UI Designer');

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN severity TEXT;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE tasks ADD COLUMN version_tag TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN building_code TEXT;
ALTER TABLE employees ADD COLUMN timezone TEXT;
ALTER TABLE projects ADD COLUMN methodology TEXT;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap_days INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN access_level TEXT;