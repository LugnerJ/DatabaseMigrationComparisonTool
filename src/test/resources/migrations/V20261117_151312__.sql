DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_code INTEGER,
    internal_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    job_title VARCHAR(100),
    seniority_level INTEGER,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    client_name VARCHAR(255),
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    category VARCHAR(100),
    severity_rank INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    revision_count INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_date DATE DEFAULT CURRENT_DATE,
    is_primary_lead BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE ON departments TO service_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_user;
INSERT INTO departments (department_name, office_location, budget_code, internal_code) VALUES ('Engineering', 'Building A', 101, 'ENG-01');
INSERT INTO departments (department_name, office_location, budget_code, internal_code) VALUES ('Human Resources', 'Building B', 102, 'HR-01');
INSERT INTO departments (department_name, office_location, budget_code, internal_code) VALUES ('Marketing', 'Building C', 103, 'MKT-01');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 85000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 92000, 1, 'Tech Lead');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('Charlie', 'Davis', 'charlie@company.com', 60000, 2, 'HR Specialist');
INSERT INTO projects (project_name, priority_level, status, budget_allocated) VALUES ('Migration Alpha', 1, 'IN_PROGRESS', 500000);
INSERT INTO projects (project_name, priority_level, status, budget_allocated) VALUES ('Market Expansion', 2, 'PLANNING', 250000);
INSERT INTO tasks (project_id, task_description, assigned_to, estimated_hours, category) VALUES (1, 'Refactor Database Schema', 1, 40, 'Backend');
INSERT INTO tasks (project_id, task_description, assigned_to, estimated_hours, category) VALUES (1, 'Documentation Update', 2, 20, 'Internal');
INSERT INTO tasks (project_id, task_description, assigned_to, estimated_hours, category) VALUES (2, 'Competitor Research', 3, 30, 'Strategy');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Initial review complete.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Refactoring is 50 percent done.');
INSERT INTO project_assignments (project_id, employee_id, role_description, is_primary_lead) VALUES (1, 1, 'Lead Developer', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_primary_lead) VALUES (1, 2, 'Senior Developer', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_primary_lead) VALUES (2, 3, 'HR Coordinator', TRUE);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_body SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_description SET NOT NULL;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edited_by_admin BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10,2);
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN revision_count SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN is_primary_lead SET DEFAULT FALSE;