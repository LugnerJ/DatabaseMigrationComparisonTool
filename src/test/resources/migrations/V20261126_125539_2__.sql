DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_modified TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    deadline DATE,
    status VARCHAR(20),
    owner_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT, INSERT ON projects TO manager_role;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Chicago', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Austin', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Operations', 'Seattle', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) 
VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000, 1, 'Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) 
VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2019-03-22', 95000, 1, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) 
VALUES ('Alice', 'Johnson', 'alice.j@company.com', '2021-06-10', 70000, 2, 'Coordinator');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) 
VALUES ('Bob', 'Williams', 'bob.w@company.com', '2018-11-05', 110000, 3, 'Accountant');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) 
VALUES ('Charlie', 'Brown', 'charlie.b@company.com', '2022-02-14', 60000, 4, 'Recruiter');

INSERT INTO projects (project_name, start_date, deadline, status, owner_id, priority_level) 
VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 2, 1);
INSERT INTO projects (project_name, start_date, deadline, status, owner_id, priority_level) 
VALUES ('Q4 Marketing Campaign', '2023-09-01', '2023-12-01', 'Planned', 3, 2);
INSERT INTO projects (project_name, start_date, deadline, status, owner_id, priority_level) 
VALUES ('Annual Audit', '2023-10-01', '2023-11-30', 'Not Started', 4, 3);

INSERT INTO project_tasks (project_id, task_name, estimated_hours, assigned_to, is_completed) 
VALUES (1, 'Setup AWS environment', 40, 1, TRUE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, assigned_to, is_completed) 
VALUES (1, 'Migrate Databases', 80, 2, FALSE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, assigned_to, is_completed) 
VALUES (2, 'Design Ad Creatives', 20, 3, FALSE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, assigned_to, is_completed) 
VALUES (3, 'Collect Expense Reports', 30, 4, FALSE);

INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Developer', 160);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (1, 2, 'Architect', 80);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (2, 3, 'Project Coordinator', 40);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (3, 4, 'Financial Lead', 60);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE departments ADD COLUMN equipment_count INTEGER;
ALTER TABLE projects ADD COLUMN goal_statement TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE project_assignments ADD COLUMN review_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN internal_extension INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee TEXT;
ALTER TABLE project_tasks ADD COLUMN work_order_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN home_country VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN time_spent_actual INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN ventilation_zone VARCHAR(10);
ALTER TABLE projects ADD COLUMN quality_assurance_team TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);