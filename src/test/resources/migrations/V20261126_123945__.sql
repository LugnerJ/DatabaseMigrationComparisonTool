DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_title VARCHAR(255),
    task_details TEXT,
    deadline TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(employee_id),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE(completion_percentage) ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Operations', 'Building E', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john@example.com', 1, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane@example.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice@example.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Davis', 'bob@example.com', 3, 60000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Wilson', 'charlie@example.com', 4, 90000);

INSERT INTO projects (project_name, status, priority, description) VALUES ('Cloud Migration', 'Active', 1, 'Move infrastructure to AWS');
INSERT INTO projects (project_name, status, priority, description) VALUES ('Q4 Marketing', 'Planned', 2, 'Holiday campaign');
INSERT INTO projects (project_name, status, priority, description) VALUES ('Audit', 'Active', 3, 'Internal financial audit');

INSERT INTO tasks (project_id, task_title, task_details, completion_percentage) VALUES (1, 'Setup VPC', 'Configure network rules', 10);
INSERT INTO tasks (project_id, task_title, task_details, completion_percentage) VALUES (1, 'Migrate DB', 'Export and import data', 0);
INSERT INTO tasks (project_id, task_title, task_details, completion_percentage) VALUES (2, 'Design Banners', 'Create visual assets', 50);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 5;
ALTER TABLE tasks ALTER COLUMN severity SET DEFAULT 'Medium';
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_description SET DEFAULT 'Contributor';
ALTER TABLE employees RENAME COLUMN middle_name TO legal_middle_name;
ALTER TABLE projects RENAME COLUMN cost_estimate TO budget_limit;
ALTER TABLE tasks RENAME COLUMN severity TO priority_level;
ALTER TABLE departments RENAME COLUMN contact_email TO support_email;
ALTER TABLE task_comments RENAME COLUMN is_flagged TO needs_review;
ALTER TABLE project_assignments RENAME COLUMN is_lead TO lead_status;