DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    floor_number SMALLINT,
    building_code VARCHAR(10),
    contact_email VARCHAR(255)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_grade SMALLINT,
    years_experience SMALLINT,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    total_budget NUMERIC(15, 2),
    is_confidential BOOLEAN DEFAULT FALSE,
    project_lead_id INTEGER REFERENCES employees(emp_id),
    priority_level SMALLINT,
    project_phase VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to_id INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    status_code VARCHAR(20),
    complexity_score SMALLINT,
    reviewer_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assignment_start DATE,
    assignment_end DATE,
    allocation_percent NUMERIC(5, 2),
    is_lead BOOLEAN DEFAULT FALSE,
    special_notes TEXT,
    assignment_type VARCHAR(50)
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON projects TO intern_user;
INSERT INTO departments (dept_id, dept_name, office_location, budget_code, floor_number, building_code) VALUES (1, 'Engineering', 'Building A', 1001, 2, 'A1');
INSERT INTO departments (dept_id, dept_name, office_location, budget_code, floor_number, building_code) VALUES (2, 'Marketing', 'Building B', 1002, 1, 'B1');
INSERT INTO employees (emp_id, first_name, last_name, hire_date, dept_id, salary_grade, years_experience, job_title) VALUES (101, 'Alice', 'Smith', '2020-01-15', 1, 5, 10, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, hire_date, dept_id, salary_grade, years_experience, job_title) VALUES (102, 'Bob', 'Jones', '2021-03-22', 1, 3, 4, 'Junior Engineer');
INSERT INTO projects (project_id, project_name, dept_id, start_date, total_budget, project_lead_id, priority_level) VALUES (501, 'Data Warehouse Migration', 1, '2023-06-01', 50000.00, 101, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to_id, due_date, estimated_hours, status_code, complexity_score) VALUES (901, 501, 'Schema Design', 101, '2023-07-01', 40.00, 'IN_PROGRESS', 8);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to_id, due_date, estimated_hours, status_code, complexity_score) VALUES (902, 501, 'Data ETL', 102, '2023-08-01', 80.00, 'PENDING', 5);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assignment_start, allocation_percent, is_lead) VALUES (1001, 501, 101, 'Lead Architect', '2023-06-01', 100.00, TRUE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assignment_start, allocation_percent, is_lead) VALUES (1002, 501, 102, 'Backend Developer', '2023-06-01', 50.00, FALSE);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE departments ADD COLUMN vendor_contact_id INTEGER;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN ssn_masked VARCHAR(15);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(30);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE projects ADD COLUMN sla_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN skill_set_utilized TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_rating SMALLINT;
ALTER TABLE project_assignments ADD COLUMN feedback_comment TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_accrued NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20)