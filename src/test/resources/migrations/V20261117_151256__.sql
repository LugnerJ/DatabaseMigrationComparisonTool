DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    total_budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    description TEXT
);

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT ON project_members TO project_manager;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 'D1');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, 'D2');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 95000.00, 'D1');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (4, 'Diana', 'Prince', 'diana@company.com', '2022-07-19', 88000.00, 'D3');

INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (1, 'Engineering', 'New York', 500000.00, 3);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (2, 'Marketing', 'London', 250000.00, 2);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (3, 'Human Resources', 'Berlin', 150000.00, 4);

INSERT INTO projects (project_id, project_name, start_date, end_date, total_budget, status) VALUES (101, 'Apollo', '2023-01-01', '2023-12-31', 100000.00, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, total_budget, status) VALUES (102, 'Zeus', '2023-06-01', '2024-06-01', 250000.00, 'Planning');

INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (1, 101, 1, 'Lead Developer');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (2, 101, 2, 'Designer');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (3, 102, 3, 'Project Manager');

INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, due_date, description) VALUES (1001, 101, 'Database Schema Design', 1, 1, '2023-02-01', 'Design core tables');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, due_date, description) VALUES (1002, 101, 'API Documentation', 2, 2, '2023-03-01', 'Write swagger specs');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, due_date, description) VALUES (1003, 102, 'Market Research', 1, 4, '2023-07-01', 'Analyze competitor data');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN tech_stack VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN milestone VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(50);
ALTER TABLE departments ADD COLUMN website VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_score NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN creation_date DATE;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE departments ADD COLUMN hr_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN license_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE departments ADD COLUMN security_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE projects ADD COLUMN closure_reason TEXT;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_points INTEGER;
ALTER TABLE departments ADD COLUMN project_count INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_end VARCHAR(10);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN ice_breaker_question TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN quality_score NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN desk_count INTEGER;
ALTER TABLE projects ADD COLUMN q1_goal VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_system VARCHAR(50);
ALTER TABLE projects ADD COLUMN q2_goal VARCHAR(255);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN q3_goal VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN janitor_id INTEGER;
ALTER TABLE projects ADD COLUMN q4_goal VARCHAR(255);
ALTER TABLE employees ADD COLUMN work_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50)