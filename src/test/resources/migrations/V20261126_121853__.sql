DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS employee_access_audit;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS hr_manager;
DROP ROLE IF EXISTS project_lead;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    cost_center_code VARCHAR(20) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary_grade SMALLINT DEFAULT 1,
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'PLANNING'
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    milestone_name VARCHAR(100) NOT NULL,
    target_date DATE NOT NULL,
    completion_status VARCHAR(20) DEFAULT 'PENDING'
);

CREATE TABLE employee_access_audit (
    audit_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    access_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    action_type VARCHAR(50)
);

CREATE TABLE employee_performance_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE NOT NULL,
    performance_score INTEGER,
    comments TEXT,
    reviewed_by INTEGER REFERENCES employees(emp_id)
);

CREATE ROLE hr_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE project_lead WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT ON projects TO hr_manager;
GRANT SELECT ON project_assignments TO hr_manager;
GRANT SELECT, INSERT ON employee_performance_logs TO hr_manager;

GRANT SELECT ON employees TO project_lead;
GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_lead;

INSERT INTO departments (dept_name, cost_center_code) VALUES ('Engineering', 'ENG-001');
INSERT INTO departments (dept_name, cost_center_code) VALUES ('Human Resources', 'HR-001');
INSERT INTO departments (dept_name, cost_center_code) VALUES ('Sales', 'SAL-001');
INSERT INTO departments (dept_name, cost_center_code) VALUES ('Marketing', 'MKT-001');
INSERT INTO departments (dept_name, cost_center_code) VALUES ('Operations', 'OPS-001');

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary_grade) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', 1, '2020-01-10', 5);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary_grade) VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', 2, '2021-03-15', 4);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary_grade) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 1, '2022-07-22', 3);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary_grade) VALUES ('Diana', 'Evans', 'diana.evans@corp.com', 3, '2019-11-05', 6);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary_grade) VALUES ('Eve', 'Foster', 'eve.foster@corp.com', 4, '2023-02-14', 2);

INSERT INTO projects (proj_name, budget, start_date, status) VALUES ('Cloud Migration', 500000.00, '2024-01-01', 'IN_PROGRESS');
INSERT INTO projects (proj_name, budget, start_date, status) VALUES ('HR System Upgrade', 150000.00, '2024-02-01', 'PLANNING');
INSERT INTO projects (proj_name, budget, start_date, status) VALUES ('Marketing Campaign 2024', 75000.00, '2024-03-01', 'ACTIVE');
INSERT INTO projects (proj_name, budget, start_date, status) VALUES ('Global Sales Expansion', 1200000.00, '2024-04-01', 'PLANNING');
INSERT INTO projects (proj_name, budget, start_date, status) VALUES ('Warehouse Automation', 300000.00, '2024-05-01', 'IN_PROGRESS');

INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (3, 1, 'DevOps Engineer');
INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (2, 2, 'Project Manager');
INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (4, 4, 'Sales Strategist');
INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (5, 3, 'Campaign Lead');

INSERT INTO project_milestones (proj_id, milestone_name, target_date, completion_status) VALUES (1, 'Initial Analysis', '2024-02-01', 'COMPLETED');
INSERT INTO project_milestones (proj_id, milestone_name, target_date, completion_status) VALUES (1, 'Migration Start', '2024-03-01', 'COMPLETED');
INSERT INTO project_milestones (proj_id, milestone_name, target_date, completion_status) VALUES (2, 'Requirement Gathering', '2024-02-15', 'COMPLETED');
INSERT INTO project_milestones (proj_id, milestone_name, target_date, completion_status) VALUES (3, 'Campaign Launch', '2024-04-15', 'PENDING');
INSERT INTO project_milestones (proj_id, milestone_name, target_date, completion_status) VALUES (5, 'Hardware Procurement', '2024-06-01', 'PENDING');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_performance_logs ADD COLUMN review_period_start DATE;
ALTER TABLE employee_performance_logs ADD COLUMN review_period_end DATE;
ALTER TABLE employee_access_audit ADD COLUMN user_agent TEXT;