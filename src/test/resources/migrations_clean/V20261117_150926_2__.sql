DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name TEXT NOT NULL,
    estimated_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO manager_role;
GRANT SELECT ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT ON task_comments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT developer_role TO employee_user;

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN office_room TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN certification_status TEXT;
ALTER TABLE employees ADD COLUMN preferred_language TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building D', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building E', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('David', 'Wilson', 'david@company.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Davis', 'eve@company.com', 4, 80000);

INSERT INTO projects (title, description, manager_id, status) VALUES ('Cloud Migration', 'Migrate to AWS', 1, 'in-progress');
INSERT INTO projects (title, description, manager_id, status) VALUES ('HR Portal', 'New web interface', 3, 'planned');
INSERT INTO projects (title, description, manager_id, status) VALUES ('Market Research', 'Competitor analysis', 4, 'in-progress');
INSERT INTO projects (title, description, manager_id, status) VALUES ('Q4 Inventory', 'Audit project', 5, 'planned');
INSERT INTO projects (title, description, manager_id, status) VALUES ('Research Alpha', 'R&D initiative', 1, 'active');

INSERT INTO tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 1, 'Setup VPC', 20);
INSERT INTO tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'IAM Policies', 15);
INSERT INTO tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (2, 3, 'User Authentication', 40);
INSERT INTO tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (3, 4, 'Data Scraping', 30);
INSERT INTO tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (5, 1, 'Prototype build', 50);

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Blocked by permissions');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 1, 'Please review PR');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 3, 'Meeting scheduled');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (4, 4, 'Data source ready');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (5, 5, 'Need more resources');

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN security_classification TEXT;
ALTER TABLE projects ADD COLUMN external_client_id INTEGER;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE projects ADD COLUMN architectural_style TEXT;

ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN effort_actual INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level TEXT;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE tasks ADD COLUMN attachment_reference TEXT;
ALTER TABLE tasks ADD COLUMN is_verified BOOLEAN;
ALTER TABLE tasks ADD COLUMN verification_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE tasks ADD COLUMN workflow_stage TEXT;

CREATE INDEX idx_employees_dept ON employees(department_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assignee ON tasks(assigned_to);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_due ON tasks(due_date);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_comments_author ON task_comments(author_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);