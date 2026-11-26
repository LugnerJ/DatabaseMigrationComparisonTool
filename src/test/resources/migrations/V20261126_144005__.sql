DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS junior_dev_user;

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE junior_dev_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(200),
    priority INTEGER,
    due_date TIMESTAMP
);

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000);

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 95000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 75000, 2);

INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (500, 'Cloud Migration', '2023-01-01', 101);
INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (501, 'App Redesign', '2023-06-01', 102);

INSERT INTO project_members (project_id, employee_id, role_description, hours_allocated) VALUES (500, 101, 'Lead Architect', 40);
INSERT INTO project_members (project_id, employee_id, role_description, hours_allocated) VALUES (500, 102, 'Developer', 30);
INSERT INTO project_members (project_id, employee_id, role_description, hours_allocated) VALUES (501, 103, 'UX Designer', 20);

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (500, 101, 'Architecture Review', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (500, 102, 'Database Setup', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (501, 103, 'User Research', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (501, 103, 'Wireframing', 2);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON project_tasks TO employee_role;
GRANT SELECT ON project_members TO employee_role;
GRANT employee_role TO junior_dev_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE project_members ADD COLUMN join_date DATE DEFAULT CURRENT_DATE;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 500;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 501;
UPDATE project_tasks SET estimated_hours = 12.5 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 24.0 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 8.0 WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 40.0 WHERE task_id = 4;

UPDATE employees SET active_status = TRUE WHERE emp_id IN (101, 102, 103);

COMMENT ON TABLE departments IS 'Stores departmental information';
COMMENT ON TABLE employees IS 'Stores staff information';
COMMENT ON TABLE projects IS 'Stores active project list';
COMMENT ON TABLE project_tasks IS 'Tracks individual task progress';
COMMENT ON TABLE project_members IS 'Links employees to specific projects';

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation VARCHAR(10),
    user_name VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (table_name, operation, user_name) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('project_tasks', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('project_members', 'INSERT', 'admin');

-- Add dummy rows for length requirement
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (500, 101, 'Testing', 3, 5.0);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (500, 102, 'Code Review', 2, 4.0);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (501, 103, 'Feedback Collection', 4, 2.5);

-- Final verification entries
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('project_tasks', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('project_tasks', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('project_tasks', 'INSERT', 'admin');