DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_leads;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
DROP USER IF EXISTS dev_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE department_leads (
    department_id INTEGER PRIMARY KEY REFERENCES departments(id),
    employee_id INTEGER REFERENCES employees(id),
    appointed_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_metadata (
    project_id INTEGER PRIMARY KEY REFERENCES projects(id),
    tags TEXT[],
    description TEXT,
    risk_level INTEGER
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, task_comments, project_members TO project_lead;
GRANT SELECT ON departments, employees, project_assignments TO dev_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john@company.com', '2020-01-10', 80000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane@company.com', '2019-05-20', 95000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Brown', 'alice@company.com', '2021-03-15', 70000, 2);

INSERT INTO projects (title, start_date, department_id) VALUES ('Database Migration', '2023-10-01', 1);
INSERT INTO projects (title, start_date, department_id) VALUES ('Annual Review', '2023-11-01', 2);

INSERT INTO project_metadata (project_id, tags, description, risk_level) VALUES (1, ARRAY['infra', 'db'], 'Migrating to Postgres 16', 2);
INSERT INTO project_metadata (project_id, tags, description, risk_level) VALUES (2, ARRAY['hr', 'yearly'], 'Conducting reviews', 1);

INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Setup Schema', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Data Migration', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Prepare Forms', 5);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Coordinator');

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Initial setup complete', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (3, 'Pending manager approval', 3);

INSERT INTO project_assignments (task_id, employee_id) VALUES (1, 1);
INSERT INTO project_assignments (task_id, employee_id) VALUES (2, 2);
INSERT INTO project_assignments (task_id, employee_id) VALUES (3, 3);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE department_leads ADD COLUMN notes TEXT;
ALTER TABLE project_metadata ADD COLUMN internal_reference_id VARCHAR(100);