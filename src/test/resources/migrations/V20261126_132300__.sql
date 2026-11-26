DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(20),
    priority INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_on DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO staff_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Marketing', 'Building E', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 90000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 75000);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority, description) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Active', 1, 'Migrate servers to cloud');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority, description) VALUES (2, 'Brand Refresh', '2023-06-01', '2023-09-01', 3, 'In Progress', 2, 'Update company branding');

INSERT INTO tasks (task_id, project_id, title, estimated_hours, actual_hours, due_date, assigned_to, notes) VALUES (1, 1, 'Assess current infra', 40, 35, '2023-02-01', 2, 'Done');
INSERT INTO tasks (task_id, project_id, title, estimated_hours, actual_hours, due_date, assigned_to, notes) VALUES (2, 1, 'Setup cloud provider', 80, 0, '2023-04-01', 1, 'Pending');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, assigned_on) VALUES (1, 1, 1, 'Lead', '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, assigned_on) VALUES (2, 1, 2, 'Developer', '2023-01-02');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Planning';
ALTER TABLE tasks ALTER COLUMN actual_hours SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Unknown';
ALTER TABLE project_assignments ALTER COLUMN role SET DEFAULT 'Member';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;

CREATE INDEX idx_employee_dept ON employees(department_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_project_assignments_emp ON project_assignments(employee_id);

UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE tasks SET severity_level = 'Low' WHERE severity_level IS NULL;
UPDATE departments SET internal_code = 'D' || department_id;
UPDATE employees SET phone_number = '555-0000' WHERE phone_number IS NULL;

INSERT INTO departments (department_id, name, location, budget, internal_code) VALUES (6, 'R&D', 'Lab 1', 1000000, 'D6');
INSERT INTO departments (department_id, name, location, budget, internal_code) VALUES (7, 'Support', 'Office 1', 50000, 'D7');
INSERT INTO departments (department_id, name, location, budget, internal_code) VALUES (8, 'Legal', 'Office 2', 75000, 'D8');
INSERT INTO departments (department_id, name, location, budget, internal_code) VALUES (9, 'Finance', 'Office 3', 200000, 'D9');
INSERT INTO departments (department_id, name, location, budget, internal_code) VALUES (10, 'Operations', 'Office 4', 500000, 'D10');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, is_active, phone_number) VALUES (4, 'David', 'Wilson', 'david@company.com', 3, '2022-01-01', 60000, TRUE, '555-1111');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, is_active, phone_number) VALUES (5, 'Eve', 'Davis', 'eve@company.com', 4, '2022-02-01', 70000, TRUE, '555-2222');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, is_active, phone_number) VALUES (6, 'Frank', 'Miller', 'frank@company.com', 5, '2022-03-01', 80000, TRUE, '555-3333');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, is_active, phone_number) VALUES (7, 'Grace', 'Wilson', 'grace@company.com', 6, '2022-04-01', 90000, TRUE, '555-4444');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, is_active, phone_number) VALUES (8, 'Hank', 'Taylor', 'hank@company.com', 7, '2022-05-01', 50000, TRUE, '555-5555');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority, description, budget_limit) VALUES (3, 'AI Research', '2023-07-01', '2024-07-01', 7, 'Planning', 1, 'Develop AI agents', 500000);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority, description, budget_limit) VALUES (4, 'Sales Optimization', '2023-08-01', '2024-02-01', 5, 'Planning', 2, 'Improve conversion', 100000);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority, description, budget_limit) VALUES (5, 'Website Redesign', '2023-09-01', '2024-01-01', 6, 'Planning', 3, 'Modernize web UI', 200000);

INSERT INTO tasks (task_id, project_id, title, estimated_hours, actual_hours, due_date, assigned_to, notes, severity_level) VALUES (3, 2, 'Graphic design', 20, 10, '2023-07-15', 3, 'In progress', 'Medium');
INSERT INTO tasks (task_id, project_id, title, estimated_hours, actual_hours, due_date, assigned_to, notes, severity_level) VALUES (4, 3, 'Data gathering', 100, 20, '2023-08-15', 7, 'Gathering training set', 'High');
INSERT INTO tasks (task_id, project_id, title, estimated_hours, actual_hours, due_date, assigned_to, notes, severity_level) VALUES (5, 4, 'Sales training', 50, 0, '2023-10-01', 5, 'Prep material', 'Medium');
INSERT INTO tasks (task_id, project_id, title, estimated_hours, actual_hours, due_date, assigned_to, notes, severity_level) VALUES (6, 5, 'UI wireframing', 30, 0, '2023-10-15', 3, 'Start phase', 'Low');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, assigned_on) VALUES (3, 2, 3, 'Designer', '2023-06-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, assigned_on) VALUES (4, 3, 7, 'Lead', '2023-07-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, assigned_on) VALUES (5, 4, 5, 'Manager', '2023-08-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, assigned_on) VALUES (6, 5, 6, 'Manager', '2023-09-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, assigned_on) VALUES (7, 5, 3, 'Designer', '2023-09-05');