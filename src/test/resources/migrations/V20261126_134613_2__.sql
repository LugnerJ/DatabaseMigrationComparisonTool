DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 92000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 70000);

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status) VALUES (502, 'Brand Refresh', '2023-06-01', '2023-09-01', 2, 'Planning');

INSERT INTO tasks (task_id, project_id, assigned_to, title, priority, deadline) VALUES (1001, 501, 101, 'Setup Servers', 1, '2023-02-01 17:00:00');
INSERT INTO tasks (task_id, project_id, assigned_to, title, priority, deadline) VALUES (1002, 501, 102, 'Database Migration', 1, '2023-04-01 17:00:00');
INSERT INTO tasks (task_id, project_id, assigned_to, title, priority, deadline) VALUES (1003, 502, 103, 'Design Assets', 2, '2023-07-01 17:00:00');

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1001, 101, 'Servers are up and running.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (2, 1002, 102, 'Starting data dump.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (3, 1003, 103, 'Reviewing initial concepts.');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (1, 501, 101, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (2, 501, 102, 'Database Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (3, 502, 103, 'Creative Director');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN percentage_allocation INTEGER DEFAULT 100;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN validation_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN status_report_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN retirement_date DATE;
ALTER TABLE departments ADD COLUMN maintenance_day VARCHAR(20);
ALTER TABLE projects ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE task_comments ADD COLUMN priority_tag VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billing_rate INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255)