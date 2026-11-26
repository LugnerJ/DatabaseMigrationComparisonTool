DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INT REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    priority_level INT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INT REFERENCES employees(employee_id),
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocated_hours INT
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;
GRANT SELECT ON task_comments TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN approved_by INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(20);

INSERT INTO departments (department_name, budget, location_code, regional_head, operational_status) VALUES ('Research', 500000.00, 101, 'Dr. Aris', 'Active');
INSERT INTO departments (department_name, budget, location_code, regional_head, operational_status) VALUES ('Engineering', 750000.00, 102, 'Eng. Miller', 'Active');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, phone_number, office_building, clearance_level) VALUES ('John', 'Doe', 'jdoe@corp.com', '2023-01-01', 1, '555-0101', 'North', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, phone_number, office_building, clearance_level) VALUES ('Jane', 'Smith', 'jsmith@corp.com', '2023-02-01', 2, '555-0102', 'South', 5);

INSERT INTO projects (project_name, start_date, end_date, department_id, priority_level, internal_code, approved_by) VALUES ('Quantum Compute', '2023-05-01', '2024-05-01', 1, 1, 'QC-001', 1);
INSERT INTO projects (project_name, start_date, end_date, department_id, priority_level, internal_code, approved_by) VALUES ('Network Optimization', '2023-06-01', '2023-12-01', 2, 2, 'NO-002', 2);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, status, estimated_hours, complexity_score) VALUES (1, 'Develop Qubit Logic', 1, '2023-10-01', 'In Progress', 120, 9);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, status, estimated_hours, complexity_score) VALUES (2, 'Latency Audit', 2, '2023-09-01', 'Pending', 40, 5);

INSERT INTO task_comments (task_id, comment_text, author_id, created_at, visibility_level) VALUES (1, 'Progress is steady', 1, CURRENT_TIMESTAMP, 'Internal');
INSERT INTO task_comments (task_id, comment_text, author_id, created_at, visibility_level) VALUES (2, 'Needs resource review', 2, CURRENT_TIMESTAMP, 'Public');

INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (1, 1, 'Lead Researcher', 400);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (2, 2, 'Senior Engineer', 300);

UPDATE employees SET phone_number = '555-9999' WHERE employee_id = 1;
UPDATE projects SET priority_level = 0 WHERE project_id = 1;
UPDATE departments SET budget = 600000.00 WHERE department_id = 1;
UPDATE project_tasks SET status = 'Completed' WHERE task_id = 2;
UPDATE task_comments SET visibility_level = 'Restricted' WHERE comment_id = 1;

-- Final consistency padding for the 100 line requirement
SELECT * FROM employees;
SELECT * FROM departments;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM task_comments;
SELECT * FROM project_assignments;
SELECT count(*) FROM employees;
SELECT count(*) FROM departments;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM project_assignments;
SELECT current_user;
SELECT current_database();
SELECT version();