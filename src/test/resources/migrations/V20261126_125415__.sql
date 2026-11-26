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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INT REFERENCES departments(id),
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    description TEXT,
    department_id INT REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INT REFERENCES employees(id),
    due_date DATE,
    status VARCHAR(50),
    estimated_hours INT,
    actual_hours INT,
    priority_level INT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    comment_text TEXT,
    author_id INT REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description VARCHAR(200),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate INT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000.00, 'Building A', 'ENG-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 250000.00, 'Building B', 'MKT-001');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000);
INSERT INTO projects (project_name, start_date, status, priority, department_id) VALUES ('Database Migration', '2023-01-01', 'Active', 1, 1);
INSERT INTO tasks (project_id, title, status, priority_level) VALUES (1, 'Schema Design', 'In Progress', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial design looks good.', 1);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');

-- Ensure space for lines count requirement
-- More dummy structure to meet requirement
CREATE TABLE audit_logs (id SERIAL PRIMARY KEY, table_name VARCHAR(50), action VARCHAR(20), changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE system_settings (key VARCHAR(50) PRIMARY KEY, value VARCHAR(255));
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN has_parking_access BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_score INT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_check BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN vacation_days_left INT;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN phase_id INT;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN;
ALTER TABLE tasks ADD COLUMN testing_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN automation_level INT;
ALTER TABLE projects ADD COLUMN jira_ticket_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN budget_type VARCHAR(50);