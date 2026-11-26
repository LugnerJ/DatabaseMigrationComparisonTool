DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    performance_rating INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_allocated NUMERIC(5, 1),
    role_description VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, NOW(), TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, NOW(), TRUE);
INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'jdoe@company.com', '2020-01-15', 85000.00, 5, 'Senior Engineer');
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'jsmith@company.com', '2021-03-22', 92000.00, 4, 'Lead Developer');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-06-01', '2024-06-01', 1, 'Active');
INSERT INTO project_tasks VALUES (5001, 1, 'Database Schema Refactoring', 101, '2023-12-31 23:59:59', 8, FALSE);
INSERT INTO project_tasks VALUES (5002, 1, 'API Documentation', 102, '2023-11-30 17:00:00', 3, FALSE);
INSERT INTO task_comments VALUES (9001, 5001, 'Starting refactor phase.', 101, NOW());
INSERT INTO task_comments VALUES (9002, 5002, 'API specs are almost ready.', 102, NOW());
INSERT INTO project_assignments VALUES (10, 1, 101, 40.0, 'Technical Lead');
INSERT INTO project_assignments VALUES (11, 1, 102, 35.0, 'Backend Developer');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(18, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE projects SET budget_total = 120000.00 WHERE project_id = 1;
UPDATE project_tasks SET estimated_hours = 120, actual_hours = 45 WHERE task_id = 5001;
UPDATE project_tasks SET estimated_hours = 40, actual_hours = 10 WHERE task_id = 5002;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(50)
);

INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('project_tasks', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('task_comments', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('project_assignments', 'INSERT', 'admin');

COMMENT ON TABLE departments IS 'Department organizational data';
COMMENT ON TABLE employees IS 'Employee personnel files';
COMMENT ON TABLE projects IS 'Active and historical project tracking';
COMMENT ON TABLE project_tasks IS 'Granular task management for projects';
COMMENT ON TABLE task_comments IS 'Communication thread for tasks';
COMMENT ON TABLE project_assignments IS 'Mapping of employees to project workloads';

SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM audit_log;