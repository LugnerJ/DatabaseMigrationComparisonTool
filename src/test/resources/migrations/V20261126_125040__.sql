DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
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
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    total_estimated_hours INTEGER,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    join_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority VARCHAR(10),
    estimated_cost INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 80000, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-07-10', 2, 70000, 'Analyst');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, total_estimated_hours, priority_level) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1200, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, total_estimated_hours, priority_level) VALUES (5002, 'Brand Refresh', '2023-05-01', '2023-08-30', 'Planning', 400, 2);

INSERT INTO project_members (member_id, project_id, emp_id, role_assigned, join_date) VALUES (1, 5001, 101, 'Manager', '2023-01-01');
INSERT INTO project_members (member_id, project_id, emp_id, role_assigned, join_date) VALUES (2, 5001, 102, 'Developer', '2023-01-15');
INSERT INTO project_members (member_id, project_id, emp_id, role_assigned, join_date) VALUES (3, 5002, 103, 'Analyst', '2023-05-01');

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, priority, estimated_cost) VALUES (9001, 5001, 'Setup CI/CD pipeline', 102, '2023-02-15', TRUE, 'High', 500);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, priority, estimated_cost) VALUES (9002, 5001, 'Database Schema update', 101, '2023-03-01', FALSE, 'High', 1200);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, priority, estimated_cost) VALUES (9003, 5002, 'Design new logo', 103, '2023-06-01', FALSE, 'Medium', 300);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN description_text TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN annual_audit_due DATE;
ALTER TABLE project_members ADD COLUMN is_active_role BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_building_number INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN internal_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN department_transfer_date DATE;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE project_members ADD COLUMN project_specific_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE departments ADD COLUMN is_international BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN weekly_availability_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE departments ADD COLUMN internal_extension_number INTEGER;
ALTER TABLE project_members ADD COLUMN manager_approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_system_account_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_access_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN partner_vendor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN maintenance_schedule_interval VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_infrastructure_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN compliance_officer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_members ADD COLUMN working_timezone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_log_path VARCHAR(255)