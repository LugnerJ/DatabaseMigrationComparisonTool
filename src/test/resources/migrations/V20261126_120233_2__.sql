DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    salary_grade INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE project_metadata (
    meta_id INTEGER PRIMARY KEY,
    project_id INTEGER UNIQUE REFERENCES projects(project_id),
    tech_stack TEXT,
    repository_url VARCHAR(500),
    documentation_link VARCHAR(500),
    review_frequency_days INTEGER
);

CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    assigned_date DATE,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assignment VARCHAR(100),
    allocation_percentage DECIMAL(5, 2)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_metadata TO reporting_user;
GRANT SELECT ON employee_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, job_title, salary_grade, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 'Software Engineer', 5, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, job_title, salary_grade, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-05-22', 'Project Manager', 7, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, job_title, salary_grade, dept_id) VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', '2021-08-10', 'Marketing Specialist', 4, 2);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, status) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 102, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, status) VALUES (5002, 'Campaign Launch', '2023-06-01', '2023-09-01', 2, 102, 'Planned');

INSERT INTO project_metadata (meta_id, project_id, tech_stack, repository_url, documentation_link, review_frequency_days) VALUES (9001, 5001, 'PostgreSQL, Go, AWS', 'git.corp.com/cloud', 'wiki.corp.com/cloud', 7);
INSERT INTO project_metadata (meta_id, project_id, tech_stack, repository_url, documentation_link, review_frequency_days) VALUES (9002, 5002, 'React, Node', 'git.corp.com/marketing', 'wiki.corp.com/marketing', 14);

INSERT INTO employee_tasks (task_id, emp_id, task_description, assigned_date, due_date, is_completed, estimated_hours) VALUES (2001, 101, 'Setup Database Cluster', '2023-02-01', '2023-02-15', FALSE, 40);
INSERT INTO employee_tasks (task_id, emp_id, task_description, assigned_date, due_date, is_completed, estimated_hours) VALUES (2002, 101, 'Refactor API Endpoints', '2023-02-16', '2023-03-01', FALSE, 30);
INSERT INTO employee_tasks (task_id, emp_id, task_description, assigned_date, due_date, is_completed, estimated_hours) VALUES (2003, 103, 'Social Media Setup', '2023-06-05', '2023-06-20', TRUE, 20);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assignment, allocation_percentage) VALUES (3001, 5001, 101, 'Backend Dev', 100.00);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assignment, allocation_percentage) VALUES (3002, 5002, 103, 'Content Creator', 50.00);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_primary_role BOOLEAN DEFAULT TRUE;
ALTER TABLE project_metadata ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE departments ADD COLUMN description_text TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employee_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE project_metadata ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN external_client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employee_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;