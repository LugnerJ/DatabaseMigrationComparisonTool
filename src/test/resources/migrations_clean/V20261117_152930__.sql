DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user_read;
DROP ROLE IF EXISTS app_user_write;
DROP ROLE IF EXISTS app_manager;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INT REFERENCES departments(department_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority SMALLINT DEFAULT 1,
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'open',
    progress INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE ROLE app_user_read WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user_write WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO app_user_read;
GRANT SELECT ON employees TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON tasks TO app_user_read;
GRANT SELECT ON task_comments TO app_user_read;
GRANT SELECT ON project_assignments TO app_user_read;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_write;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_manager;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_url TEXT;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, NULL, 'ENG-01', 1, 'Tech', 'Main Hall');
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 100000.00, CURRENT_TIMESTAMP, NULL, 'HR-01', 2, 'Admin', 'Annex');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, 90000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 2, 85000);
INSERT INTO projects (project_id, title, description, priority, budget_allocated) VALUES (1, 'Migration', 'Database modernization', 2, 50000);
INSERT INTO tasks (task_id, project_id, title, status) VALUES (501, 1, 'Setup Tables', 'in-progress');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (901, 501, 101, 'Initial migration step completed');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (701, 1, 101, 'Lead Architect');