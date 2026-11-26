DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_roles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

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
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE employee_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50),
    employee_id INTEGER REFERENCES employees(employee_id),
    start_date DATE,
    end_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    notes TEXT
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_roles TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON employee_roles TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'Building A', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Finance', 'Building D', 200000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', '2021-03-22', 72000.00, 1);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie.brown@corp.com', '2019-11-05', 65000.00, 2);
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'diana.prince@corp.com', '2022-07-10', 95000.00, 4);
INSERT INTO employees VALUES (105, 'Edward', 'Norton', 'edward.norton@corp.com', '2023-01-20', 60000.00, 3);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 'In Progress', 101);
INSERT INTO projects VALUES (2, 'Mobile App', '2024-02-01', '2024-06-30', 'Planning', 101);
INSERT INTO projects VALUES (3, 'Database Upgrade', '2024-03-01', '2024-05-30', 'Active', 102);

INSERT INTO project_tasks VALUES (1001, 1, 'Architecture Design', 101, 1, 160, 40, 25, 'Initial Phase');
INSERT INTO project_tasks VALUES (1002, 1, 'Data Migration', 102, 2, 200, 10, 5, 'Waiting for tools');
INSERT INTO project_tasks VALUES (1003, 2, 'UI Mockups', 103, 3, 80, 80, 100, 'Done');
INSERT INTO project_tasks VALUES (1004, 3, 'Patch Install', 102, 1, 40, 0, 0, 'Pending');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employee_roles ADD COLUMN responsibility_description TEXT;
ALTER TABLE projects ADD COLUMN sponsor_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN tax_code VARCHAR(20);