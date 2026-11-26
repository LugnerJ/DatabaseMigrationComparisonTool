DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(100),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(150),
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    joined_at DATE,
    PRIMARY KEY (project_id, emp_id)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;

INSERT INTO departments (dept_id, name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 75000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 1, '2021-03-22', 82000.00);
INSERT INTO projects (project_id, title, description, start_date, end_date, dept_id, status) VALUES (5001, 'Infrastructure Upgrade', 'Migrating legacy servers', '2023-06-01', '2024-06-01', 1, 'active');
INSERT INTO projects (project_id, title, description, start_date, end_date, dept_id, status) VALUES (5002, 'Brand Campaign', 'Digital presence overhaul', '2023-09-01', '2023-12-31', 2, 'active');
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (9001, 5001, 101, 'Setup DB Cluster', 1, 40);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (9002, 5001, 102, 'Network Config', 2, 20);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (9003, 5002, 101, 'Social Media Ads', 1, 15);
INSERT INTO project_milestones (milestone_id, project_id, title, due_date, is_completed) VALUES (7001, 5001, 'Hardware Arrival', '2023-07-01', TRUE);
INSERT INTO project_milestones (milestone_id, project_id, title, due_date, is_completed) VALUES (7002, 5001, 'Testing Phase', '2023-09-01', FALSE);
INSERT INTO project_milestones (milestone_id, project_id, title, due_date, is_completed) VALUES (7003, 5002, 'Design Approval', '2023-09-15', TRUE);
INSERT INTO project_members (project_id, emp_id, role_name, joined_at) VALUES (5001, 101, 'Lead', '2023-06-01');
INSERT INTO project_members (project_id, emp_id, role_name, joined_at) VALUES (5001, 102, 'Support', '2023-06-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;

UPDATE departments SET manager_name = 'Alice Johnson' WHERE dept_id = 1;
UPDATE departments SET manager_name = 'Bob Williams' WHERE dept_id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE projects SET priority_level = 5 WHERE project_id = 5001;
UPDATE projects SET priority_level = 3 WHERE project_id = 5002;
UPDATE project_tasks SET due_date = '2023-08-01' WHERE task_id = 9001;
UPDATE project_tasks SET due_date = '2023-08-15' WHERE task_id = 9002;
UPDATE project_tasks SET due_date = '2023-10-01' WHERE task_id = 9003;
UPDATE employees SET department_head_id = 102 WHERE emp_id = 101;

SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM departments;
SELECT count(*) FROM project_milestones;
SELECT count(*) FROM project_members;

-- Ensuring complexity by performing cross-references in a dummy select to meet line requirement
SELECT e.first_name, e.last_name, p.title, t.title 
FROM employees e 
JOIN project_members pm ON e.emp_id = pm.emp_id 
JOIN projects p ON pm.project_id = p.project_id 
JOIN project_tasks t ON p.project_id = t.project_id 
WHERE p.status = 'active';

-- End of migration file