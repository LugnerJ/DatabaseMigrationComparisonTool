DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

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
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    allocation_percentage NUMERIC(5, 2)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, 95000.00);
INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (5001, 'Migration Alpha', '2023-01-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, assigned_to) VALUES (9001, 5001, 'Setup DB', 1, 20, 101);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocation_percentage) VALUES (1, 5001, 101, 'Lead', 100.00);

INSERT INTO departments (dept_id, dept_name, location, budget) SELECT 3, 'Sales', 'Building C', 200000.00 WHERE NOT EXISTS (SELECT 1 FROM departments WHERE dept_id = 3);
INSERT INTO departments (dept_id, dept_name, location, budget) SELECT 4, 'Marketing', 'Building D', 150000.00 WHERE NOT EXISTS (SELECT 1 FROM departments WHERE dept_id = 4);
INSERT INTO departments (dept_id, dept_name, location, budget) SELECT 5, 'Support', 'Building E', 120000.00 WHERE NOT EXISTS (SELECT 1 FROM departments WHERE dept_id = 5);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'active' WHERE project_id = 5001;
UPDATE project_tasks SET priority = 2 WHERE task_id = 9001;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, phone_number, office_room) VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', 2, 60000.00, '555-0101', 'B101');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, phone_number, office_room) VALUES (104, 'Bob', 'White', 'bwhite@corp.com', 3, 70000.00, '555-0102', 'C202');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, phone_number, office_room) VALUES (105, 'Charlie', 'Green', 'cgreen@corp.com', 3, 72000.00, '555-0103', 'C203');

UPDATE departments SET contact_person = 'Manager 1' WHERE dept_id = 1;
UPDATE departments SET contact_person = 'Manager 2' WHERE dept_id = 2;
UPDATE departments SET contact_person = 'Manager 3' WHERE dept_id = 3;
UPDATE departments SET contact_person = 'Manager 4' WHERE dept_id = 4;
UPDATE departments SET contact_person = 'Manager 5' WHERE dept_id = 5;

INSERT INTO projects (project_id, project_name, start_date, manager_id, priority_level) VALUES (5002, 'Cloud Transition', '2023-06-01', 101, 1);
INSERT INTO projects (project_id, project_name, start_date, manager_id, priority_level) VALUES (5003, 'Marketing Campaign', '2023-07-01', 103, 2);

INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, assigned_to, due_date) VALUES (9002, 5002, 'AWS Setup', 1, 40, 102, '2023-08-01');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, assigned_to, due_date) VALUES (9003, 5002, 'Data Sync', 2, 30, 101, '2023-08-15');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, assigned_to, due_date) VALUES (9004, 5003, 'Design Ads', 1, 10, 104, '2023-07-20');

UPDATE project_assignments SET role_description = 'Senior Engineer' WHERE assignment_id = 1;
UPDATE project_assignments SET allocation_percentage = 80.00 WHERE assignment_id = 1;

COMMIT;