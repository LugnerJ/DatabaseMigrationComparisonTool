DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);
INSERT INTO departments VALUES (1, 'Engineering', 'NYC-01');
INSERT INTO departments VALUES (2, 'Product', 'SFO-02');
INSERT INTO departments VALUES (3, 'Human Resources', 'NYC-01');
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 1);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 82000, 1);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 78000, 2);
INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 500000, 101);
INSERT INTO project_tasks VALUES (9001, 5001, 'Refactor Database Schema', 1, 102);
INSERT INTO task_comments VALUES (1, 9001, 'Started working on the migration logic.');
INSERT INTO project_assignments VALUES (10, 5001, 102, 'Lead Developer', 160);
GRANT SELECT ON departments TO junior_developer;
GRANT SELECT ON employees TO junior_developer;
GRANT SELECT ON projects TO junior_developer;
GRANT SELECT ON project_tasks TO junior_developer;
GRANT SELECT, INSERT ON task_comments TO junior_developer;
GRANT ALL PRIVILEGES ON departments TO project_manager;
GRANT ALL PRIVILEGES ON employees TO project_manager;
GRANT ALL PRIVILEGES ON projects TO project_manager;
GRANT ALL PRIVILEGES ON project_tasks TO project_manager;
GRANT ALL PRIVILEGES ON task_comments TO project_manager;
GRANT ALL PRIVILEGES ON project_assignments TO project_manager;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_employee_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
INSERT INTO departments (department_id, department_name, location_code, budget_limit, manager_employee_id, floor_number) VALUES (4, 'Operations', 'LON-01', 1000000, 101, 5);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, middle_name, active, office_phone) VALUES (104, 'David', 'Miller', 'david@company.com', '2022-05-12', 72000, 4, 'J', TRUE, '555-0199');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, manager_id, status, priority_level, client_name) VALUES (5002, 'Infrastructure Upgrade', '2023-06-01', '2024-06-01', 250000, 101, 'ACTIVE', 2, 'Global Logistics');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, estimated_hours, actual_hours, due_date) VALUES (9002, 5002, 'Replace Servers', 2, 104, 80, 10, '2023-08-30');
INSERT INTO task_comments (comment_id, task_id, comment_body, created_at, author_id, is_private, reaction_count) VALUES (2, 9002, 'Hardware delivery delayed', CURRENT_TIMESTAMP, 104, FALSE, 0);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated, start_date, end_date, cost_center) VALUES (11, 5002, 104, 'System Admin', 80, '2023-06-01', '2024-06-01', 'CC-100');
COMMIT;