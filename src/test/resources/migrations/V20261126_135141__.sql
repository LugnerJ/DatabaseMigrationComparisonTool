DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;

GRANT SELECT ON TABLE departments TO app_read_only;
GRANT SELECT ON TABLE employees TO app_read_only;
GRANT SELECT ON TABLE projects TO app_read_only;
GRANT SELECT ON TABLE tasks TO app_read_only;
GRANT SELECT ON TABLE task_comments TO app_read_only;
GRANT SELECT ON TABLE audit_logs TO app_read_only;
GRANT SELECT ON TABLE project_assignments TO app_read_only;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 88000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 72000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('David', 'Williams', 'david@company.com', 3, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Jones', 'eve@company.com', 4, 85000);

INSERT INTO projects (title, description, status, manager_id) VALUES ('Project Alpha', 'Cloud Migration', 'In Progress', 1);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Project Beta', 'New Product Launch', 'Planned', 4);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Project Gamma', 'Legacy Cleanup', 'On Hold', 2);

INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Setup CI/CD', 1);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'DB Migration', 1);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (2, 4, 'Market Analysis', 2);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial phase started');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Need more resources');

INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'Developer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (4, 2, 'Project Manager');

INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('INSERT', 'employees', 1, 'system');
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('INSERT', 'employees', 2, 'system');
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('INSERT', 'projects', 1, 'system');
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('INSERT', 'tasks', 1, 'system');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;