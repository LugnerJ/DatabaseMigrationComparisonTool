DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50) UNIQUE,
    headcount_limit INTEGER DEFAULT 100,
    manager_id INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    is_manager BOOLEAN DEFAULT FALSE,
    performance_rating INTEGER,
    emergency_contact VARCHAR(255),
    office_floor INTEGER,
    access_level INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority VARCHAR(20),
    budget_allocated NUMERIC(15, 2),
    owner_id INTEGER REFERENCES employees(emp_id),
    description TEXT,
    deadline TIMESTAMP,
    milestone_count INTEGER,
    risk_level VARCHAR(20)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    due_date TIMESTAMP,
    completion_percentage INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    severity_level VARCHAR(20),
    created_by VARCHAR(100),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    dependency_task_id INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    sentiment_score NUMERIC(3, 2),
    edited_at TIMESTAMP,
    likes_count INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    assigned_since TIMESTAMP,
    is_primary_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER,
    notes TEXT,
    contract_type VARCHAR(50),
    security_clearance_required INTEGER
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE, 'ENG-001', 50, 101);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 100000.00, CURRENT_TIMESTAMP, TRUE, 'HR-001', 10, 102);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-01', 95000.00, 'Manager', '555-0101', TRUE, 5, 'Jane Doe', 1, 10);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 2, '2020-02-01', 85000.00, 'Manager', '555-0102', TRUE, 4, 'John Smith', 1, 10);
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 'High', 200000.00, 101, 'Moving infra to cloud', '2023-12-01 17:00:00', 5, 'Medium');
INSERT INTO tasks VALUES (1, 1, 101, 'Setup instances', '2023-06-01 12:00:00', 50, FALSE, 'Critical', 'jdoe', 40, 20, NULL);
INSERT INTO task_comments VALUES (1, 1, 101, 'Almost finished with primary instances', CURRENT_TIMESTAMP, FALSE, 0.9, NULL, 5);
INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead Architect', CURRENT_TIMESTAMP, TRUE, 100, 'Primary lead', 'Full-time', 5);
ALTER TABLE departments ADD COLUMN internal_note TEXT;
ALTER TABLE employees ADD COLUMN status_code INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN read_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_reason TEXT;