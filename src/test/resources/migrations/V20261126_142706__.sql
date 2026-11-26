DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    full_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title TEXT,
    work_location TEXT,
    manager_id INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    summary TEXT,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO employees (department_id, full_name, email, hire_date, salary, job_title) VALUES (1, 'Alice Smith', 'alice@company.com', '2020-01-15', 90000, 'Lead Dev');
INSERT INTO employees (department_id, full_name, email, hire_date, salary, job_title) VALUES (1, 'Bob Jones', 'bob@company.com', '2021-03-22', 75000, 'Developer');
INSERT INTO projects (department_id, title, status, budget_allocated) VALUES (1, 'Cloud Migration', 'in-progress', 150000.00);
INSERT INTO tasks (project_id, assigned_to, summary, estimated_hours) VALUES (1, 1, 'Design architecture', 40);
INSERT INTO tasks (project_id, assigned_to, summary, estimated_hours) VALUES (1, 2, 'Implement modules', 120);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Base design approved');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Starting implementation next week');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Primary Coder');
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN office_room TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level TEXT;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE tasks ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN github_username TEXT;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN location_city TEXT;
ALTER TABLE projects ADD COLUMN objective_description TEXT;
ALTER TABLE tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN methodology_type TEXT;
ALTER TABLE tasks ADD COLUMN version_tag TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN is_read SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'General Staff';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'proposed';
ALTER TABLE tasks ALTER COLUMN severity_level SET DEFAULT 'low';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE employees ADD COLUMN employee_type TEXT DEFAULT 'full-time';
ALTER TABLE projects ADD COLUMN risks_identified TEXT;
ALTER TABLE tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE departments ADD COLUMN region_code TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date_assignment DATE;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE projects ADD COLUMN q1_goal_achievement_pct NUMERIC(5,2);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_email TEXT;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;