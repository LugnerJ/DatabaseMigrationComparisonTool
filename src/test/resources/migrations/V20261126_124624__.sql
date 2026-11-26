DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS report_viewer;

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    role VARCHAR(50),
    salary_grade INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    status VARCHAR(20),
    priority VARCHAR(10),
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_date DATE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_admin;

GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT ON audit_logs TO report_viewer;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 'US-NY');
INSERT INTO departments (name, budget, location_code) VALUES ('Sales', 250000.00, 'US-CA');
INSERT INTO departments (name, budget, location_code) VALUES ('HR', 100000.00, 'US-TX');
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 300000.00, 'US-NY');
INSERT INTO departments (name, budget, location_code) VALUES ('Support', 150000.00, 'US-WA');

INSERT INTO employees (first_name, last_name, email, department_id, role, salary_grade) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 'Lead', 5);
INSERT INTO employees (first_name, last_name, email, department_id, role, salary_grade) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, 'Dev', 4);
INSERT INTO employees (first_name, last_name, email, department_id, role, salary_grade) VALUES ('Alice', 'Brown', 'alice.brown@company.com', 2, 'Manager', 6);
INSERT INTO employees (first_name, last_name, email, department_id, role, salary_grade) VALUES ('Bob', 'White', 'bob.white@company.com', 2, 'Rep', 3);
INSERT INTO employees (first_name, last_name, email, department_id, role, salary_grade) VALUES ('Charlie', 'Black', 'charlie.black@company.com', 3, 'Specialist', 4);

INSERT INTO projects (project_name, manager_id, priority_level, budget_allocated) VALUES ('Migration Alpha', 1, 1, 50000);
INSERT INTO projects (project_name, manager_id, priority_level, budget_allocated) VALUES ('Cloud Shift', 1, 2, 75000);
INSERT INTO projects (project_name, manager_id, priority_level, budget_allocated) VALUES ('Q3 Outreach', 3, 3, 20000);

INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'Setup Database', 'Done', 'High');
INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'Migrate Schemas', 'Pending', 'High');
INSERT INTO tasks (project_id, title, status, priority) VALUES (2, 'Infrastructure Setup', 'In Progress', 'Medium');
INSERT INTO tasks (project_id, title, status, priority) VALUES (2, 'Network Config', 'Pending', 'Low');
INSERT INTO tasks (project_id, title, status, priority) VALUES (3, 'Campaign Setup', 'Pending', 'Medium');

INSERT INTO audit_logs (entity_name, action_type, performed_by, details) VALUES ('departments', 'INSERT', 'admin', 'Created Engineering department');
INSERT INTO audit_logs (entity_name, action_type, performed_by, details) VALUES ('employees', 'INSERT', 'admin', 'Onboarded John Doe');
INSERT INTO audit_logs (entity_name, action_type, performed_by, details) VALUES ('projects', 'INSERT', 'admin', 'Started Migration Alpha');
INSERT INTO audit_logs (entity_name, action_type, performed_by, details) VALUES ('tasks', 'INSERT', 'admin', 'Created task: Setup Database');
INSERT INTO audit_logs (entity_name, action_type, performed_by, details) VALUES ('tasks', 'INSERT', 'admin', 'Created task: Migrate Schemas');
INSERT INTO audit_logs (entity_name, action_type, performed_by, details) VALUES ('tasks', 'INSERT', 'admin', 'Created task: Infrastructure Setup');
INSERT INTO audit_logs (entity_name, action_type, performed_by, details) VALUES ('tasks', 'INSERT', 'admin', 'Created task: Network Config');
INSERT INTO audit_logs (entity_name, action_type, performed_by, details) VALUES ('tasks', 'INSERT', 'admin', 'Created task: Campaign Setup');

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 'Normal';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE task_comments ALTER COLUMN posted_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;