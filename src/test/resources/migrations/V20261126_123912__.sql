DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    location VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address TEXT,
    date_of_birth DATE,
    employment_status VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority INTEGER,
    description TEXT,
    budget_allocated INTEGER,
    phase VARCHAR(50),
    is_confidential BOOLEAN DEFAULT FALSE,
    risk_level VARCHAR(20)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_in_project VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_per_week INTEGER,
    access_level VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_rating INTEGER,
    category VARCHAR(50),
    notes TEXT,
    created_by_user VARCHAR(100)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT ON project_tasks TO analyst_user;
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_id, dept_name, budget, location, internal_code) VALUES (1, 'Engineering', 500000, 'New York', 'ENG-01');
INSERT INTO departments (dept_id, dept_name, budget, location, internal_code) VALUES (2, 'Marketing', 250000, 'San Francisco', 'MKT-02');
INSERT INTO departments (dept_id, dept_name, budget, location, internal_code) VALUES (3, 'HR', 150000, 'Chicago', 'HR-03');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, 'Software Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-05-22', 92000, 1, 'Senior Engineer');
INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority, budget_allocated) VALUES (1, 'Cloud Migration', '2023-01-01', 102, 'In Progress', 1, 100000);
INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority, budget_allocated) VALUES (2, 'Mobile App', '2023-06-01', 101, 'Planning', 2, 50000);
INSERT INTO project_members (member_id, project_id, emp_id, role_in_project, hours_per_week) VALUES (1, 1, 101, 'Developer', 40);
INSERT INTO project_members (member_id, project_id, emp_id, role_in_project, hours_per_week) VALUES (2, 1, 102, 'Lead', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, difficulty_rating) VALUES (1, 1, 'Setup VPC', 101, '2023-02-01', 20, 3);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, difficulty_rating) VALUES (2, 1, 'Database Migration', 102, '2023-03-01', 40, 5);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_office_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_funded BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN headcount_limit INTEGER;
ALTER TABLE departments ADD COLUMN office_building_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN emergency_exit_route VARCHAR(200);
ALTER TABLE departments ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE project_members ADD COLUMN security_token VARCHAR(255);
ALTER TABLE project_members ADD COLUMN vacation_approval_id INTEGER;
ALTER TABLE project_members ADD COLUMN workspace_desk_id INTEGER;
ALTER TABLE project_members ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE project_members ADD COLUMN software_license_id INTEGER;
ALTER TABLE project_members ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE project_members ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN training_completed_date DATE;
ALTER TABLE project_members ADD COLUMN emergency_contact_priority INTEGER;
ALTER TABLE project_members ADD COLUMN certification_list VARCHAR(500)