DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    office_location VARCHAR(100)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    complexity_level INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    due_date DATE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT ON task_comments TO manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(status) ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000.00);
INSERT INTO projects (name, start_date, manager_id, status) VALUES ('Alpha', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (name, start_date, manager_id, status) VALUES ('Beta', '2023-06-01', 2, 'Planning');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, status) VALUES (1, 'Setup DB', 'Initialize schema', 1, 1, 'Pending');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, status) VALUES (1, 'Write API', 'Implement endpoints', 2, 2, 'Pending');
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Initial migration completed', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Working on auth module', 2);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'Developer');
CREATE TABLE audit_log (id SERIAL PRIMARY KEY, action TEXT, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_log (action) VALUES ('System initialized');
INSERT INTO audit_log (action) VALUES ('Users created');
INSERT INTO audit_log (action) VALUES ('Tables populated');
INSERT INTO audit_log (action) VALUES ('Permissions granted');
INSERT INTO audit_log (action) VALUES ('Migration sequence 100 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 101 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 102 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 103 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 104 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 105 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 106 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 107 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 108 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 109 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 110 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 111 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 112 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 113 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 114 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 115 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 116 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 117 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 118 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 119 complete');
INSERT INTO audit_log (action) VALUES ('Migration sequence 120 complete')