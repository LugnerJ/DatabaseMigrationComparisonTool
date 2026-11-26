DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    owner_id INTEGER REFERENCES employees(emp_id),
    total_estimated_hours INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    note TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed, note) ON project_tasks TO developer_user;

ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN max_employee_count INTEGER;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);

ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN kpi_threshold NUMERIC(10, 2);

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE, 101, 'ENG-01', 'AUD-001', 'ADMIN', 'US-WEST', 100);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 250000.00, CURRENT_TIMESTAMP, TRUE, 201, 'DES-01', 'AUD-002', 'ADMIN', 'US-EAST', 50);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 95000, 'Senior Engineer', '555-0101', 'Jane Doe', '555-0102', 5, FALSE, 'WS-101');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 85000, 'Developer', '555-0103', 'Bob Smith', '555-0104', 3, TRUE, 'WS-102');
INSERT INTO employees VALUES (201, 'Alice', 'Brown', 'alice.b@corp.com', 2, '2019-11-05', 75000, 'UI Designer', '555-0105', 'Charlie Brown', '555-0106', 2, TRUE, 'WS-201');

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1, 101, 1000, 1, 'INFRA', 'External', 'Migrate to AWS', 2, 0.95);
INSERT INTO projects VALUES (2, 'UI Revamp', '2023-06-01', '2023-09-01', 'PLANNED', 2, 201, 500, 1, 'DESIGN', 'Internal', 'Rebuild landing page', 1, 0.80);

INSERT INTO project_tasks VALUES (1001, 1, 'Setup VPC', 101, '2023-02-01', FALSE, 5, 'Requires VPN access', 40, 0, 'INFRA', 'HIGH', NULL, 'PENDING');
INSERT INTO project_tasks VALUES (1002, 1, 'Migrate DB', 102, '2023-03-01', FALSE, 8, 'Data integrity is key', 120, 0, 'DATABASE', 'CRITICAL', 1001, 'REVIEW');
INSERT INTO project_tasks VALUES (2001, 2, 'Draft Mockups', 201, '2023-06-15', FALSE, 3, 'Use Figma templates', 20, 0, 'DESIGN', 'MEDIUM', NULL, 'PENDING');