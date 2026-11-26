DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    office_floor INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(10)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    is_contractor BOOLEAN DEFAULT FALSE,
    years_experience INTEGER,
    emergency_contact VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER,
    project_lead_id INTEGER REFERENCES employees(emp_id),
    budget_allocated NUMERIC(15, 2),
    client_name VARCHAR(100),
    region VARCHAR(50),
    is_urgent BOOLEAN DEFAULT FALSE,
    technical_stack VARCHAR(200)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    category VARCHAR(50),
    qa_lead_id INTEGER,
    review_status VARCHAR(20)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    sentiment_score NUMERIC(3, 2),
    version_number INTEGER DEFAULT 1,
    ip_address VARCHAR(45),
    device_type VARCHAR(50),
    is_edited BOOLEAN DEFAULT FALSE,
    original_text TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_primary BOOLEAN DEFAULT TRUE,
    access_level VARCHAR(20),
    reports_to INTEGER,
    office_location VARCHAR(50),
    notes TEXT
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT ON tasks TO analyst_user;
GRANT SELECT, INSERT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT manager_role TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_reference_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Alice Smith', 3, TRUE, 'ENG-001', 'REF-A');
INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', '2020-01-01', 85000.00, 1, 'Developer', '555-0101', FALSE, 5, 'Jane Doe');
INSERT INTO projects VALUES (500, 'Migration Project', '2023-01-01', '2023-12-31', 'In Progress', 1, 101, 100000.00, 'Global Corp', 'North America', TRUE, 'PostgreSQL, Python');
INSERT INTO tasks VALUES (1001, 500, 'Setup Database Schemas', 101, '2023-02-01 17:00:00', FALSE, 40, 0, 5, 'DevOps', 101, 'Pending');
INSERT INTO task_comments VALUES (5001, 1001, 101, 'Initial migration script prepared', CURRENT_TIMESTAMP, FALSE, 0.9, 1, '192.168.1.1', 'Laptop', FALSE, NULL, 0);
INSERT INTO project_assignments VALUES (9001, 500, 101, 'Lead Architect', 100, '2023-01-01', '2023-12-31', TRUE, 'Admin', 101, 'Building A', 'Primary Lead', 5);