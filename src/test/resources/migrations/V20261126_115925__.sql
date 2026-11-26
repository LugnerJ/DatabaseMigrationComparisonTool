DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    performance_rating INTEGER,
    last_login_date TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER,
    status VARCHAR(20),
    budget_limit NUMERIC(15, 2),
    total_hours_estimated INTEGER,
    phase_description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(150) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    severity_level INTEGER,
    created_by INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    edit_count INTEGER DEFAULT 0
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    access_token VARCHAR(255)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed, completion_percentage) ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (department_id, department_name, office_location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (department_id, department_name, office_location) VALUES (2, 'Research', 'Building B');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1);

INSERT INTO projects (project_id, project_name, manager_id, status) VALUES (5001, 'Migration Alpha', 101, 'Active');
INSERT INTO projects (project_id, project_name, manager_id, status) VALUES (5002, 'Data Optimization', 101, 'Pending');

INSERT INTO tasks (task_id, project_id, task_name, assigned_to) VALUES (9001, 5001, 'Setup Database', 102);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to) VALUES (9002, 5001, 'Configure Networking', 102);

INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (1, 9001, 101, 'Needs more attention on index coverage');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (2, 9001, 102, 'Index created successfully');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (10, 5001, 102, 'Lead Backend');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (11, 5002, 102, 'Database Support');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_setting INTEGER;
ALTER TABLE project_assignments ADD COLUMN entry_date DATE;

INSERT INTO departments (department_id, department_name, office_location, internal_code) VALUES (3, 'Security', 'Building C', 'SEC-01');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, phone_number) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, '555-0199');
INSERT INTO projects (project_id, project_name, manager_id, status, client_reference) VALUES (5003, 'System Audit', 101, 'Active', 'CLIENT-X');
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, priority_label) VALUES (9003, 5003, 'Audit Logs', 103, 'High');
INSERT INTO task_comments (comment_id, task_id, author_id, content, visibility_setting) VALUES (3, 9003, 103, 'Audit trail looks clean', 1);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, entry_date) VALUES (12, 5003, 103, 'Security Auditor', '2023-10-01');

ALTER TABLE departments DROP COLUMN internal_code;
ALTER TABLE employees DROP COLUMN phone_number;
ALTER TABLE projects DROP COLUMN client_reference;
ALTER TABLE tasks DROP COLUMN priority_label;
ALTER TABLE task_comments DROP COLUMN visibility_setting;
ALTER TABLE project_assignments DROP COLUMN entry_date;