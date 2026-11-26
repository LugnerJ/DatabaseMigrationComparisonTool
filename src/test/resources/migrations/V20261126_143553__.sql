DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS access_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employee_details(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(200),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    deadline TIMESTAMP
);

CREATE TABLE access_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    access_time TIMESTAMP,
    action_type VARCHAR(50),
    ip_address VARCHAR(45)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_details TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON access_logs TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employee_details TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Finance', 'Building D', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Sales', 'Building E', 300000.00, CURRENT_TIMESTAMP);

INSERT INTO employee_details VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, TRUE);
INSERT INTO employee_details VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000, TRUE);
INSERT INTO employee_details VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-06-10', 70000, TRUE);
INSERT INTO employee_details VALUES (104, 'Diana', 'Prince', 'diana@company.com', 3, '2022-11-05', 65000, TRUE);
INSERT INTO employee_details VALUES (105, 'Edward', 'Norton', 'edward@company.com', 4, '2023-01-20', 75000, TRUE);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 101, 'Active');
INSERT INTO projects VALUES (2, 'Mobile App Dev', '2024-02-01', '2024-08-01', 102, 'Planning');
INSERT INTO projects VALUES (3, 'Annual Audit', '2024-03-01', '2024-05-01', 105, 'In Progress');

INSERT INTO project_members VALUES (1, 1, 101, 'Lead', '2024-01-01');
INSERT INTO project_members VALUES (2, 1, 102, 'Developer', '2024-01-10');
INSERT INTO project_members VALUES (3, 2, 102, 'Manager', '2024-02-01');
INSERT INTO project_members VALUES (4, 3, 105, 'Auditor', '2024-03-01');

INSERT INTO project_tasks VALUES (1, 1, 'Setup AWS', 1, 101, '2024-02-01 09:00:00');
INSERT INTO project_tasks VALUES (2, 1, 'Database Schema', 2, 102, '2024-03-01 17:00:00');
INSERT INTO project_tasks VALUES (3, 2, 'Wireframes', 1, 102, '2024-03-15 12:00:00');

INSERT INTO access_logs (emp_id, access_time, action_type, ip_address) VALUES (101, CURRENT_TIMESTAMP, 'LOGIN', '192.168.1.1');
INSERT INTO access_logs (emp_id, access_time, action_type, ip_address) VALUES (102, CURRENT_TIMESTAMP, 'LOGIN', '192.168.1.2');
INSERT INTO access_logs (emp_id, access_time, action_type, ip_address) VALUES (103, CURRENT_TIMESTAMP, 'LOGIN', '192.168.1.3');

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN risk_factor NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE access_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE access_logs ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN;
ALTER TABLE employee_details ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE access_logs ADD COLUMN device_type VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_id INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_tasks_count INTEGER;
ALTER TABLE access_logs ADD COLUMN error_code INTEGER;
ALTER TABLE employee_details ADD COLUMN remote_work_eligible BOOLEAN;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE access_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE access_logs ADD COLUMN response_time_ms INTEGER;
ALTER TABLE employee_details ADD COLUMN workspace_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE access_logs ADD COLUMN is_vpn BOOLEAN;
ALTER TABLE employee_details ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE departments ADD COLUMN environmental_impact_rating VARCHAR(10);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE access_logs ADD COLUMN geo_location VARCHAR(100)