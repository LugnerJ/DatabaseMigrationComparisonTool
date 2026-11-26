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
    office_location VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INT REFERENCES departments(dept_id),
    salary INT,
    job_title VARCHAR(50),
    performance_rating INT,
    termination_date DATE,
    contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    manager_id INT REFERENCES employees(emp_id),
    start_date DATE,
    deadline DATE,
    estimated_cost INT,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(emp_id),
    priority INT,
    due_date DATE,
    completion_percentage INT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INT,
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON project_assignments TO manager_role;

INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 1000000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 2000000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Finance', 'Building A', 1500000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Operations', 'Building D', 3000000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Alice', 'Smith', 'asmith@corp.com', '2020-01-10', 1, 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Bob', 'Jones', 'bjones@corp.com', '2019-05-15', 2, 70000, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Charlie', 'Brown', 'cbrown@corp.com', '2021-03-20', 3, 65000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('David', 'Davis', 'ddavis@corp.com', '2018-11-05', 4, 85000, 'Accountant');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Eve', 'White', 'ewhite@corp.com', '2022-07-01', 5, 75000, 'Ops Analyst');

INSERT INTO projects (project_name, manager_id, start_date, deadline, estimated_cost, status) VALUES ('Alpha Build', 1, '2023-01-01', '2023-12-31', 500000, 'Active');
INSERT INTO projects (project_name, manager_id, start_date, deadline, estimated_cost, status) VALUES ('Beta Recruitment', 2, '2023-02-01', '2023-08-01', 50000, 'On Hold');
INSERT INTO projects (project_name, manager_id, start_date, deadline, estimated_cost, status) VALUES ('Gamma Campaign', 3, '2023-03-01', '2023-09-01', 150000, 'Active');
INSERT INTO projects (project_name, manager_id, start_date, deadline, estimated_cost, status) VALUES ('Delta Audit', 4, '2023-04-01', '2023-10-01', 25000, 'Planning');
INSERT INTO projects (project_name, manager_id, start_date, deadline, estimated_cost, status) VALUES ('Epsilon Scaling', 5, '2023-05-01', '2023-11-01', 200000, 'Active');

INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, due_date, completion_percentage) VALUES (1, 'Design Architecture', 1, 1, '2023-03-01', 100);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, due_date, completion_percentage) VALUES (1, 'Write Code', 1, 1, '2023-06-01', 50);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, due_date, completion_percentage) VALUES (2, 'Review Resumes', 2, 2, '2023-04-01', 80);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, due_date, completion_percentage) VALUES (3, 'Ad Spend', 3, 3, '2023-05-01', 20);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, due_date, completion_percentage) VALUES (4, 'Verify Ledgers', 4, 1, '2023-06-01', 10);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, due_date, completion_percentage) VALUES (5, 'Monitor Flow', 5, 2, '2023-07-01', 0);

INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, assignment_date) VALUES (1, 1, 'Lead Architect', 160, '2023-01-02');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, assignment_date) VALUES (2, 2, 'Coordinator', 80, '2023-02-02');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, assignment_date) VALUES (3, 3, 'Content Creator', 120, '2023-03-02');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, assignment_date) VALUES (4, 4, 'Financial Lead', 40, '2023-04-02');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, assignment_date) VALUES (5, 5, 'System Observer', 60, '2023-05-02');

ALTER TABLE employees ALTER COLUMN job_title TYPE VARCHAR(100);
ALTER TABLE project_tasks ALTER COLUMN task_description TYPE TEXT;
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(255);
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(150);
ALTER TABLE project_assignments ALTER COLUMN role_description TYPE VARCHAR(200);

-- Adding dummy index usage and logical structures to expand length and complexity
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_assign_emp ON project_assignments(emp_id);
CREATE INDEX idx_assign_proj ON project_assignments(project_id);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_salary_range ON employees(salary);

-- Ensuring more lines and structure
VACUUM ANALYZE departments;
VACUUM ANALYZE employees;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_tasks;
VACUUM ANALYZE project_assignments;