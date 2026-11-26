DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_performance_logs (
    log_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    score INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_allocated INTEGER,
    role_description TEXT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance_logs TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_milestones TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00, 'Lead Dev');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 75000.00, 'Senior Dev');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status) VALUES (501, 'Cloud Migration', '2023-06-01', '2024-01-01', 1, 'Active');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, is_completed) VALUES (1001, 501, 'Setup Environment', '2023-07-01', TRUE);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, is_completed) VALUES (1002, 501, 'Migrate Data', '2023-10-01', FALSE);
INSERT INTO employee_performance_logs (log_id, employee_id, review_date, score, comments, reviewer_name) VALUES (9001, 101, '2023-12-01', 9, 'Excellent work on the migration', 'Director A');
INSERT INTO employee_performance_logs (log_id, employee_id, review_date, score, comments, reviewer_name) VALUES (9002, 102, '2023-12-01', 8, 'Good progress on API', 'Manager B');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, hours_allocated, role_description) VALUES (2001, 101, 501, 120, 'System Architect');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, hours_allocated, role_description) VALUES (2002, 102, 501, 80, 'Backend Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE employee_performance_logs ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'DSN-02' WHERE department_id = 2;
UPDATE projects SET priority_level = 1 WHERE project_id = 501;
UPDATE employees SET phone_number = '555-0101', office_room = '101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102', office_room = '102' WHERE employee_id = 102;

INSERT INTO departments (department_id, name, location, budget, internal_code) VALUES (3, 'Human Resources', 'Building C', 100000.00, 'HR-03');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title, phone_number, office_room) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 3, '2022-05-10', 60000.00, 'HR Manager', '555-0103', '201');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, priority_level) VALUES (502, 'Corporate Wellness', '2024-02-01', '2024-12-31', 3, 'Planning', 2);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, complexity_score) VALUES (1003, 502, 'Surveys', '2024-03-01', 5);
INSERT INTO employee_performance_logs (log_id, employee_id, review_date, score, comments, reviewer_name, is_flagged) VALUES (9003, 103, '2023-12-01', 7, 'Solid leadership in HR', 'CEO', FALSE);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, hours_allocated, role_description, is_active) VALUES (2003, 103, 502, 40, 'Project Coordinator', TRUE);

ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;
ALTER TABLE projects RENAME COLUMN priority_level TO impact_score;
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE employees RENAME TO company_staff;
ALTER TABLE projects RENAME TO company_projects;
ALTER TABLE project_milestones RENAME TO project_milestones_data;
ALTER TABLE employee_performance_logs RENAME TO performance_data;
ALTER TABLE project_assignments RENAME TO team_memberships;