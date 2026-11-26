DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority INTEGER
);

CREATE TABLE project_details (
    detail_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    notes TEXT,
    risk_level VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(250),
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO staff_user;
GRANT SELECT, INSERT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT ON project_tasks TO staff_user;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'HR', 'Building C', 150000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (5, 'Support', 'Building E', 100000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2020-02-20', 82000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', '2021-03-10', 65000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (104, 3, 'David', 'Davis', 'david@company.com', '2019-05-12', 70000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (105, 4, 'Eve', 'Evans', 'eve@company.com', '2022-06-01', 75000.00);

INSERT INTO projects (project_id, name, start_date, end_date, priority) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_id, name, start_date, end_date, priority) VALUES (2, 'Market Analysis', '2023-02-01', '2023-06-30', 2);
INSERT INTO projects (project_id, name, start_date, end_date, priority) VALUES (3, 'HR Portal Update', '2023-03-01', '2023-09-01', 3);

INSERT INTO project_details (detail_id, project_id, description, notes, risk_level) VALUES (1, 1, 'Moving internal servers to AWS', 'Need to consult with networking', 'High');
INSERT INTO project_details (detail_id, project_id, description, notes, risk_level) VALUES (2, 2, 'Analyzing competitor market trends', 'Focus on Q1 and Q2', 'Low');
INSERT INTO project_details (detail_id, project_id, description, notes, risk_level) VALUES (3, 3, 'Adding new features to HR system', 'Focus on mobile view', 'Medium');

INSERT INTO project_tasks (task_id, project_id, title, status, estimated_hours) VALUES (1, 1, 'Architecture Design', 'Done', 40);
INSERT INTO project_tasks (task_id, project_id, title, status, estimated_hours) VALUES (2, 1, 'Data Migration', 'In Progress', 120);
INSERT INTO project_tasks (task_id, project_id, title, status, estimated_hours) VALUES (3, 2, 'Data Collection', 'Not Started', 80);
INSERT INTO project_tasks (task_id, project_id, title, status, estimated_hours) VALUES (4, 3, 'Requirement Gathering', 'Done', 20);
INSERT INTO project_tasks (task_id, project_id, title, status, estimated_hours) VALUES (5, 3, 'Development', 'In Progress', 100);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, assigned_date) VALUES (1, 101, 1, 'Lead Architect', '2023-01-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, assigned_date) VALUES (2, 102, 1, 'DevOps Engineer', '2023-01-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, assigned_date) VALUES (3, 103, 2, 'Market Researcher', '2023-02-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, assigned_date) VALUES (4, 104, 3, 'Business Analyst', '2023-03-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, assigned_date) VALUES (5, 105, 1, 'Consultant', '2023-01-10');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_details ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE employees ADD COLUMN skill_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN status_tag VARCHAR(20);
ALTER TABLE project_details ADD COLUMN auditor VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN oversight_committee VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN assignee_name VARCHAR(100);
ALTER TABLE project_details ADD COLUMN budget_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN start_assignment_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_details ADD COLUMN compliance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_details ADD COLUMN archival_date DATE;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_quarter VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN verification_step VARCHAR(100);
ALTER TABLE project_details ADD COLUMN legal_clearance BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN remote_allowed BOOLEAN;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_details ADD COLUMN security_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN previous_company VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_details ADD COLUMN stakeholder_feedback TEXT