DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_title VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN last_modified TIMESTAMP;

INSERT INTO departments (name, location, budget, internal_code, floor_number) VALUES ('Engineering', 'Building A', 500000.00, 'ENG-001', 1);
INSERT INTO departments (name, location, budget, internal_code, floor_number) VALUES ('Marketing', 'Building B', 200000.00, 'MKT-001', 2);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, status, phone_number, emergency_contact) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 85000, 'Active', '555-0101', 'Jane Doe');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, status, phone_number, emergency_contact) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', '2021-03-22', 2, 75000, 'Active', '555-0102', 'Bob Smith');

INSERT INTO projects (project_name, start_date, end_date, department_id, priority, project_manager_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 1);
INSERT INTO projects (project_name, start_date, end_date, department_id, priority, project_manager_id) VALUES ('Brand Refresh', '2023-06-01', '2023-09-01', 2, 2, 2);

INSERT INTO tasks (project_id, task_description, assigned_to, deadline, is_completed, estimated_hours, severity_level, last_modified) VALUES (1, 'Setup VPC', 1, '2023-02-01', TRUE, 40, 'High', CURRENT_TIMESTAMP);
INSERT INTO tasks (project_id, task_description, assigned_to, deadline, is_completed, estimated_hours, severity_level, last_modified) VALUES (1, 'Database Migration', 1, '2023-03-01', FALSE, 80, 'Critical', CURRENT_TIMESTAMP);
INSERT INTO tasks (project_id, task_description, assigned_to, deadline, is_completed, estimated_hours, severity_level, last_modified) VALUES (2, 'Logo Design', 2, '2023-07-01', TRUE, 20, 'Medium', CURRENT_TIMESTAMP);

INSERT INTO project_assignments (employee_id, project_id, role_title, assigned_date) VALUES (1, 1, 'Lead Architect', '2023-01-01');
INSERT INTO project_assignments (employee_id, project_id, role_title, assigned_date) VALUES (2, 2, 'Creative Director', '2023-06-01');

INSERT INTO departments (name, location, budget, internal_code, floor_number) VALUES ('HR', 'Building C', 100000.00, 'HR-001', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, status, phone_number, emergency_contact) VALUES ('Charlie', 'Brown', 'c.brown@corp.com', '2022-11-10', 3, 60000, 'Active', '555-0103', 'Sally Brown');
INSERT INTO projects (project_name, start_date, end_date, department_id, priority, project_manager_id) VALUES ('Payroll Update', '2023-10-01', '2023-11-01', 3, 3, 3);
INSERT INTO tasks (project_id, task_description, assigned_to, deadline, is_completed, estimated_hours, severity_level, last_modified) VALUES (3, 'Tax calculation logic', 3, '2023-10-15', FALSE, 50, 'High', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (employee_id, project_id, role_title, assigned_date) VALUES (3, 3, 'HR Specialist', '2023-10-01');

INSERT INTO departments (name, location, budget, internal_code, floor_number) VALUES ('Finance', 'Building D', 300000.00, 'FIN-001', 4);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, status, phone_number, emergency_contact) VALUES ('Diana', 'Prince', 'diana.p@corp.com', '2021-05-20', 4, 95000, 'Active', '555-0104', 'Steve Trevor');
INSERT INTO projects (project_name, start_date, end_date, department_id, priority, project_manager_id) VALUES ('Q4 Budget Review', '2023-10-01', '2023-12-30', 4, 1, 4);
INSERT INTO tasks (project_id, task_description, assigned_to, deadline, is_completed, estimated_hours, severity_level, last_modified) VALUES (4, 'Revenue Analysis', 4, '2023-11-01', FALSE, 100, 'High', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (employee_id, project_id, role_title, assigned_date) VALUES (4, 4, 'Financial Analyst', '2023-10-01');

INSERT INTO departments (name, location, budget, internal_code, floor_number) VALUES ('Legal', 'Building E', 150000.00, 'LGL-001', 5);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, status, phone_number, emergency_contact) VALUES ('Edward', 'Nigma', 'ed.nigma@corp.com', '2019-02-14', 5, 110000, 'Active', '555-0105', 'Riddle Me');
INSERT INTO projects (project_name, start_date, end_date, department_id, priority, project_manager_id) VALUES ('Compliance Check', '2023-01-01', '2023-12-31', 5, 1, 5);
INSERT INTO tasks (project_id, task_description, assigned_to, deadline, is_completed, estimated_hours, severity_level, last_modified) VALUES (5, 'Annual Audit', 5, '2023-12-01', FALSE, 200, 'Critical', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (employee_id, project_id, role_title, assigned_date) VALUES (5, 5, 'Legal Counsel', '2023-01-01');

ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN attachment_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;

UPDATE employees SET performance_rating = 5 WHERE employee_id = 1;
UPDATE employees SET performance_rating = 4 WHERE employee_id = 2;
UPDATE projects SET progress_percentage = 50 WHERE project_id = 1;
UPDATE departments SET manager_name = 'Manager Alpha' WHERE department_id = 1;
UPDATE tasks SET attachment_url = 'https://files.corp.com/task1.pdf' WHERE task_id = 1;

INSERT INTO departments (name, location, budget, internal_code, floor_number, manager_name) VALUES ('IT', 'Building A', 400000.00, 'IT-001', 1, 'Manager Beta');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, status, phone_number, emergency_contact, performance_rating) VALUES ('Frank', 'Castle', 'frank.c@corp.com', '2022-01-01', 6, 90000, 'Active', '555-0106', 'Maria Castle', 3);
INSERT INTO projects (project_name, start_date, end_date, department_id, priority, project_manager_id, progress_percentage) VALUES ('Security Upgrade', '2023-09-01', '2023-12-31', 6, 1, 6, 10);
INSERT INTO tasks (project_id, task_description, assigned_to, deadline, is_completed, estimated_hours, severity_level, last_modified, attachment_url) VALUES (6, 'Firewall Hardening', 6, '2023-12-31', FALSE, 120, 'Critical', CURRENT_TIMESTAMP, 'https://files.corp.com/fw.pdf');
INSERT INTO project_assignments (employee_id, project_id, role_title, assigned_date, is_primary_assignment) VALUES (6, 6, 'Security Engineer', '2023-09-01', TRUE);

GRANT SELECT, UPDATE ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_task_assign ON tasks(assigned_to);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_proj_mgr ON projects(project_manager_id);
CREATE INDEX idx_assign_emp ON project_assignments(employee_id);
CREATE INDEX idx_assign_proj ON project_assignments(project_id);

ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN review_comments TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;

UPDATE departments SET region = 'North America' WHERE department_id = 1;
UPDATE departments SET region = 'Europe' WHERE department_id = 2;
UPDATE departments SET region = 'Asia' WHERE department_id = 3;
UPDATE departments SET region = 'South America' WHERE department_id = 4;
UPDATE departments SET region = 'Australia' WHERE department_id = 5;
UPDATE departments SET region = 'Global' WHERE department_id = 6;

UPDATE projects SET budget_total = 100000.00 WHERE project_id = 1;
UPDATE projects SET budget_total = 50000.00 WHERE project_id = 2;
UPDATE projects SET budget_total = 25000.00 WHERE project_id = 3;
UPDATE projects SET budget_total = 75000.00 WHERE project_id = 4;
UPDATE projects SET budget_total = 200000.00 WHERE project_id = 5;
UPDATE projects SET budget_total = 150000.00 WHERE project_id = 6;

COMMIT;