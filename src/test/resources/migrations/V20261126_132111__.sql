DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_code VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    role_title VARCHAR(50),
    manager_id INTEGER,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    client_name VARCHAR(100),
    description TEXT,
    created_by VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(150),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE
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
    role_description TEXT,
    assigned_date DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO employee_user;
GRANT SELECT, INSERT ON task_comments TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 'ENG-001', TRUE, CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 'MKT-001', TRUE, CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (3, 'HR', 'Building A', 'HR-001', TRUE, CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (4, 'Sales', 'Building C', 'SLS-001', TRUE, CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (5, 'Legal', 'Building C', 'LGL-001', TRUE, CURRENT_TIMESTAMP, NULL);

INSERT INTO employees VALUES (1, 1, 'John', 'Doe', 'j.doe@company.com', '2020-01-10', 85000.00, 'Developer', NULL, 'active');
INSERT INTO employees VALUES (2, 1, 'Jane', 'Smith', 'j.smith@company.com', '2021-03-15', 92000.00, 'Lead Dev', 1, 'active');
INSERT INTO employees VALUES (3, 2, 'Alice', 'Brown', 'a.brown@company.com', '2019-07-22', 75000.00, 'Designer', NULL, 'active');
INSERT INTO employees VALUES (4, 4, 'Bob', 'Wilson', 'b.wilson@company.com', '2022-01-05', 68000.00, 'Sales Exec', NULL, 'active');
INSERT INTO employees VALUES (5, 3, 'Eve', 'Davis', 'e.davis@company.com', '2018-11-30', 70000.00, 'HR Admin', NULL, 'active');

INSERT INTO projects VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'GlobalCorp', 'Migrating to AWS', 'Admin');
INSERT INTO projects VALUES (102, 'Brand Refresh', '2023-06-01', '2023-09-01', 2, 'LocalBiz', 'Update company logo', 'Admin');

INSERT INTO tasks VALUES (1001, 101, 1, 'Setup VPC', '2023-02-01', 40, 35, 100, TRUE);
INSERT INTO tasks VALUES (1002, 101, 2, 'Database Schema', '2023-02-15', 80, 70, 90, FALSE);
INSERT INTO tasks VALUES (1003, 102, 3, 'Create Mockups', '2023-06-15', 20, 5, 25, FALSE);

INSERT INTO task_comments VALUES (1, 1001, 1, 'VPC set up successfully.', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (2, 1002, 2, 'Schema migration in progress.', CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (1, 101, 1, 'Lead Infrastructure Engineer', '2023-01-01');
INSERT INTO project_assignments VALUES (2, 101, 2, 'Backend Architect', '2023-01-01');
INSERT INTO project_assignments VALUES (3, 102, 3, 'Lead Graphic Designer', '2023-06-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;