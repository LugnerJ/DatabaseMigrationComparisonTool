DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary DECIMAL(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE department_members (
    membership_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_title VARCHAR(50),
    joined_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status_code VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_allocated DECIMAL(5, 2),
    assignment_notes TEXT
);

INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Research', 'Building E', 1000000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Alice', 'Smith', 'alice@example.com', '2020-01-10', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Bob', 'Johnson', 'bob@example.com', '2021-03-15', 2, 65000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Charlie', 'Brown', 'charlie@example.com', '2019-07-22', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('David', 'Davis', 'david@example.com', '2022-05-01', 3, 55000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Eve', 'Evans', 'eve@example.com', '2023-02-11', 4, 75000.00);

INSERT INTO projects (project_name, start_date, priority_level, status_code) VALUES ('Cloud Migration', '2024-01-01', 1, 'ACTIVE');
INSERT INTO projects (project_name, start_date, priority_level, status_code) VALUES ('Social Media Campaign', '2024-02-01', 2, 'PLANNED');
INSERT INTO projects (project_name, start_date, priority_level, status_code) VALUES ('Employee Portal', '2024-03-01', 3, 'ACTIVE');

INSERT INTO project_tasks (project_id, task_description, assigned_to, completion_percentage) VALUES (1, 'Database Schema Design', 1, 100);
INSERT INTO project_tasks (project_id, task_description, assigned_to, completion_percentage) VALUES (1, 'Load Balancer Setup', 3, 50);
INSERT INTO project_tasks (project_id, task_description, assigned_to, completion_percentage) VALUES (2, 'Ad Creative Assets', 2, 20);
INSERT INTO project_tasks (project_id, task_description, assigned_to, completion_percentage) VALUES (3, 'UI Wireframes', 4, 80);
INSERT INTO project_tasks (project_id, task_description, assigned_to, completion_percentage) VALUES (3, 'API Documentation', 1, 10);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT manager_role TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN legacy_system_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(6, 2);
ALTER TABLE project_tasks ADD COLUMN task_complexity_score INTEGER;
ALTER TABLE department_members ADD COLUMN reporting_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE department_members ADD COLUMN access_level INTEGER;

UPDATE projects SET project_lead_id = 1 WHERE project_id = 1;
UPDATE projects SET project_lead_id = 2 WHERE project_id = 2;
UPDATE projects SET project_lead_id = 4 WHERE project_id = 3;
UPDATE project_tasks SET estimated_hours = 40.0 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80.0 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 20.0 WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 60.0 WHERE task_id = 4;
UPDATE project_tasks SET estimated_hours = 30.0 WHERE task_id = 5;

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.0;
ALTER TABLE projects ALTER COLUMN status_code SET DEFAULT 'NEW';
ALTER TABLE department_members ALTER COLUMN access_level SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN task_complexity_score SET DEFAULT 1;

INSERT INTO department_members (dept_id, emp_id, role_title, joined_date, access_level) VALUES (1, 1, 'Lead Engineer', '2020-01-10', 5);
INSERT INTO department_members (dept_id, emp_id, role_title, joined_date, access_level) VALUES (2, 2, 'Manager', '2021-03-15', 4);
INSERT INTO department_members (dept_id, emp_id, role_title, joined_date, access_level) VALUES (1, 3, 'Senior Engineer', '2019-07-22', 3);
INSERT INTO department_members (dept_id, emp_id, role_title, joined_date, access_level) VALUES (3, 4, 'HR Specialist', '2022-05-01', 2);
INSERT INTO department_members (dept_id, emp_id, role_title, joined_date, access_level) VALUES (4, 5, 'Sales Associate', '2023-02-11', 1);

INSERT INTO project_assignments (project_id, emp_id, hours_allocated, assignment_notes) VALUES (1, 1, 160, 'Main architect');
INSERT INTO project_assignments (project_id, emp_id, hours_allocated, assignment_notes) VALUES (1, 3, 120, 'Backend support');
INSERT INTO project_assignments (project_id, emp_id, hours_allocated, assignment_notes) VALUES (2, 2, 80, 'Campaign lead');
INSERT INTO project_assignments (project_id, emp_id, hours_allocated, assignment_notes) VALUES (3, 4, 40, 'UI Design');
INSERT INTO project_assignments (project_id, emp_id, hours_allocated, assignment_notes) VALUES (3, 5, 20, 'User testing');

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_proj_status ON projects(status_code);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_assign_emp ON project_assignments(emp_id);
CREATE INDEX idx_assign_proj ON project_assignments(project_id);
CREATE INDEX idx_member_dept ON department_members(dept_id);