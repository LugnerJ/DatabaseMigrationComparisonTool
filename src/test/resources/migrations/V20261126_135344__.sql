DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(20),
    emergency_contact VARCHAR(255)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    priority_level INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    completed_at TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    category VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    role_description TEXT,
    allocated_percentage INTEGER,
    internal_billing_code VARCHAR(50)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    affected_table VARCHAR(50),
    record_id INTEGER,
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app_user;
GRANT SELECT, INSERT ON audit_logs TO service_app_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON tasks TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

INSERT INTO departments (dept_name, dept_code, manager_name) VALUES ('Engineering', 'ENG', 'Alice Smith');
INSERT INTO departments (dept_name, dept_code, manager_name) VALUES ('Human Resources', 'HR', 'Bob Jones');
INSERT INTO departments (dept_name, dept_code, manager_name) VALUES ('Marketing', 'MKT', 'Charlie Brown');

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Mike', 'Brown', 'mike.brown@corp.com', '2019-11-10', 2);

INSERT INTO tasks (emp_id, task_description, priority_level, status) VALUES (1, 'Migrate database', 5, 'IN_PROGRESS');
INSERT INTO tasks (emp_id, task_description, priority_level, status) VALUES (2, 'Review architecture', 4, 'TODO');
INSERT INTO tasks (emp_id, task_description, priority_level, status) VALUES (3, 'Payroll update', 3, 'DONE');

INSERT INTO project_assignments (emp_id, project_name, role_description, allocated_percentage) VALUES (1, 'Cloud Migration', 'Lead Engineer', 100);
INSERT INTO project_assignments (emp_id, project_name, role_description, allocated_percentage) VALUES (2, 'System Audit', 'Consultant', 50);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN git_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN avatar_url VARCHAR(1000);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN anniversary DATE;
ALTER TABLE employees ADD COLUMN is_mentor BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_public BOOLEAN;
ALTER TABLE departments ADD COLUMN department_website VARCHAR(500);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE departments ADD COLUMN current_headcount INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN has_sub_departments BOOLEAN;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN git_branch_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN request_path VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN success_status BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN error_message TEXT;