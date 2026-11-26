DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    priority INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50),
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'Marketing', 200000.00, 'Building B');
INSERT INTO departments (department_id, name, budget, location) VALUES (3, 'Sales', 300000.00, 'Building C');
INSERT INTO departments (department_id, name, budget, location) VALUES (4, 'HR', 100000.00, 'Building D');
INSERT INTO departments (department_id, name, budget, location) VALUES (5, 'Support', 150000.00, 'Building E');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 2);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (4, 'David', 'Davis', 'david@company.com', 3);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (5, 'Eve', 'Evans', 'eve@company.com', 4);

INSERT INTO projects (project_id, title, start_date, department_id) VALUES (1, 'System Upgrade', '2023-01-01', 1);
INSERT INTO projects (project_id, title, start_date, department_id) VALUES (2, 'New Web Portal', '2023-02-01', 1);
INSERT INTO projects (project_id, title, start_date, department_id) VALUES (3, 'Marketing Campaign', '2023-03-01', 2);
INSERT INTO projects (project_id, title, start_date, department_id) VALUES (4, 'Sales Expansion', '2023-04-01', 3);
INSERT INTO projects (project_id, title, start_date, department_id) VALUES (5, 'Training Program', '2023-05-01', 4);

INSERT INTO tasks (task_id, project_id, description, priority, status) VALUES (1, 1, 'Analyze requirements', 1, 'Done');
INSERT INTO tasks (task_id, project_id, description, priority, status) VALUES (2, 1, 'Design DB schema', 1, 'InProgress');
INSERT INTO tasks (task_id, project_id, description, priority, status) VALUES (3, 2, 'Create UI mockups', 2, 'Pending');
INSERT INTO tasks (task_id, project_id, description, priority, status) VALUES (4, 3, 'Create ad copies', 3, 'Pending');
INSERT INTO tasks (task_id, project_id, description, priority, status) VALUES (5, 4, 'Market research', 1, 'InProgress');

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, hours_allocated) VALUES (1, 1, 1, 'Lead', 40);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, hours_allocated) VALUES (2, 2, 1, 'Developer', 30);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, hours_allocated) VALUES (3, 3, 3, 'Designer', 20);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, hours_allocated) VALUES (4, 4, 4, 'SalesLead', 50);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, hours_allocated) VALUES (5, 5, 5, 'Trainer', 15);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE tasks ADD COLUMN completed_date DATE;
ALTER TABLE project_assignments ADD COLUMN complexity INTEGER;
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE employees ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN approved BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE tasks ADD COLUMN subtasks_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN efficiency_score NUMERIC(5, 2);