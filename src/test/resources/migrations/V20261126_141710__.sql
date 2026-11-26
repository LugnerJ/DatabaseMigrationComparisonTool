DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS application_user_01;
DROP USER IF EXISTS application_user_02;
CREATE USER application_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER,
    department_ref_id INTEGER REFERENCES departments(dept_id),
    status_code VARCHAR(50),
    description TEXT
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_date DATE,
    role_description TEXT,
    hours_allocated INTEGER,
    performance_score INTEGER
);
INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 85000.00, 1, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', '2021-03-22', 72000.00, 1, 'Junior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@corp.com', '2019-11-10', 68000.00, 2, 'Coordinator');
INSERT INTO projects (project_id, project_name, start_date, priority_level, department_ref_id, status_code) VALUES (5001, 'Cloud Migration', '2023-01-01', 1, 1, 'IN_PROGRESS');
INSERT INTO projects (project_id, project_name, start_date, priority_level, department_ref_id, status_code) VALUES (5002, 'Q4 Campaign', '2023-09-01', 2, 2, 'PLANNED');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, assigned_date, hours_allocated) VALUES (9001, 5001, 101, '2023-01-05', 40);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, assigned_date, hours_allocated) VALUES (9002, 5001, 102, '2023-01-05', 20);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, assigned_date, hours_allocated) VALUES (9003, 5002, 103, '2023-09-10', 30);
GRANT SELECT ON departments TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user_01;
GRANT SELECT ON projects TO application_user_01;
GRANT SELECT ON project_assignments TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user_02;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user_02;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_anniversary DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE projects ADD COLUMN architecture_document_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN security_level_code INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE projects ADD COLUMN documentation_path TEXT;
ALTER TABLE projects ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN framework_used VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN conference_room_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN fleet_manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN primary_operating_system VARCHAR(50);
ALTER TABLE departments ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN support_hours_start TIME;
ALTER TABLE departments ADD COLUMN support_hours_end TIME;
ALTER TABLE project_assignments ADD COLUMN milestone_reached BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN external_contributor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_key_identifier VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN log_entry_id UUID;
ALTER TABLE project_assignments ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_hours NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP;