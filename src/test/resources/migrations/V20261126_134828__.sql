DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS app_user_admin;
DROP ROLE IF EXISTS app_user_staff;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INT
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL,
    manager_id INT REFERENCES employees(employee_id),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    assigned_to INT REFERENCES employees(employee_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    commenter_id INT REFERENCES employees(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_id INT REFERENCES project_tasks(task_id),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE staff_role;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_staff WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO app_user_admin;
GRANT staff_role TO app_user_staff;

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON employees TO staff_role;
GRANT SELECT ON departments TO staff_role;
GRANT SELECT ON projects TO staff_role;
GRANT SELECT ON project_members TO staff_role;
GRANT SELECT ON project_tasks TO staff_role;
GRANT SELECT ON task_comments TO staff_role, manager_role;

INSERT INTO employees (first_name, last_name, email, hire_date, salary_grade) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 5);
INSERT INTO employees (first_name, last_name, email, hire_date, salary_grade) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 4);

INSERT INTO departments (department_name, manager_id, budget) VALUES ('Engineering', 1, 500000.00);
INSERT INTO departments (department_name, manager_id, budget) VALUES ('Marketing', 2, 250000.00);

INSERT INTO projects (project_name, department_id, start_date, status) VALUES ('Cloud Migration', 1, '2023-05-01', 'In Progress');
INSERT INTO projects (project_name, department_id, start_date, status) VALUES ('Branding Update', 2, '2023-06-01', 'Planned');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Setup Cluster', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Database Tuning', 2, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Logo Design', 3, 2);

INSERT INTO task_comments (task_id, commenter_id, comment_body) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, commenter_id, comment_body) VALUES (2, 1, 'Waiting for resources');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN urgency_level INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN completion_status VARCHAR(20);

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_assign ON project_tasks(assigned_to);

UPDATE employees SET salary_grade = salary_grade + 1 WHERE hire_date < '2021-01-01';
UPDATE projects SET urgency_level = 1 WHERE status = 'In Progress';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Consultant');

INSERT INTO project_assignments (project_id, task_id, completion_status) VALUES (1, 1, 'Completed');
INSERT INTO project_assignments (project_id, task_id, completion_status) VALUES (1, 2, 'In Progress');

VACUUM ANALYZE employees;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_tasks;