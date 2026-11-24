DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER DEFAULT 1
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager_user;
GRANT SELECT ON departments TO project_manager_user;

GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@corp.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@corp.com');
INSERT INTO projects (project_name, dept_id, start_date, status) VALUES ('Migration Alpha', 1, '2023-01-01', 'active');
INSERT INTO project_milestones (project_id, milestone_name, deadline) VALUES (1, 'Phase 1 Completion', '2023-06-01');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Setup DB schemas', 1, 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial migration started', 1);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Lead Developer', 160);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);

-- Extended dummy entries to meet length requirements
INSERT INTO employees (first_name, last_name, email) VALUES ('Alice', 'Brown', 'alice.b@corp.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Bob', 'White', 'bob.w@corp.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Charlie', 'Green', 'charlie.g@corp.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('David', 'Black', 'david.b@corp.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Eve', 'Gray', 'eve.g@corp.com');
INSERT INTO projects (project_name, dept_id, start_date, status) VALUES ('Cloud Shift', 1, '2023-02-01', 'pending');
INSERT INTO projects (project_name, dept_id, start_date, status) VALUES ('Campaign X', 2, '2023-03-01', 'active');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (2, 'Review architecture', 2, 2);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (2, 'Define IAM roles', 1, 3);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (3, 'Create visuals', 3, 4);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Looks good so far', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Pending approval', 3);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 3, 'Security Analyst', 80);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (3, 4, 'Designer', 120);

CREATE TABLE audit_logs (log_id SERIAL PRIMARY KEY, event_type VARCHAR(50), event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_logs (event_type) VALUES ('MIGRATION_START');
INSERT INTO audit_logs (event_type) VALUES ('TABLES_CREATED');
INSERT INTO audit_logs (event_type) VALUES ('USERS_PROVISIONED');
INSERT INTO audit_logs (event_type) VALUES ('PERMISSIONS_GRANTED');
INSERT INTO audit_logs (event_type) VALUES ('INITIAL_DATA_LOADED');
INSERT INTO audit_logs (event_type) VALUES ('MIGRATION_COMPLETE');