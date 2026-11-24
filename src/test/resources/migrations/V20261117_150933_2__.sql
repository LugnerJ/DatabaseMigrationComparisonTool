DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_read_user;
DROP USER IF EXISTS app_write_user;

CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(100),
    office_location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    last_audit_date DATE,
    description TEXT
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    manager_id INTEGER,
    phone_number VARCHAR(20),
    ssn_hash VARCHAR(64),
    birth_date DATE,
    gender VARCHAR(10),
    address VARCHAR(500)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    lead_manager_id INTEGER REFERENCES employee_details(emp_id),
    priority_level INTEGER,
    tags VARCHAR(255),
    documentation_link TEXT,
    is_confidential BOOLEAN DEFAULT FALSE,
    milestone_count INTEGER,
    total_hours_estimated INTEGER,
    client_name VARCHAR(255)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_in_project VARCHAR(100),
    assigned_date DATE,
    hours_allocated INTEGER,
    access_level VARCHAR(20),
    is_active BOOLEAN,
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    task_name VARCHAR(255),
    due_date DATE,
    completion_percentage INTEGER,
    priority VARCHAR(20),
    status VARCHAR(50),
    description TEXT,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_write_user;

INSERT INTO departments (dept_id, dept_name, dept_code, budget, office_location) VALUES (1, 'Engineering', 'ENG', 500000.00, 'Building A');
INSERT INTO departments (dept_id, dept_name, dept_code, budget, office_location) VALUES (2, 'Marketing', 'MKT', 250000.00, 'Building B');

INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000.00, 'Senior Engineer');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-22', 92000.00, 'Lead Architect');

INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status, lead_manager_id) VALUES (5001, 'Alpha Migration', '2023-01-01', '2024-01-01', 100000.00, 'IN_PROGRESS', 102);

INSERT INTO project_members (member_id, project_id, emp_id, role_in_project, assigned_date, access_level) VALUES (1, 5001, 101, 'Developer', '2023-01-02', 'READ_WRITE');

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, due_date, completion_percentage, status) VALUES (9001, 5001, 101, 'Database Schema Design', '2023-02-01', 100, 'COMPLETED');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, due_date, completion_percentage, status) VALUES (9002, 5001, 101, 'API Implementation', '2023-03-01', 50, 'IN_PROGRESS');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_members ADD COLUMN remote_access_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

INSERT INTO departments (dept_id, dept_name, dept_code, budget, office_location, internal_code) VALUES (3, 'HR', 'HR', 100000.00, 'Building C', 'HR-001');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', 3, 65000.00, 'HR Manager');
INSERT INTO projects (project_id, project_name, status, priority_level, region) VALUES (5002, 'Internal Payroll', 'PLANNED', 1, 'North America');
INSERT INTO project_tasks (task_id, project_id, task_name, status, estimated_hours) VALUES (9003, 5002, 'Payroll Audit', 'TODO', 40);

UPDATE projects SET budget_allocated = budget_allocated * 1.10 WHERE status = 'IN_PROGRESS';
UPDATE employee_details SET salary = salary * 1.05 WHERE job_title LIKE '%Engineer%';
UPDATE project_tasks SET completion_percentage = 100 WHERE status = 'COMPLETED' AND completion_percentage < 100;

ALTER TABLE employee_details ADD COLUMN full_name_index VARCHAR(200);
ALTER TABLE projects ADD COLUMN external_id UUID;
ALTER TABLE departments ADD COLUMN legacy_system_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_members ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN kpi_target_percentage INTEGER;
ALTER TABLE employee_details ADD COLUMN workspace_number INTEGER;
ALTER TABLE departments ADD COLUMN division_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN total_risk_score INTEGER;

INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (4, 'Sales', 'SLS');
INSERT INTO employee_details (emp_id, first_name, last_name, dept_id) VALUES (104, 'Charlie', 'Davis', 4);
INSERT INTO projects (project_id, project_name, region) VALUES (5003, 'Q4 Sales Growth', 'Global');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (9004, 5003, 'Target Identification');

ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE projects ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blockers_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE employee_details ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_representative VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN;
ALTER TABLE project_members ADD COLUMN project_mentor_id INTEGER;

COMMIT;