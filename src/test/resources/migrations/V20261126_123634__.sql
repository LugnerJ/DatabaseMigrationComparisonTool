DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT,
    priority INTEGER
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title TEXT,
    description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON tasks TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
INSERT INTO departments (department_id, department_name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (department_id, department_name, budget) VALUES (2, 'Design', 200000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1);
INSERT INTO projects (project_id, project_name, status, priority) VALUES (1, 'Alpha', 'Active', 1);
INSERT INTO projects (project_id, project_name, status, priority) VALUES (2, 'Beta', 'Planning', 2);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name) VALUES (1, 1, 'Architecture');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name) VALUES (2, 1, 'Deployment');
INSERT INTO tasks (task_id, project_id, assigned_to, title) VALUES (1, 1, 101, 'Database Schema');
INSERT INTO tasks (task_id, project_id, assigned_to, title) VALUES (2, 1, 102, 'API Integration');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (1, 1, 'Reviewing constraints');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (2, 1, 'Finished indexing');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (3, 2, 'Pending external auth');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (1, 1, 101, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (2, 1, 102, 'Developer');
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE tasks ADD COLUMN category TEXT;
ALTER TABLE departments ADD COLUMN office_location TEXT;
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_urgent BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'General Staff';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE project_milestones ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN is_urgent SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_assignments ALTER COLUMN role SET DEFAULT 'Contributor';
ALTER TABLE tasks ALTER COLUMN category SET DEFAULT 'General';
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE project_milestones ADD COLUMN priority_level INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_status TEXT;
ALTER TABLE tasks ADD COLUMN deadline_alert_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN external_reference_id TEXT;
ALTER TABLE departments ADD COLUMN cost_center_code TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;