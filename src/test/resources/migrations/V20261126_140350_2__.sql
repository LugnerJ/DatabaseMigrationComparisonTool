DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 75000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, dept_id) VALUES (5001, 'Cloud Migration', '2023-06-01', '2024-06-01', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, dept_id) VALUES (5002, 'Brand Refresh', '2023-09-01', '2023-12-01', 2, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, status) VALUES (9001, 5001, 'Refactor DB schema', 40, 35, 'COMPLETED');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, status) VALUES (9002, 5001, 'Setup CI/CD pipeline', 60, 0, 'IN_PROGRESS');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, status) VALUES (9003, 5002, 'Design new logos', 20, 10, 'IN_PROGRESS');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, assigned_date) VALUES (8001, 101, 5001, 'Lead Developer', '2023-06-01');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, assigned_date) VALUES (8002, 102, 5001, 'Support Developer', '2023-06-01');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, assigned_date) VALUES (8003, 101, 5002, 'Consultant', '2023-09-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

UPDATE employees SET middle_name = 'Ann', phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'Lee', phone_number = '555-0102' WHERE emp_id = 102;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE projects SET project_manager_id = 101, budget_estimate = 100000.00 WHERE project_id = 5001;
UPDATE projects SET project_manager_id = 101, budget_estimate = 50000.00 WHERE project_id = 5002;
UPDATE project_tasks SET priority_level = 1, deadline_date = '2024-05-01' WHERE task_id = 9001;
UPDATE project_tasks SET priority_level = 2, deadline_date = '2024-06-01' WHERE task_id = 9002;
UPDATE project_tasks SET priority_level = 3, deadline_date = '2023-11-30' WHERE task_id = 9003;
UPDATE project_assignments SET hours_allocated = 120, active_status = TRUE WHERE assignment_id = 8001;
UPDATE project_assignments SET hours_allocated = 100, active_status = TRUE WHERE assignment_id = 8002;
UPDATE project_assignments SET hours_allocated = 40, active_status = TRUE WHERE assignment_id = 8003;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_project_dept ON projects(dept_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_assignment_emp ON project_assignments(emp_id);
CREATE INDEX idx_assignment_project ON project_assignments(project_id);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_projects_name ON projects(project_name);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_projects_start ON projects(start_date);
CREATE INDEX idx_assignments_active ON project_assignments(active_status);
CREATE INDEX idx_tasks_priority ON project_tasks(priority_level);
CREATE INDEX idx_employees_hire ON employees(hire_date);
CREATE INDEX idx_departments_code ON departments(internal_code);
CREATE INDEX idx_tasks_deadline ON project_tasks(deadline_date);
CREATE INDEX idx_projects_manager ON projects(project_manager_id);
CREATE INDEX idx_tasks_hours ON project_tasks(actual_hours);
CREATE INDEX idx_projects_priority ON projects(priority);
CREATE INDEX idx_assignments_date ON project_assignments(assigned_date);
CREATE INDEX idx_tasks_description ON project_tasks(task_description);
CREATE INDEX idx_departments_loc ON departments(location);
CREATE INDEX idx_employees_name ON employees(last_name, first_name);
CREATE INDEX idx_projects_end ON projects(end_date);
CREATE INDEX idx_tasks_estimated ON project_tasks(estimated_hours);
CREATE INDEX idx_assignments_role ON project_assignments(role);