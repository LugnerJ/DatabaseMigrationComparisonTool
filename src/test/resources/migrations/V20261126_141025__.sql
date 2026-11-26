DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS hr_clerk;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_clerk WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE department_staff (
    assignment_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    start_date DATE,
    end_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    priority_level INTEGER,
    start_date DATE,
    deadline DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    description TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    contribution_percentage REAL,
    assignment_date DATE
);
GRANT SELECT, INSERT, UPDATE ON departments TO hr_clerk;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_clerk;
GRANT SELECT, INSERT, UPDATE ON department_staff TO hr_clerk;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
INSERT INTO departments (name, office_location, budget_code) VALUES ('Engineering', 'Building A', 'ENG-001');
INSERT INTO departments (name, office_location, budget_code) VALUES ('Human Resources', 'Building B', 'HR-001');
INSERT INTO departments (name, office_location, budget_code) VALUES ('Sales', 'Building C', 'SLS-001');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 'Software Engineer', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 92000, 'HR Manager', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', '2021-03-10', 75000, 'Sales Rep', 3);
INSERT INTO projects (project_name, priority_level, start_date, deadline, manager_id, description) VALUES ('Website Redesign', 1, '2023-01-01', '2023-12-31', 1, 'Overhaul the corporate landing page');
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours, actual_hours, assigned_to) VALUES (1, 'UI Design', 'Completed', 40, 45, 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours, actual_hours, assigned_to) VALUES (1, 'Backend API', 'In Progress', 100, 30, 1);
INSERT INTO project_assignments (project_id, employee_id, contribution_percentage, assignment_date) VALUES (1, 1, 100.0, '2023-01-02');
INSERT INTO department_staff (department_id, employee_id, role_description, start_date) VALUES (1, 1, 'Lead Developer', '2020-01-15');
INSERT INTO department_staff (department_id, employee_id, role_description, start_date) VALUES (2, 2, 'Head of HR', '2019-05-20');
INSERT INTO department_staff (department_id, employee_id, role_description, start_date) VALUES (3, 3, 'Senior Sales Rep', '2021-03-10');
INSERT INTO departments (name, office_location, budget_code) SELECT name || '_COPY', office_location, budget_code FROM departments;
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Alice', 'Brown', 'alice.b@corp.com', '2022-06-01', 60000, 'Intern', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', '2022-07-01', 62000, 'Intern', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Eve', 'Wilson', 'eve.w@corp.com', '2022-08-01', 58000, 'Admin', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Frank', 'Miller', 'frank.m@corp.com', '2022-09-01', 65000, 'Consultant', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Grace', 'Taylor', 'grace.t@corp.com', '2022-10-01', 70000, 'Analyst', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Hank', 'Anderson', 'hank.a@corp.com', '2022-11-01', 72000, 'Analyst', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Ivy', 'Thomas', 'ivy.t@corp.com', '2022-12-01', 71000, 'Analyst', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Jack', 'Jackson', 'jack.j@corp.com', '2023-01-01', 69000, 'Clerk', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Kelly', 'White', 'kelly.w@corp.com', '2023-02-01', 68000, 'Clerk', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Leo', 'Harris', 'leo.h@corp.com', '2023-03-01', 67000, 'Clerk', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Mia', 'Martin', 'mia.m@corp.com', '2023-04-01', 66000, 'Clerk', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Noah', 'Thompson', 'noah.t@corp.com', '2023-05-01', 65000, 'Clerk', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Olivia', 'Garcia', 'olivia.g@corp.com', '2023-06-01', 64000, 'Clerk', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Paul', 'Martinez', 'paul.m@corp.com', '2023-07-01', 63000, 'Clerk', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Quinn', 'Robinson', 'quinn.r@corp.com', '2023-08-01', 62000, 'Clerk', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Ryan', 'Clark', 'ryan.c@corp.com', '2023-09-01', 61000, 'Clerk', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Sara', 'Lewis', 'sara.l@corp.com', '2023-10-01', 60000, 'Clerk', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Tom', 'Lee', 'tom.l@corp.com', '2023-11-01', 59000, 'Clerk', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Uma', 'Walker', 'uma.w@corp.com', '2023-12-01', 58000, 'Clerk', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, department_id) VALUES ('Victor', 'Hall', 'victor.h@corp.com', '2024-01-01', 57000, 'Clerk', 3);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_pct REAL;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN role_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE department_staff ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN deadline_extension DATE;
ALTER TABLE department_staff ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN external_id UUID;
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE department_staff ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN privacy_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE department_staff ADD COLUMN review_cycle_months INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE department_staff ADD COLUMN training_requirements TEXT;
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN prerequisite_task_id INTEGER;
ALTER TABLE department_staff ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN environmental_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN military_service BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_tested BOOLEAN DEFAULT FALSE;
ALTER TABLE department_staff ADD COLUMN parking_permit_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE department_staff ADD COLUMN laptop_asset_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN archivation_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE department_staff ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC;
ALTER TABLE project_tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE department_staff ADD COLUMN emergency_access_level INTEGER;
ALTER TABLE departments ADD COLUMN safety_protocol_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN vendor_contact_info VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN resource_allocation_id INTEGER;
ALTER TABLE department_staff ADD COLUMN security_clearance_level VARCHAR(20)