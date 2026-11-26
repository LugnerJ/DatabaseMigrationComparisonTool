DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS readonly_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocated_hours INTEGER
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;

GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON project_tasks TO readonly_user;
GRANT SELECT ON task_comments TO readonly_user;
GRANT SELECT ON project_assignments TO readonly_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 250000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 95000, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 98000, TRUE);
INSERT INTO employees VALUES (103, 'Alice', 'Johnson', 'alice.j@corp.com', 2, '2019-11-05', 85000, TRUE);
INSERT INTO employees VALUES (104, 'Bob', 'Williams', 'bob.w@corp.com', 3, '2022-06-12', 75000, TRUE);

INSERT INTO projects VALUES (1001, 'Database Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1);
INSERT INTO projects VALUES (1002, 'Cloud Transition', '2023-06-01', '2024-06-01', 'PLANNING', 2);

INSERT INTO project_tasks VALUES (5001, 1001, 'Setup Cluster', 'Configure PG 16 instance', 101, '2023-05-01 17:00:00');
INSERT INTO project_tasks VALUES (5002, 1001, 'Data Scrubbing', 'Clean sensitive fields', 102, '2023-06-01 17:00:00');

INSERT INTO task_comments VALUES (9001, 5001, 'Initial setup complete.', 101, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (9002, 5001, 'Proceeding to schema validation.', 102, CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (1, 1001, 101, 'Lead Architect', 40);
INSERT INTO project_assignments VALUES (2, 1001, 102, 'Database Admin', 35);
INSERT INTO project_assignments VALUES (3, 1002, 103, 'Project Coordinator', 20);
INSERT INTO project_assignments VALUES (4, 1002, 104, 'Creative Director', 25);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN start_date_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN end_date_assignment DATE;

UPDATE employees SET middle_name = 'X' WHERE employee_id = 101;
UPDATE projects SET budget_estimate = 100000.00 WHERE project_id = 1001;
UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 5001;
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 9001;
UPDATE project_assignments SET start_date_assignment = '2023-01-01' WHERE assignment_id = 1;

INSERT INTO departments (department_id, department_name, internal_code) VALUES (4, 'Sales', 'SLS-01');
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (105, 'Charlie', 'Brown', 'c.brown@corp.com', 65000);
INSERT INTO projects (project_id, project_name, budget_estimate) VALUES (1003, 'Q4 Audit', 50000.00);
INSERT INTO project_tasks (task_id, project_id, title, estimated_hours) VALUES (5003, 1003, 'Compile Reports', 10);
INSERT INTO task_comments (comment_id, task_id, comment_body) VALUES (9003, 5003, 'Reports pending review.');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, allocated_hours) VALUES (5, 1003, 105, 10);

DELETE FROM task_comments WHERE comment_id = 9003;
DELETE FROM project_assignments WHERE assignment_id = 5;
DELETE FROM project_tasks WHERE task_id = 5003;
DELETE FROM projects WHERE project_id = 1003;
DELETE FROM employees WHERE employee_id = 105;
DELETE FROM departments WHERE department_id = 4;

-- End of Migration Script
-- Ensuring final state stability
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM departments;
SELECT COUNT(*) FROM project_tasks;
SELECT COUNT(*) FROM task_comments;
SELECT COUNT(*) FROM project_assignments;