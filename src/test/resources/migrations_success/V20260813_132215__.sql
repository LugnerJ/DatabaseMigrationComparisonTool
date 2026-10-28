DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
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
    title VARCHAR(255) NOT NULL,
    deadline DATE,
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT ALL PRIVILEGES ON TABLE projects TO project_manager;
GRANT SELECT ON tasks TO developer_user;
GRANT INSERT ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000, 'Building A', 'ENG01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 250000, 'Building B', 'MKT01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Human Resources', 100000, 'Building C', 'HR01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Finance', 300000, 'Building D', 'FIN01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Operations', 400000, 'Building E', 'OPS01');

INSERT INTO employees (department_id, full_name, email, salary, phone_number, office_room) VALUES (1, 'Alice Smith', 'alice@company.com', 85000, '555-0101', 'A101');
INSERT INTO employees (department_id, full_name, email, salary, phone_number, office_room) VALUES (1, 'Bob Jones', 'bob@company.com', 82000, '555-0102', 'A102');
INSERT INTO employees (department_id, full_name, email, salary, phone_number, office_room) VALUES (2, 'Charlie Brown', 'charlie@company.com', 75000, '555-0103', 'B201');
INSERT INTO employees (department_id, full_name, email, salary, phone_number, office_room) VALUES (3, 'Diana Prince', 'diana@company.com', 70000, '555-0104', 'C301');
INSERT INTO employees (department_id, full_name, email, salary, phone_number, office_room) VALUES (4, 'Edward Nigma', 'edward@company.com', 90000, '555-0105', 'D401');

INSERT INTO projects (title, deadline, priority, description, progress_percentage) VALUES ('Migration V1', '2025-12-31', 1, 'Database migration project', 10);
INSERT INTO projects (title, deadline, priority, description, progress_percentage) VALUES ('UI Refresh', '2025-06-01', 2, 'Redesign dashboard', 45);
INSERT INTO projects (title, deadline, priority, description, progress_percentage) VALUES ('Cloud Shift', '2026-01-15', 1, 'Move servers to AWS', 5);
INSERT INTO projects (title, deadline, priority, description, progress_percentage) VALUES ('Security Audit', '2025-09-20', 1, 'Verify system access', 60);
INSERT INTO projects (title, deadline, priority, description, progress_percentage) VALUES ('Mobile App', '2025-11-10', 3, 'Create native mobile app', 20);

INSERT INTO tasks (project_id, assignee_id, title, status, estimated_hours, severity_level) VALUES (1, 1, 'Setup Schema', 'Done', 20, 'High');
INSERT INTO tasks (project_id, assignee_id, title, status, estimated_hours, severity_level) VALUES (1, 2, 'Data Cleaning', 'Pending', 40, 'Medium');
INSERT INTO tasks (project_id, assignee_id, title, status, estimated_hours, severity_level) VALUES (2, 3, 'Mockup Design', 'In Progress', 15, 'Low');
INSERT INTO tasks (project_id, assignee_id, title, status, estimated_hours, severity_level) VALUES (4, 1, 'Password Review', 'Pending', 10, 'High');
INSERT INTO tasks (project_id, assignee_id, title, status, estimated_hours, severity_level) VALUES (5, 2, 'API Endpoint Auth', 'Pending', 30, 'High');

INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial schema established.');
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Need to review FK constraints.');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Waiting for source data.');
INSERT INTO task_comments (task_id, comment_text) VALUES (4, 'Focus on audit logs.');
INSERT INTO task_comments (task_id, comment_text) VALUES (5, 'OAuth implementation pending.');

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Backend Dev');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 2, 'UI Designer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 4, 'Compliance Officer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 5, 'Mobile Developer');

ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN grade_level INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN status VARCHAR(20) DEFAULT 'Active';
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'Draft';
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN author_id INTEGER REFERENCES employees(id);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;