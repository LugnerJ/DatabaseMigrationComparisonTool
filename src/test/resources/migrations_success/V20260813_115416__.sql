DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_projects;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS dev_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    due_date DATE,
    priority INTEGER
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE department_projects (
    dept_id INTEGER REFERENCES departments(dept_id),
    project_id INTEGER REFERENCES projects(project_id),
    allocation_percentage NUMERIC(5, 2),
    PRIMARY KEY (dept_id, project_id)
);

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO dev_user;

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN audit_trail TEXT;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN project_manager VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN hr_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance ADD COLUMN development_plan TEXT;
ALTER TABLE employee_performance ADD COLUMN bonus_amount NUMERIC(12, 2);
ALTER TABLE employee_performance ADD COLUMN meeting_duration_minutes INTEGER;

INSERT INTO departments (dept_id, name, budget, location, established_date) VALUES (1, 'Engineering', 500000.00, 'New York', '2020-01-01');
INSERT INTO departments (dept_id, name, budget, location, established_date) VALUES (2, 'HR', 100000.00, 'Chicago', '2020-06-01');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'John', 'Doe', 'john@example.com', '2021-02-15', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jane@example.com', '2021-03-20', 92000.00, 1);
INSERT INTO projects (project_id, title, start_date, end_date, status) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO project_tasks (task_id, project_id, description, due_date, priority) VALUES (9001, 501, 'Setup VPC', '2023-02-01', 1);
INSERT INTO project_tasks (task_id, project_id, description, due_date, priority) VALUES (9002, 501, 'Deploy DB', '2023-03-01', 2);
INSERT INTO employee_performance (review_id, emp_id, review_date, rating, comments) VALUES (10001, 101, '2023-01-15', 5, 'Excellent');
INSERT INTO employee_performance (review_id, emp_id, review_date, rating, comments) VALUES (10002, 102, '2023-01-15', 4, 'Great work');