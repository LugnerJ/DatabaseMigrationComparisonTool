DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20),
    due_date DATE
);

CREATE TABLE project_members (
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    PRIMARY KEY (proj_id, emp_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 2500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 1000000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice.smith@company.com', '2020-01-15', 1, 95000, 'Software Engineer');
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob.johnson@company.com', '2021-03-22', 1, 88000, 'DevOps Engineer');
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie.davis@company.com', '2019-11-05', 2, 75000, 'Marketing Specialist');
INSERT INTO employees VALUES (104, 'Diana', 'Evans', 'diana.evans@company.com', '2022-06-10', 3, 65000, 'HR Coordinator');

INSERT INTO projects VALUES (1001, 'Migration to Cloud', '2023-01-01', '2023-12-31', 'High');
INSERT INTO projects VALUES (1002, 'New Website Launch', '2023-02-15', '2023-08-30', 'Medium');
INSERT INTO projects VALUES (1003, 'Internal Audit', '2023-04-01', '2023-06-01', 'Low');

INSERT INTO project_tasks VALUES (1, 1001, 'Database Schema Design', 101, 'Done', '2023-02-01');
INSERT INTO project_tasks VALUES (2, 1001, 'Server Provisioning', 102, 'In Progress', '2023-03-01');
INSERT INTO project_tasks VALUES (3, 1002, 'Social Media Campaign', 103, 'Pending', '2023-05-01');
INSERT INTO project_tasks VALUES (4, 1003, 'Employee Records Review', 104, 'In Progress', '2023-05-15');

INSERT INTO project_members VALUES (1001, 101, 'Lead Developer');
INSERT INTO project_members VALUES (1001, 102, 'Infrastructure Lead');
INSERT INTO project_members VALUES (1002, 103, 'Campaign Manager');
INSERT INTO project_members VALUES (1003, 104, 'Lead Auditor');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocated INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN joined_at DATE;
ALTER TABLE project_members ADD COLUMN exit_date DATE;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_taxable BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_consultant BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_members ADD COLUMN assigned_role_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(50);
ALTER TABLE project_members ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_members ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN quarterly_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN billing_method VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archival_status VARCHAR(10);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE project_members ADD COLUMN remote_work_permitted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN feedback_note TEXT;
ALTER TABLE departments ADD COLUMN utility_cost_center VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_key VARCHAR(50);