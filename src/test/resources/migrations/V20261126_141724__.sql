DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_documents;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_admin;
DROP USER IF EXISTS report_viewer;
CREATE USER project_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    manager_id INT REFERENCES employees(employee_id),
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    established_date DATE,
    internal_code VARCHAR(20)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    dept_id INT REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    priority INT,
    status VARCHAR(50),
    progress_percentage INT,
    total_estimated_hours INT,
    notes TEXT
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_date DATE,
    contribution_score INT,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_documents (
    document_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    file_name VARCHAR(255),
    file_type VARCHAR(50),
    upload_date TIMESTAMP,
    file_size_kb INT,
    storage_path TEXT,
    uploaded_by INT REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    task_description TEXT,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_cost NUMERIC(12, 2),
    actual_cost NUMERIC(12, 2),
    severity_level VARCHAR(20)
);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_floor INT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE project_documents ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_documents ADD COLUMN checksum_value VARCHAR(64);
ALTER TABLE project_documents ADD COLUMN is_archived BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN priority_score INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_admin;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
INSERT INTO employees (employee_id, first_name, last_name, email) VALUES (1, 'System', 'Admin', 'admin@company.com');
INSERT INTO employees (employee_id, first_name, last_name, email) VALUES (2, 'Jane', 'Doe', 'jane.doe@company.com');
INSERT INTO departments (dept_id, dept_name, manager_id) VALUES (10, 'IT', 1);
INSERT INTO projects (project_id, project_name, dept_id) VALUES (100, 'Cloud Migration', 10);
INSERT INTO project_members (member_id, project_id, employee_id) VALUES (1000, 100, 2);
INSERT INTO project_documents (document_id, project_id, file_name) VALUES (500, 100, 'architecture.pdf');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (900, 100, 'Setup Server');
UPDATE employees SET job_title = 'Director' WHERE employee_id = 1;
UPDATE departments SET location = 'Building A' WHERE dept_id = 10;
UPDATE projects SET status = 'In Progress' WHERE project_id = 100;
UPDATE project_members SET role = 'Lead Architect' WHERE member_id = 1000;
UPDATE project_documents SET file_size_kb = 1024 WHERE document_id = 500;
UPDATE project_tasks SET severity_level = 'High' WHERE task_id = 900;