DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INT REFERENCES departments(department_id),
    salary INT,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INT DEFAULT 1,
    status_code TEXT DEFAULT 'PLANNED',
    budget_allocated INT,
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    difficulty_rating INT
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INT REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 1, 85000, TRUE, 3);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-05-15', 1, 95000, TRUE, 4);
INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 2, 'ACTIVE', 150000, 102);
INSERT INTO tasks VALUES (1001, 501, 'Database Schema Design', 101, '2023-06-01 17:00:00', TRUE, 40, 38, 5);
INSERT INTO tasks VALUES (1002, 501, 'API Implementation', 101, '2023-08-01 17:00:00', FALSE, 80, 20, 4);
INSERT INTO task_comments VALUES (1, 1001, 'Initial design phase complete', 101, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 501, 101, '2023-01-05', 'Backend Developer');
INSERT INTO project_assignments VALUES (2, 501, 102, '2023-01-05', 'Project Lead');

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN marital_status TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN owner_department INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity_level INT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN blocked_by INT;
ALTER TABLE tasks ADD COLUMN is_billed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN cost_center TEXT;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE departments ADD COLUMN cost_center_code TEXT;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE project_assignments ADD COLUMN review_required BOOLEAN DEFAULT FALSE;