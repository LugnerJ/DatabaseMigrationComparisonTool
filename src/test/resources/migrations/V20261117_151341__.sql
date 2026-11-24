DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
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
    salary NUMERIC(12, 2) DEFAULT 0.00,
    department_code VARCHAR(20)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(50),
    priority_level INT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INT,
    actual_hours INT,
    completion_percentage INT DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INT REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    assignment_type VARCHAR(50),
    is_primary BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN sprint_number INT;
ALTER TABLE project_tasks ADD COLUMN severity_rating INT;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);

INSERT INTO departments (dept_name, location_city, budget_limit, manager_id, office_building, floor_number) 
VALUES ('Engineering', 'New York', 500000.00, 1, 'Building A', 5);

INSERT INTO employees (first_name, last_name, email, salary, department_code) 
VALUES ('John', 'Doe', 'john.doe@company.com', 85000.00, 'ENG');

INSERT INTO projects (project_name, start_date, end_date, status_code, priority_level, client_name, contract_value, internal_code) 
VALUES ('Migration Alpha', '2023-01-01', '2023-12-31', 'ACTIVE', 1, 'Global Corp', 120000.00, 'PROJ-001');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, actual_hours, completion_percentage, is_billable, sprint_number, severity_rating)
VALUES (1, 'Database Schema Design', 1, '2023-02-01', 40, 35, 100, TRUE, 1, 1);

INSERT INTO task_comments (task_id, comment_text, author_id, is_private, attachment_path)
VALUES (1, 'Initial schema design finalized.', 1, FALSE, '/docs/schema_v1.pdf');

INSERT INTO project_assignments (project_id, employee_id, assignment_type, is_primary)
VALUES (1, 1, 'Lead', TRUE);