DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocated INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated INTEGER,
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_tasks TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;

GRANT manager_role TO app_user;

INSERT INTO departments (department_id, department_name, office_location, budget_allocated) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (department_id, department_name, office_location, budget_allocated) VALUES (2, 'Human Resources', 'Building B', 100000);
INSERT INTO departments (department_id, department_name, office_location, budget_allocated) VALUES (3, 'Marketing', 'Building C', 200000);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 2, 70000);

INSERT INTO projects (project_id, project_name, start_date, status, department_id) VALUES (101, 'Cloud Migration', '2023-01-01', 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, status, department_id) VALUES (102, 'HR Portal Update', '2023-02-01', 'Planning', 2);

INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (1001, 101, 'Setup AWS Infrastructure', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (1002, 101, 'Migrate User Databases', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (1003, 102, 'Design New UI', 1);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, hours_allocated) VALUES (1, 101, 1, 40);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, hours_allocated) VALUES (2, 101, 2, 30);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, hours_allocated) VALUES (3, 102, 3, 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN target_budget INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

UPDATE employees SET middle_name = 'Ann' WHERE employee_id = 1;
UPDATE projects SET priority_level = 1 WHERE project_id = 101;
UPDATE departments SET manager_name = 'Sarah Conner' WHERE department_id = 1;
UPDATE project_tasks SET estimated_hours = 120 WHERE task_id = 1001;
UPDATE project_assignments SET role_description = 'Lead Developer' WHERE assignment_id = 1;

INSERT INTO departments (department_id, department_name, office_location, budget_allocated, manager_name) VALUES (4, 'Operations', 'Building D', 150000, 'John Doe');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, middle_name) VALUES (4, 'David', 'Miller', 'david@company.com', 4, 80000, 'Lee');
INSERT INTO projects (project_id, project_name, start_date, status, department_id, priority_level) VALUES (103, 'System Audit', '2023-05-01', 'Not Started', 4, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (1004, 103, 'Review Logs', 3, 40);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, hours_allocated, role_description) VALUES (4, 103, 4, 40, 'Auditor');

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN location_site VARCHAR(50);