DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    office_floor INTEGER,
    department_code VARCHAR(10) UNIQUE,
    headcount INTEGER DEFAULT 0
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    salary INTEGER,
    phone_number VARCHAR(20),
    is_manager BOOLEAN DEFAULT FALSE,
    office_room_number VARCHAR(20),
    emergency_contact VARCHAR(255),
    work_status VARCHAR(50) DEFAULT 'Full-time'
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    priority_level VARCHAR(20),
    department_id INTEGER REFERENCES departments(department_id),
    project_lead_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    description TEXT,
    milestone_date DATE,
    estimated_hours INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    priority INTEGER,
    completion_percentage INTEGER DEFAULT 0,
    created_by VARCHAR(100),
    tags VARCHAR(255),
    category VARCHAR(50),
    is_billable BOOLEAN DEFAULT TRUE,
    dependency_task_id INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    reply_to_comment_id INTEGER,
    sentiment_score REAL,
    edited_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_primary BOOLEAN DEFAULT FALSE,
    notes TEXT,
    assignment_type VARCHAR(50)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT ALL PRIVILEGES ON TABLE task_comments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (department_id, department_name, location_city, budget, department_code) VALUES (1, 'Engineering', 'Berlin', 500000.00, 'ENG01');
INSERT INTO departments (department_id, department_name, location_city, budget, department_code) VALUES (2, 'Marketing', 'Munich', 250000.00, 'MKT01');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, job_title, salary) VALUES (101, 'Hans', 'Mueller', 'hans@company.com', 1, 'CTO', 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, job_title, salary) VALUES (102, 'Anna', 'Schmidt', 'anna@company.com', 2, 'CMO', 85000);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, priority_level, department_id, project_lead_id) VALUES (5001, 'Data Warehouse Migration', '2023-01-01', '2023-12-31', 100000, 'High', 1, 101);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, due_date, priority) VALUES (9001, 5001, 'Schema Design', 101, '2023-03-01', 1);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 9001, 101, 'Initial schema looks good.');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_percentage) VALUES (1, 5001, 101, 'Technical Lead', 100);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_trail_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN escalation_point VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN override_hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN approval_required BOOLEAN DEFAULT TRUE;