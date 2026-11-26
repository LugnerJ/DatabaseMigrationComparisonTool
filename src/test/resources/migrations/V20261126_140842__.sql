DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_title VARCHAR(50),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (1, 'Engineering', 'ENG', 'Building A');
INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (2, 'Sales', 'SLS', 'Building B');
INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (3, 'HR', 'HRS', 'Building C');
INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (4, 'Marketing', 'MKT', 'Building D');
INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (5, 'Legal', 'LEG', 'Building E');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 95000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-15', 88000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-07-22', 75000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (4, 'David', 'Wilson', 'david@company.com', 3, '2022-05-05', 70000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (5, 'Eve', 'Davis', 'eve@company.com', 4, '2023-01-12', 65000, 'Active');

INSERT INTO projects (project_id, project_name, start_date, end_date, budget, priority_level) VALUES (101, 'Data Migration', '2024-01-01', '2024-12-31', 500000, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, priority_level) VALUES (102, 'Cloud Transition', '2024-02-01', '2024-06-30', 250000, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, priority_level) VALUES (103, 'Market Research', '2024-03-01', '2024-09-01', 100000, 3);

INSERT INTO project_members (assignment_id, project_id, emp_id, role_title) VALUES (1, 101, 1, 'Lead');
INSERT INTO project_members (assignment_id, project_id, emp_id, role_title) VALUES (2, 101, 2, 'Developer');
INSERT INTO project_members (assignment_id, project_id, emp_id, role_title) VALUES (3, 102, 1, 'Architect');
INSERT INTO project_members (assignment_id, project_id, emp_id, role_title) VALUES (4, 103, 5, 'Analyst');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (1001, 101, 'Design Database', 1, '2024-02-15', TRUE, 40);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (1002, 101, 'Write Procedures', 2, '2024-03-01', FALSE, 80);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (1003, 102, 'Setup AWS', 1, '2024-03-15', FALSE, 120);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (1004, 103, 'Collect Surveys', 5, '2024-04-01', FALSE, 60);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN performance_score INTEGER;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN notes TEXT;

UPDATE employees SET performance_score = 90 WHERE emp_id = 1;
UPDATE employees SET performance_score = 85 WHERE emp_id = 2;
UPDATE employees SET performance_score = 92 WHERE emp_id = 3;
UPDATE employees SET performance_score = 88 WHERE emp_id = 4;
UPDATE employees SET performance_score = 95 WHERE emp_id = 5;

UPDATE projects SET risk_level = 'Low' WHERE project_id = 101;
UPDATE projects SET risk_level = 'Medium' WHERE project_id = 102;
UPDATE projects SET risk_level = 'High' WHERE project_id = 103;

ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_annual NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(100);

UPDATE departments SET manager_id = 1 WHERE dept_id = 1;
UPDATE departments SET manager_id = 3 WHERE dept_id = 2;
UPDATE departments SET manager_id = 4 WHERE dept_id = 3;
UPDATE departments SET manager_id = 5 WHERE dept_id = 4;

ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN labels TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN comments TEXT;

UPDATE project_tasks SET priority = 'High' WHERE task_id = 1001;
UPDATE project_tasks SET priority = 'Medium' WHERE task_id = 1002;
UPDATE project_tasks SET priority = 'Low' WHERE task_id = 1003;
UPDATE project_tasks SET priority = 'Medium' WHERE task_id = 1004;

ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN is_active_member BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN skill_tags TEXT;
ALTER TABLE project_members ADD COLUMN feedback_notes TEXT;

UPDATE project_members SET hours_allocated = 160 WHERE assignment_id = 1;
UPDATE project_members SET hours_allocated = 80 WHERE assignment_id = 2;
UPDATE project_members SET hours_allocated = 120 WHERE assignment_id = 3;
UPDATE project_members SET hours_allocated = 40 WHERE assignment_id = 4;

COMMENT ON TABLE employees IS 'Company employee roster and status';
COMMENT ON TABLE projects IS 'Active and historical company projects';
COMMENT ON COLUMN employees.salary IS 'Annual base salary in USD';
COMMENT ON COLUMN projects.budget IS 'Approved project funding in USD';
COMMENT ON COLUMN departments.dept_name IS 'Official name of the department';
COMMENT ON TABLE project_tasks IS 'Individual tasks for project tracking';
COMMENT ON TABLE project_members IS 'Link table between employees and projects';
COMMENT ON COLUMN project_tasks.estimated_hours IS 'Initial estimate for task completion';
COMMENT ON COLUMN project_members.role_title IS 'Job role performed on the specific project';
COMMENT ON COLUMN employees.hire_date IS 'Full date the employee started work';
COMMENT ON COLUMN departments.location IS 'Physical building identifier';
COMMENT ON TABLE departments IS 'Organizational units within the firm';