DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS dev_user;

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
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    priority INTEGER,
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE,
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_tasks TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 200000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Sales', 'Building C', 300000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 85000, 'Developer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 1, '2019-05-20', 92000, 'Senior Developer');
INSERT INTO employees VALUES (103, 'Bob', 'Johnson', 'bob.johnson@example.com', 2, '2021-03-10', 60000, 'Recruiter');

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects VALUES (2, 'Data Warehouse', '2023-06-01', '2024-06-01', 'Planning');

INSERT INTO project_tasks VALUES (1001, 1, 'Database schema design', 1, '2023-03-01');
INSERT INTO project_tasks VALUES (1002, 1, 'API documentation', 2, '2023-04-01');
INSERT INTO project_tasks VALUES (1003, 2, 'Data cleanup script', 1, '2023-07-01');

INSERT INTO project_assignments VALUES (5001, 101, 1001, '2023-01-10', 40);
INSERT INTO project_assignments VALUES (5002, 102, 1001, '2023-01-10', 20);
INSERT INTO project_assignments VALUES (5003, 101, 1002, '2023-03-15', 30);
INSERT INTO project_assignments VALUES (5004, 102, 1003, '2023-06-05', 50);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack VARCHAR(255);
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_emp_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;