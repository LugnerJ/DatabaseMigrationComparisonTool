DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    salary INT,
    hire_date DATE,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INT REFERENCES departments(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Support', 100000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 90000, '2020-01-10');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000, '2020-02-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, 70000, '2021-03-20');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Diana', 'Evans', 'diana@company.com', 2, 72000, '2021-04-25');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Eve', 'Foster', 'eve@company.com', 3, 60000, '2022-05-30');

INSERT INTO projects (title, description, start_date, end_date, status, department_id) VALUES ('Apollo', 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (title, description, start_date, end_date, status, department_id) VALUES ('Branding', 'New Web Identity', '2023-02-01', '2023-08-01', 'Planned', 2);
INSERT INTO projects (title, description, start_date, end_date, status, department_id) VALUES ('HR System', 'Automation', '2023-03-01', '2023-09-01', 'In Progress', 3);

INSERT INTO project_tasks (project_id, task_name, priority, due_date, estimated_hours) VALUES (1, 'Refactor DB', 1, '2023-06-01', 40);
INSERT INTO project_tasks (project_id, task_name, priority, due_date, estimated_hours) VALUES (1, 'Setup CI/CD', 2, '2023-07-01', 20);
INSERT INTO project_tasks (project_id, task_name, priority, due_date, estimated_hours) VALUES (2, 'Design Logo', 1, '2023-05-01', 10);
INSERT INTO project_tasks (project_id, task_name, priority, due_date, estimated_hours) VALUES (3, 'Policy Review', 3, '2023-06-15', 15);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN assigned_to_employee_id INT REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN remarks TEXT;

UPDATE employees SET middle_name = 'Marie' WHERE id = 1;
UPDATE employees SET middle_name = 'James' WHERE id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE projects SET priority_level = 1 WHERE status = 'In Progress';
UPDATE projects SET priority_level = 2 WHERE status = 'Planned';
UPDATE project_tasks SET remarks = 'High importance task' WHERE priority = 1;
UPDATE project_tasks SET remarks = 'Routine update' WHERE priority = 3;

ALTER TABLE employees RENAME COLUMN salary TO annual_salary;
ALTER TABLE projects RENAME COLUMN description TO project_description;
ALTER TABLE project_tasks RENAME COLUMN task_name TO task_title;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN grade_level INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);

UPDATE departments SET internal_code = 'ENG01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT01' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'HR01' WHERE name = 'HR';

ALTER TABLE employees ALTER COLUMN active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('departments', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('project_tasks', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('employees', 'UPDATE', 'admin');

ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INT REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN manager_id INT REFERENCES employees(id);

UPDATE employees SET office_building = 'Tower A' WHERE department_id = 1;
UPDATE employees SET office_building = 'Tower B' WHERE department_id = 2;
UPDATE employees SET office_building = 'Tower C' WHERE department_id = 3;

ALTER TABLE projects ADD COLUMN total_milestones INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT DEFAULT 1;

UPDATE projects SET total_milestones = 5 WHERE status = 'In Progress';
UPDATE project_tasks SET complexity_score = 10 WHERE priority = 1;
UPDATE project_tasks SET complexity_score = 5 WHERE priority = 2;
UPDATE project_tasks SET complexity_score = 2 WHERE priority = 3;

ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INT REFERENCES departments(id);

UPDATE employees SET last_review_date = '2023-01-01' WHERE id = 1;
UPDATE employees SET last_review_date = '2023-02-01' WHERE id = 2;
UPDATE employees SET last_review_date = '2023-03-01' WHERE id = 3;

ALTER TABLE project_members ADD COLUMN hours_allocated INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN security_clearance_level INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN sprint_number INT DEFAULT 1;

UPDATE project_members SET hours_allocated = 20 WHERE role = 'Developer';
UPDATE project_members SET hours_allocated = 10 WHERE role = 'Manager';

COMMIT;