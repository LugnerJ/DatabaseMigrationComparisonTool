DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT NOT NULL,
    commented_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER
);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_milestones TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON task_comments TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

INSERT INTO departments (department_name, budget_code) VALUES ('Engineering', 'ENG-001');
INSERT INTO departments (department_name, budget_code) VALUES ('Human Resources', 'HR-002');
INSERT INTO departments (department_name, budget_code) VALUES ('Sales', 'SLS-003');
INSERT INTO departments (department_name, budget_code) VALUES ('Marketing', 'MKT-004');
INSERT INTO departments (department_name, budget_code) VALUES ('Finance', 'FIN-005');

INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 'Junior Dev');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 'HR Manager');

INSERT INTO projects (project_name, start_date, status, priority_level) VALUES ('Cloud Migration', '2023-01-01', 'in-progress', 1);
INSERT INTO projects (project_name, start_date, status, priority_level) VALUES ('Website Redesign', '2023-02-01', 'planned', 2);

INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Phase 1 Audit', '2023-03-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Migration Exec', '2023-05-01');

INSERT INTO project_tasks (milestone_id, task_description, estimated_hours, status) VALUES (1, 'Initial Database Scan', 40, 'pending');
INSERT INTO project_tasks (milestone_id, task_description, estimated_hours, status) VALUES (1, 'Security Review', 20, 'in-progress');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN middle_initial CHAR(1);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN description TEXT;

UPDATE departments SET office_location = 'Building A' WHERE department_id = 1;
UPDATE departments SET office_location = 'Building B' WHERE department_id = 2;
UPDATE departments SET office_location = 'Building C' WHERE department_id = 3;
UPDATE departments SET office_location = 'Building D' WHERE department_id = 4;
UPDATE departments SET office_location = 'Building E' WHERE department_id = 5;

UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 25000.00 WHERE project_id = 2;

UPDATE project_tasks SET priority = 'High' WHERE task_id = 1;
UPDATE project_tasks SET priority = 'Medium' WHERE task_id = 2;

UPDATE task_comments SET visibility_level = 'internal' WHERE comment_id = 1;

UPDATE project_assignments SET start_date = '2023-01-10' WHERE assignment_id = 1;

UPDATE employees SET middle_initial = 'J' WHERE employee_id = 1;
UPDATE employees SET middle_initial = 'A' WHERE employee_id = 2;
UPDATE employees SET middle_initial = 'B' WHERE employee_id = 3;

UPDATE projects SET category = 'Infrastructure' WHERE project_id = 1;
UPDATE projects SET category = 'Development' WHERE project_id = 2;

UPDATE departments SET manager_id = 1 WHERE department_id = 1;
UPDATE departments SET manager_id = 3 WHERE department_id = 2;

UPDATE project_milestones SET description = 'Verify existing schema' WHERE milestone_id = 1;
UPDATE project_milestones SET description = 'Execute data copy' WHERE milestone_id = 2;