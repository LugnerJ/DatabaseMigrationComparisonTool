DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS report_viewer;

CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) DEFAULT 'HQ',
    budget_limit NUMERIC(15, 2) DEFAULT 0.00,
    established_date DATE DEFAULT CURRENT_DATE,
    manager_id INTEGER
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status_code VARCHAR(20) DEFAULT 'PLANNED'
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(200),
    hours_allocated INTEGER DEFAULT 40,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE NOT NULL,
    rating INTEGER DEFAULT 3,
    comments TEXT,
    reviewer_name VARCHAR(100)
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(100),
    quantity_available INTEGER DEFAULT 0,
    last_audit_date DATE
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(150),
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date DATE
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, project_assignments, employee_performance, department_resources, project_milestones TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE project_milestones ADD COLUMN priority_rank INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);

INSERT INTO departments (dept_name, location_code, budget_limit, internal_code) VALUES ('Engineering', 'BLDG_A', 500000.00, 'ENG_01');
INSERT INTO departments (dept_name, location_code, budget_limit, internal_code) VALUES ('Sales', 'BLDG_B', 250000.00, 'SAL_01');
INSERT INTO departments (dept_name, location_code, budget_limit, internal_code) VALUES ('Human Resources', 'BLDG_A', 150000.00, 'HR_01');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', '2019-11-05', 60000, 2);

INSERT INTO projects (project_name, priority_level, status_code) VALUES ('Cloud Migration', 1, 'IN_PROGRESS');
INSERT INTO projects (project_name, priority_level, status_code) VALUES ('Database Upgrade', 2, 'NOT_STARTED');

INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 40);
INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated) VALUES (2, 1, 'Developer', 40);

INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_name) VALUES (1, '2023-06-01', 5, 'Exceptional performance', 'Manager A');
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_name) VALUES (2, '2023-06-01', 4, 'Very good contribution', 'Manager A');

INSERT INTO department_resources (dept_id, resource_name, quantity_available, last_audit_date) VALUES (1, 'Development Servers', 10, '2023-01-10');
INSERT INTO department_resources (dept_id, resource_name, quantity_available, last_audit_date) VALUES (1, 'Workstations', 50, '2023-01-10');

INSERT INTO project_milestones (project_id, milestone_name, target_date, is_completed) VALUES (1, 'Infrastructure Setup', '2023-08-01', TRUE);
INSERT INTO project_milestones (project_id, milestone_name, target_date, is_completed) VALUES (1, 'Data Migration', '2023-10-01', FALSE);

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN head_office_id INTEGER;
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN start_assignment_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE employee_performance ADD COLUMN hr_approval_status VARCHAR(20) DEFAULT 'PENDING';