DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_status_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    priority SMALLINT DEFAULT 1
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'TODO'
);

CREATE TABLE task_status_history (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_status_history TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON tasks TO intern_user;
GRANT SELECT ON task_comments TO intern_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2000000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 500000.00, 'Building C');

INSERT INTO employees (department_id, full_name, email, salary) VALUES (1, 'Alice Smith', 'alice@company.com', 95000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (1, 'Bob Jones', 'bob@company.com', 85000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (2, 'Charlie Brown', 'charlie@company.com', 70000);

INSERT INTO projects (department_id, name, description, deadline, priority) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to cloud', '2025-12-31', 3);
INSERT INTO projects (department_id, name, description, deadline, priority) VALUES (2, 'Brand Refresh', 'Update visual identity', '2025-06-30', 2);

INSERT INTO tasks (project_id, assigned_to, title, details, estimated_hours, status) VALUES (1, 1, 'Architecture Design', 'Define cloud VPC structure', 40, 'IN_PROGRESS');
INSERT INTO tasks (project_id, assigned_to, title, details, estimated_hours, status) VALUES (1, 2, 'IAM Policy Setup', 'Configure roles and permissions', 20, 'TODO');
INSERT INTO tasks (project_id, assigned_to, title, details, estimated_hours, status) VALUES (2, 3, 'Logo Update', 'Redesign main brand logo', 15, 'TODO');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting design phase.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Looks good so far.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Focus on principle of least privilege.');

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Security Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 3, 'Designer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20) DEFAULT 'MEDIUM';
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE task_status_history ADD COLUMN author_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(255)[];
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(10) DEFAULT 'USD';
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE task_status_history ADD COLUMN note TEXT;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;