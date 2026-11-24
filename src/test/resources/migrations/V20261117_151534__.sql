DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS dev_user;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO project_manager;
GRANT developer_role TO dev_user;

INSERT INTO departments (department_name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (department_name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 75000, 1);

INSERT INTO projects (project_name, status, priority) VALUES ('Cloud Migration', 'in-progress', 5);
INSERT INTO projects (project_name, status, priority) VALUES ('Mobile App', 'planned', 3);

INSERT INTO tasks (project_id, assigned_to, title, description) VALUES (1, 1, 'Setup AWS', 'Configure VPC and subnets');
INSERT INTO tasks (project_id, assigned_to, title, description) VALUES (1, 2, 'Setup DB', 'Initialize RDS instance');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Completed network configuration.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Waiting for credentials.');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Database Engineer');

INSERT INTO audit_log (table_name, action) VALUES ('departments', 'init');
INSERT INTO audit_log (table_name, action) VALUES ('employees', 'init');
INSERT INTO audit_log (table_name, action) VALUES ('projects', 'init');
INSERT INTO audit_log (table_name, action) VALUES ('tasks', 'init');
INSERT INTO audit_log (table_name, action) VALUES ('task_comments', 'init');
INSERT INTO audit_log (table_name, action) VALUES ('project_assignments', 'init');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER DEFAULT 3;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;

COMMENT ON TABLE employees IS 'Table for company personnel';
COMMENT ON COLUMN employees.salary IS 'Annual base salary in USD';
COMMENT ON TABLE projects IS 'Active company projects';
COMMENT ON TABLE tasks IS 'Individual work items';

GRANT USAGE ON SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT, USAGE ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT UPDATE (is_completed, actual_hours) ON tasks TO developer_role;
GRANT INSERT ON task_comments TO developer_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO developer_role