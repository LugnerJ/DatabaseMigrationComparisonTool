DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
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
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date DATE,
    role_description TEXT
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-01', 85000, 'Active');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-15', 92000, 'Active');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 100000, 101);
INSERT INTO tasks VALUES (1, 1, 'Database Schema Design', 1, '2023-06-01 17:00:00');
INSERT INTO tasks VALUES (2, 1, 'API Documentation', 2, '2023-07-01 17:00:00');
INSERT INTO project_assignments VALUES (1, 101, 1, '2023-01-05', 'Lead Architect');
INSERT INTO project_assignments VALUES (2, 102, 1, '2023-01-05', 'Senior Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(employee_id);

INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', 2, '2022-05-10', 75000, 'Active');
INSERT INTO employees VALUES (104, 'Bob', 'White', 'bob.white@corp.com', 3, '2022-06-20', 65000, 'Active');
INSERT INTO projects VALUES (2, 'Market Analysis', '2023-02-01', '2023-08-01', 50000, 103);
INSERT INTO tasks VALUES (3, 2, 'Data Collection', 3, '2023-04-01 17:00:00');
INSERT INTO project_assignments VALUES (3, 103, 2, '2023-02-05', 'Marketing Specialist');

INSERT INTO departments VALUES (5, 'Legal', 'Building E', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (105, 'Charlie', 'Green', 'charlie.green@corp.com', 4, '2023-01-10', 70000, 'Active');
INSERT INTO projects VALUES (3, 'Policy Review', '2023-03-01', '2023-09-01', 25000, 105);
INSERT INTO tasks VALUES (4, 3, 'Drafting Contracts', 1, '2023-05-01 17:00:00');
INSERT INTO project_assignments VALUES (4, 105, 3, '2023-03-05', 'Legal Counsel');

INSERT INTO departments VALUES (6, 'Finance', 'Building F', 400000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (106, 'David', 'Black', 'david.black@corp.com', 6, '2023-02-15', 95000, 'Active');
INSERT INTO projects VALUES (4, 'Q3 Financial Report', '2023-04-01', '2023-10-01', 30000, 106);
INSERT INTO tasks VALUES (5, 4, 'Audit', 1, '2023-08-01 17:00:00');
INSERT INTO project_assignments VALUES (5, 106, 4, '2023-04-05', 'Financial Analyst');

INSERT INTO employees VALUES (107, 'Eva', 'Blue', 'eva.blue@corp.com', 4, '2023-03-01', 60000, 'Active');
INSERT INTO employees VALUES (108, 'Frank', 'Yellow', 'frank.yellow@corp.com', 5, '2023-04-01', 55000, 'Active');
INSERT INTO projects VALUES (5, 'Training', '2023-05-01', '2023-11-01', 15000, 101);
INSERT INTO tasks VALUES (6, 5, 'Session Planning', 3, '2023-06-01 17:00:00');
INSERT INTO project_assignments VALUES (6, 107, 5, '2023-05-05', 'Instructor');

ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_status BOOLEAN DEFAULT FALSE;

UPDATE employees SET phone_number = '555-0101', address = '123 Maple St' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak St' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103', address = '789 Pine St' WHERE employee_id = 103;
UPDATE employees SET phone_number = '555-0104', address = '321 Elm St' WHERE employee_id = 104;
UPDATE employees SET phone_number = '555-0105', address = '654 Birch St' WHERE employee_id = 105;
UPDATE employees SET phone_number = '555-0106', address = '987 Cedar St' WHERE employee_id = 106;
UPDATE employees SET phone_number = '555-0107', address = '159 Walnut St' WHERE employee_id = 107;
UPDATE employees SET phone_number = '555-0108', address = '357 Ash St' WHERE employee_id = 108;

UPDATE projects SET description = 'Full scale cloud migration' WHERE project_id = 1;
UPDATE projects SET description = 'Annual market analysis report' WHERE project_id = 2;
UPDATE projects SET description = 'Review of company policies' WHERE project_id = 3;
UPDATE projects SET description = 'Detailed Q3 report' WHERE project_id = 4;
UPDATE projects SET description = 'Employee training workshops' WHERE project_id = 5;

ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(department_id);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE project_assignments ADD COLUMN hours_worked INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);