DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    email_address VARCHAR(255),
    phone_number VARCHAR(20),
    job_title VARCHAR(100),
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_dept_id INTEGER REFERENCES departments(dept_id),
    is_completed BOOLEAN DEFAULT FALSE,
    project_budget NUMERIC(18, 2),
    client_name VARCHAR(150),
    region_code VARCHAR(5)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_emp_id INTEGER REFERENCES employee_details(emp_id),
    due_date DATE,
    status_code VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description VARCHAR(100),
    start_time TIMESTAMP,
    end_time TIMESTAMP,
    hourly_rate INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    db_user VARCHAR(100),
    details TEXT
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'US-WEST', 500000.00, TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'US-EAST', 150000.00, TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Sales', 'EMEA', 300000.00, TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Operations', 'APAC', 250000.00, TRUE, CURRENT_TIMESTAMP);

INSERT INTO employee_details VALUES (101, 'Alice', 'Smith', 1, '2020-01-15', 95000, 'alice@company.com', '555-0101', 'Lead Engineer', NULL);
INSERT INTO employee_details VALUES (102, 'Bob', 'Jones', 1, '2021-03-22', 80000, 'bob@company.com', '555-0102', 'Developer', 101);
INSERT INTO employee_details VALUES (103, 'Charlie', 'Brown', 2, '2019-11-05', 70000, 'charlie@company.com', '555-0103', 'Recruiter', NULL);

INSERT INTO projects VALUES (501, 'Cloud Migration', '2024-01-01', '2024-12-31', 1, 1, FALSE, 100000.00, 'GlobalCorp', 'US');
INSERT INTO projects VALUES (502, 'ERP Implementation', '2024-02-01', '2024-06-30', 2, 4, FALSE, 75000.00, 'LocalGov', 'APAC');

INSERT INTO project_tasks VALUES (1001, 501, 'Setup Virtual Private Cloud', 40, 35, 101, '2024-02-15', 'COMPLETED');
INSERT INTO project_tasks VALUES (1002, 501, 'Data Migration Scripts', 80, 0, 102, '2024-04-01', 'IN_PROGRESS');

INSERT INTO project_assignments VALUES (9001, 501, 101, 'Technical Lead', '2024-01-01 09:00:00', NULL, 120);
INSERT INTO project_assignments VALUES (9002, 501, 102, 'Junior Dev', '2024-01-01 09:00:00', NULL, 80);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN home_address TEXT;
ALTER TABLE employee_details ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN methodology_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN internal_billing_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_level_required INTEGER;
ALTER TABLE project_assignments ADD COLUMN equipment_issued BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN reporting_line_manager VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;