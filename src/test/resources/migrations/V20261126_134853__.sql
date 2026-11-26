DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE,
    years_of_experience INTEGER,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    deadline DATE,
    total_estimated_hours INTEGER,
    status VARCHAR(50),
    department_head_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_cost INTEGER,
    created_by_user VARCHAR(100),
    due_date TIMESTAMP,
    priority_order INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed) ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Operations', 'Building B', 300000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (3, 'Human Resources', 'Building C', 150000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (4, 'Sales', 'Building D', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (5, 'Marketing', 'Building E', 200000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, years_of_experience) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15', 5);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, years_of_experience) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000, '2021-03-22', 3);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, years_of_experience) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2, 70000, '2019-11-01', 4);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, years_of_experience) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 4, 80000, '2022-05-10', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, years_of_experience) VALUES (105, 'Edward', 'Norton', 'edward@company.com', 5, 75000, '2023-01-20', 1);

INSERT INTO projects (project_id, project_name, start_date, deadline, total_estimated_hours, status, department_head_id, priority_level) VALUES (1, 'Cloud Migration', '2023-06-01', '2023-12-31', 1200, 'Active', 101, 1);
INSERT INTO projects (project_id, project_name, start_date, deadline, total_estimated_hours, status, department_head_id, priority_level) VALUES (2, 'Database Optimization', '2023-07-01', '2023-11-01', 800, 'Pending', 102, 2);
INSERT INTO projects (project_id, project_name, start_date, deadline, total_estimated_hours, status, department_head_id, priority_level) VALUES (3, 'UI Redesign', '2023-08-01', '2024-02-01', 1500, 'Active', 101, 1);
INSERT INTO projects (project_id, project_name, start_date, deadline, total_estimated_hours, status, department_head_id, priority_level) VALUES (4, 'Server Maintenance', '2023-09-01', '2023-10-01', 200, 'Active', 103, 3);
INSERT INTO projects (project_id, project_name, start_date, deadline, total_estimated_hours, status, department_head_id, priority_level) VALUES (5, 'Campaign Launch', '2023-09-15', '2023-12-01', 500, 'Planning', 105, 2);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, is_completed, estimated_cost, created_by_user, due_date, priority_order) VALUES (1, 1, 'Architecture Design', 101, FALSE, 5000, 'manager_system', '2023-07-01', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, is_completed, estimated_cost, created_by_user, due_date, priority_order) VALUES (2, 1, 'Data Migration', 102, FALSE, 3000, 'manager_system', '2023-08-15', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, is_completed, estimated_cost, created_by_user, due_date, priority_order) VALUES (3, 2, 'Index Tuning', 102, FALSE, 1000, 'manager_system', '2023-09-01', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, is_completed, estimated_cost, created_by_user, due_date, priority_order) VALUES (4, 3, 'Wireframe Mockups', 105, FALSE, 2000, 'manager_system', '2023-10-01', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, is_completed, estimated_cost, created_by_user, due_date, priority_order) VALUES (5, 4, 'Patch Application', 103, FALSE, 500, 'manager_system', '2023-09-15', 1);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;

UPDATE employees SET phone_number = '555-0101', internal_rank = 1 WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102', internal_rank = 2 WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103', internal_rank = 2 WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104', internal_rank = 3 WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105', internal_rank = 3 WHERE emp_id = 105;

UPDATE projects SET budget_estimate = 50000.00, risk_assessment_score = 2 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 25000.00, risk_assessment_score = 4 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 40000.00, risk_assessment_score = 3 WHERE project_id = 3;
UPDATE projects SET budget_estimate = 10000.00, risk_assessment_score = 1 WHERE project_id = 4;
UPDATE projects SET budget_estimate = 30000.00, risk_assessment_score = 2 WHERE project_id = 5;

UPDATE project_tasks SET complexity_rating = 5 WHERE task_id = 1;
UPDATE project_tasks SET complexity_rating = 4 WHERE task_id = 2;
UPDATE project_tasks SET complexity_rating = 3 WHERE task_id = 3;
UPDATE project_tasks SET complexity_rating = 2 WHERE task_id = 4;
UPDATE project_tasks SET complexity_rating = 1 WHERE task_id = 5;

-- Line 100 placeholder
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM departments;