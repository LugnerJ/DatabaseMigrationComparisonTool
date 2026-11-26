DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    details TEXT,
    priority INTEGER,
    due_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Design', 'Building B', 200000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 75000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 2, '2022-06-01', 65000);

INSERT INTO projects (project_id, title, description, start_date, status) VALUES (101, 'Migration V1', 'Database migration project', '2023-01-01', 'active');
INSERT INTO projects (project_id, title, description, start_date, status) VALUES (102, 'UI Refactor', 'Refreshing the dashboard', '2023-02-15', 'planned');

INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, due_date) VALUES (1001, 101, 1, 'Setup Schema', 1, '2023-01-10');
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, due_date) VALUES (1002, 101, 2, 'Write Queries', 2, '2023-01-15');
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, due_date) VALUES (1003, 102, 3, 'Create Mockups', 1, '2023-03-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;

UPDATE projects SET manager_id = 1 WHERE project_id = 101;
UPDATE projects SET manager_id = 1 WHERE project_id = 102;

UPDATE project_tasks SET estimated_hours = 20, actual_hours = 18 WHERE task_id = 1001;
UPDATE project_tasks SET estimated_hours = 40, actual_hours = 35 WHERE task_id = 1002;
UPDATE project_tasks SET estimated_hours = 30, actual_hours = 25 WHERE task_id = 1003;

INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (1, 101, 1, 'Lead');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (2, 101, 2, 'Developer');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (3, 102, 3, 'Designer');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;

UPDATE departments SET internal_code = 'ENG-01', head_count = 10, is_remote = FALSE WHERE department_id = 1;
UPDATE departments SET internal_code = 'DES-01', head_count = 5, is_remote = TRUE WHERE department_id = 2;

UPDATE employees SET internal_rank = 5, certifications = 'SQL, Java' WHERE employee_id = 1;
UPDATE employees SET internal_rank = 3, certifications = 'Python, JS' WHERE employee_id = 2;
UPDATE employees SET internal_rank = 2, certifications = 'Figma, CSS' WHERE employee_id = 3;

ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;

UPDATE projects SET priority_level = 1, budget_estimate = 50000 WHERE project_id = 101;
UPDATE projects SET priority_level = 2, budget_estimate = 25000 WHERE project_id = 102;

ALTER TABLE project_tasks ADD COLUMN status_update VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;

UPDATE project_tasks SET status_update = 'In Progress', blocker_notes = 'None' WHERE task_id = 1001;
UPDATE project_tasks SET status_update = 'Pending', blocker_notes = 'Waiting for API' WHERE task_id = 1002;
UPDATE project_tasks SET status_update = 'Done', blocker_notes = 'None' WHERE task_id = 1003;

ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);

UPDATE employees SET emergency_contact_name = 'Jane Doe', emergency_contact_phone = '555-9999' WHERE employee_id = 1;
UPDATE employees SET emergency_contact_name = 'John Doe', emergency_contact_phone = '555-8888' WHERE employee_id = 2;
UPDATE employees SET emergency_contact_name = 'Bob Smith', emergency_contact_phone = '555-7777' WHERE employee_id = 3;

ALTER TABLE projects ADD COLUMN external_client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);

UPDATE projects SET external_client_name = 'Client Alpha', repository_url = 'https://github.com/org/proj1' WHERE project_id = 101;
UPDATE projects SET external_client_name = 'Client Beta', repository_url = 'https://github.com/org/proj2' WHERE project_id = 102;

ALTER TABLE departments ADD COLUMN regional_office_flag BOOLEAN;
UPDATE departments SET regional_office_flag = TRUE WHERE department_id = 1;
UPDATE departments SET regional_office_flag = FALSE WHERE department_id = 2;