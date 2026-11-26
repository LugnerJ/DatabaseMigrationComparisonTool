DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    status VARCHAR(50),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INTEGER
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

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 75000, 2);

INSERT INTO projects (project_id, title, description, start_date, end_date, manager_id) VALUES (1, 'Alpha', 'Migration project', '2023-01-01', '2023-12-31', 101);
INSERT INTO projects (project_id, title, description, start_date, end_date, manager_id) VALUES (2, 'Beta', 'Marketing campaign', '2023-06-01', '2024-06-01', 103);

INSERT INTO project_tasks (task_id, project_id, title, status, priority, assigned_to) VALUES (1, 1, 'Database schema design', 'Completed', 1, 101);
INSERT INTO project_tasks (task_id, project_id, title, status, priority, assigned_to) VALUES (2, 1, 'Data migration script', 'In Progress', 2, 102);
INSERT INTO project_tasks (task_id, project_id, title, status, priority, assigned_to) VALUES (3, 2, 'Market research', 'Not Started', 3, 103);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (1, 1, 101, 'Lead Architect', 1000);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2, 1, 102, 'Developer', 800);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (3, 2, 103, 'Project Coordinator', 500);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Unknown';
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;

UPDATE employees SET middle_name = 'J' WHERE emp_id = 101;
UPDATE projects SET is_active = TRUE WHERE project_id = 1;
UPDATE project_tasks SET due_date = '2023-12-01' WHERE task_id = 1;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE project_assignments SET skill_level = 5 WHERE assignment_id = 1;

INSERT INTO departments (dept_id, name, location, budget, internal_code) VALUES (3, 'HR', 'Building C', 100000, 'HR-01');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, middle_name) VALUES (104, 'David', 'Wilson', 'david@company.com', '2022-02-10', 60000, 3, 'K');
INSERT INTO projects (project_id, title, description, start_date, end_date, manager_id, is_active) VALUES (3, 'Gamma', 'Internal restructuring', '2024-01-01', '2024-12-31', 104, TRUE);
INSERT INTO project_tasks (task_id, project_id, title, status, priority, assigned_to, due_date) VALUES (4, 3, 'Policy review', 'Pending', 1, 104, '2024-03-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, skill_level) VALUES (4, 3, 104, 'HR Specialist', 200, 4);

DELETE FROM project_tasks WHERE task_id = 3;
DELETE FROM project_assignments WHERE assignment_id = 3;
DELETE FROM projects WHERE project_id = 2;

COMMIT;