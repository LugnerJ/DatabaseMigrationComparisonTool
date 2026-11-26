DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS skills;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(20),
    years_experience INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE skills (
    skill_id INTEGER PRIMARY KEY,
    skill_name VARCHAR(50) UNIQUE,
    category VARCHAR(50)
);

CREATE TABLE employee_skills (
    emp_id INTEGER REFERENCES employees(emp_id),
    skill_id INTEGER REFERENCES skills(skill_id),
    proficiency_level INTEGER,
    certification_date DATE,
    PRIMARY KEY (emp_id, skill_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    affected_row_id INTEGER,
    executed_by VARCHAR(50),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON skills TO reporting_user;
GRANT SELECT ON employee_skills TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

GRANT SELECT, INSERT, UPDATE ON departments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employees TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON skills TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employee_skills TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO analyst_user;
GRANT SELECT, INSERT ON audit_logs TO analyst_user;

INSERT INTO departments (dept_id, dept_name, budget, location, manager_name) VALUES (1, 'Engineering', 500000.00, 'Building A', 'Alice Smith');
INSERT INTO departments (dept_id, dept_name, budget, location, manager_name) VALUES (2, 'Marketing', 250000.00, 'Building B', 'Bob Jones');
INSERT INTO departments (dept_id, dept_name, budget, location, manager_name) VALUES (3, 'HR', 150000.00, 'Building C', 'Charlie Brown');

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status, years_experience, job_title) VALUES (101, 1, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000.00, 'Active', 5, 'Senior Developer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status, years_experience, job_title) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 92000.00, 'Active', 6, 'Lead Developer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status, years_experience, job_title) VALUES (103, 2, 'Mike', 'Brown', 'mike.brown@example.com', '2019-07-10', 70000.00, 'Active', 4, 'Designer');

INSERT INTO skills (skill_id, skill_name, category) VALUES (1, 'SQL', 'Technical');
INSERT INTO skills (skill_id, skill_name, category) VALUES (2, 'Java', 'Technical');
INSERT INTO skills (skill_id, skill_name, category) VALUES (3, 'Project Management', 'Soft Skill');

INSERT INTO employee_skills (emp_id, skill_id, proficiency_level, certification_date) VALUES (101, 1, 5, '2020-02-01');
INSERT INTO employee_skills (emp_id, skill_id, proficiency_level, certification_date) VALUES (102, 2, 4, '2021-05-15');
INSERT INTO employee_skills (emp_id, skill_id, proficiency_level, certification_date) VALUES (103, 3, 3, '2019-12-20');

INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role_description, hours_allocated) VALUES (1, 101, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Lead Architect', 1000);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role_description, hours_allocated) VALUES (2, 102, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Backend Developer', 800);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role_description, hours_allocated) VALUES (3, 103, 'Brand Refresh', '2023-06-01', '2024-06-01', 'Graphic Designer', 500);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE skills ADD COLUMN complexity_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE skills ADD COLUMN is_deprecated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN source_ip VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE skills ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE departments ADD COLUMN legacy_system_id INTEGER;
ALTER TABLE employees ADD COLUMN badge_number INTEGER;
ALTER TABLE skills ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE audit_logs ADD COLUMN app_version VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE skills ADD COLUMN required_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE skills ADD COLUMN certification_authority VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE skills ADD COLUMN training_link TEXT;
ALTER TABLE project_assignments ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN raw_payload TEXT;
ALTER TABLE departments ADD COLUMN maintenance_window_start TIME;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE skills ADD COLUMN documentation_url TEXT;
ALTER TABLE project_assignments ADD COLUMN internal_revenue_account VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN server_node_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE skills ADD COLUMN sunset_date DATE;
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE skills ADD COLUMN is_mandatory BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN overhead_cost NUMERIC(10, 2);
ALTER TABLE audit_logs ADD COLUMN system_event_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE skills ADD COLUMN alias_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN stage_name VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN execution_environment VARCHAR(20)