DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    office_location TEXT,
    head_of_department TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    job_title TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER,
    emergency_contact_name TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status TEXT,
    manager_id INTEGER REFERENCES employees(id),
    budget_allocation NUMERIC(15, 2),
    project_code TEXT,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT,
    complexity_score INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_urgent BOOLEAN
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON tasks TO developer_role;
GRANT INSERT, UPDATE ON task_comments TO developer_role;

INSERT INTO departments (name, code, office_location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, office_location) VALUES ('Marketing', 'MKT', 'Building B');
INSERT INTO departments (name, code, office_location) VALUES ('Sales', 'SLS', 'Building C');
INSERT INTO departments (name, code, office_location) VALUES ('Human Resources', 'HR', 'Building D');
INSERT INTO departments (name, code, office_location) VALUES ('Finance', 'FIN', 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Brown', 'alice@company.com', 2);

INSERT INTO projects (name, priority, status) VALUES ('Database Migration', 1, 'In Progress');
INSERT INTO projects (name, priority, status) VALUES ('Cloud Integration', 2, 'Planning');
INSERT INTO projects (name, priority, status) VALUES ('Security Audit', 1, 'Completed');

INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Schema Design', 20);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Data Loading', 40);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'API Setup', 30);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial design approved');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Started working on normalization');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Ready for testing');

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_phone_ext INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_dept_code ON departments(code);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_task_assigned ON tasks(assigned_to);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_due ON tasks(due_date);
CREATE INDEX idx_dept_location ON departments(office_location);