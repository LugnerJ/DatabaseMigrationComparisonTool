DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    department_code CHAR(5),
    is_active BOOLEAN DEFAULT TRUE,
    office_floor INTEGER,
    building_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    years_of_service INTEGER,
    bonus_percentage REAL,
    is_remote BOOLEAN DEFAULT FALSE,
    emergency_contact VARCHAR(100),
    phone_number VARCHAR(20),
    office_desk_id VARCHAR(10)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    client_name VARCHAR(100),
    total_budget NUMERIC(15, 2),
    priority_level INTEGER,
    description TEXT,
    owner_id INTEGER REFERENCES employees(emp_id),
    is_confidential BOOLEAN DEFAULT FALSE,
    target_market VARCHAR(50),
    expected_roi REAL
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours REAL,
    actual_hours REAL,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    task_type VARCHAR(50),
    notes TEXT,
    verification_code VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    start_date DATE,
    end_date DATE,
    allocation_percentage REAL,
    is_billable BOOLEAN DEFAULT TRUE,
    access_level INTEGER,
    assignment_notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

GRANT manager_role TO app_user;

ALTER TABLE departments ADD COLUMN internal_memo TEXT;
ALTER TABLE departments ADD COLUMN audit_timestamp TIMESTAMP;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN last_audit_by VARCHAR(50);

ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);

ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN release_date DATE;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN time_off_days REAL;
ALTER TABLE project_assignments ADD COLUMN override_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN manager_approval_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN reporting_period VARCHAR(10);

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@example.com', '2020-01-01', 1);
INSERT INTO projects (project_id, project_name, status, owner_id) VALUES (1, 'Database Migration', 'In Progress', 101);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to) VALUES (5001, 1, 'Refactor Queries', 101);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (1001, 1, 101, 'Lead Developer');