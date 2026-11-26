DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT, UPDATE(status) ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT, UPDATE(is_completed) ON tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A', CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (2, 'HR', 100000.00, 'Building B', CURRENT_TIMESTAMP, NULL);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 1, 90000, 'Active');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 1, 95000, 'Active');
INSERT INTO projects VALUES (1, 'Migration Project', '2023-01-01', '2024-01-01', 1, 1);
INSERT INTO tasks VALUES (1, 1, 'Configure database', 101, '2023-06-01', FALSE);
INSERT INTO tasks VALUES (2, 1, 'Run migrations', 102, '2023-07-01', FALSE);
INSERT INTO project_assignments VALUES (1, 101, 1, 'Lead Developer', 40);
INSERT INTO project_assignments VALUES (2, 102, 1, 'Junior Developer', 40);

INSERT INTO departments VALUES (3, 'Sales', 200000.00, 'Building C', CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (4, 'Marketing', 150000.00, 'Building C', CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (5, 'Support', 80000.00, 'Building D', CURRENT_TIMESTAMP, NULL);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', '2022-05-10', 2, 70000, 'Active');
INSERT INTO employees VALUES (104, 'Bob', 'White', 'bwhite@corp.com', '2022-06-15', 3, 80000, 'Active');
INSERT INTO employees VALUES (105, 'Charlie', 'Davis', 'cdavis@corp.com', '2023-01-20', 4, 75000, 'Active');
INSERT INTO projects VALUES (2, 'Website Redesign', '2023-02-01', '2023-12-31', 4, 2);
INSERT INTO tasks VALUES (3, 2, 'Design mockups', 105, '2023-09-01', FALSE);
INSERT INTO tasks VALUES (4, 2, 'Frontend implementation', 105, '2023-10-01', FALSE);
INSERT INTO project_assignments VALUES (3, 105, 2, 'Designer', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN priority VARCHAR(20);

INSERT INTO employees VALUES (106, 'David', 'Miller', 'dmiller@corp.com', '2023-02-10', 5, 60000, 'Active', '555-0101', '123 Main St');
INSERT INTO employees VALUES (107, 'Eve', 'Wilson', 'ewilson@corp.com', '2023-03-05', 5, 62000, 'Active', '555-0102', '456 Oak St');

ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_description SET NOT NULL;

INSERT INTO tasks VALUES (5, 1, 'Final Review', 101, '2023-12-01', FALSE, 'High');
INSERT INTO tasks VALUES (6, 2, 'SEO Optimization', 105, '2023-12-15', FALSE, 'Medium');
INSERT INTO project_assignments VALUES (4, 103, 2, 'Project Manager', 10);
INSERT INTO project_assignments VALUES (5, 104, 2, 'Sales Lead', 5);

UPDATE employees SET status = 'Inactive' WHERE employee_id = 107;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE projects SET budget_allocation = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget_allocation = 25000.00 WHERE project_id = 2;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (action_type, table_name) VALUES ('INITIAL_MIGRATION', 'ALL');
INSERT INTO audit_log (action_type, table_name) VALUES ('DATA_POPULATION', 'employees');
INSERT INTO audit_log (action_type, table_name) VALUES ('DATA_POPULATION', 'tasks');
INSERT INTO audit_log (action_type, table_name) VALUES ('SCHEMA_UPDATE', 'employees');
INSERT INTO audit_log (action_type, table_name) VALUES ('SCHEMA_UPDATE', 'projects');