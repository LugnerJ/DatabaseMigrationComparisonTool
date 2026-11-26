DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary_grade INTEGER,
    performance_score FLOAT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to_employee_id INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary_grade, performance_score) VALUES (101, 'Alice', 'Smith', 'alice.smith@company.com', 1, 5, 95.5);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary_grade, performance_score) VALUES (102, 'Bob', 'Jones', 'bob.jones@company.com', 1, 4, 88.0);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary_grade, performance_score) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@company.com', 2, 3, 90.2);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (1002, 'Mobile App', '2023-06-01', '2024-06-01', 'PLANNED', 2);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to_employee_id, estimated_hours, actual_hours, deadline) VALUES (5001, 1001, 'Setup Load Balancer', 101, 40, 35, '2023-03-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to_employee_id, estimated_hours, actual_hours, deadline) VALUES (5002, 1001, 'Configure Database', 102, 60, 55, '2023-04-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to_employee_id, estimated_hours, actual_hours, deadline) VALUES (5003, 1002, 'Design UX Flows', 103, 80, 70, '2023-08-01 17:00:00');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, assignment_date) VALUES (1, 1001, 101, 'Lead Architect', '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, assignment_date) VALUES (2, 1001, 102, 'Backend Developer', '2023-01-05');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, assignment_date) VALUES (3, 1002, 103, 'UI Designer', '2023-06-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;

UPDATE projects SET manager_id = 101 WHERE project_id = 1001;
UPDATE projects SET manager_id = 102 WHERE project_id = 1002;

UPDATE departments SET manager_name = 'Jane Doe' WHERE department_id = 1;
UPDATE departments SET manager_name = 'John Doe' WHERE department_id = 2;
UPDATE departments SET manager_name = 'Alice Doe' WHERE department_id = 3;

ALTER TABLE employees ALTER COLUMN performance_score SET DEFAULT 0.0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.0;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN assignment_date SET DEFAULT CURRENT_DATE;

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary_grade, performance_score) VALUES (104, 'David', 'White', 'david.white@company.com', 3, 2, 85.0);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary_grade, performance_score) VALUES (105, 'Eve', 'Black', 'eve.black@company.com', 3, 1, 82.0);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to_employee_id, estimated_hours, actual_hours, deadline) VALUES (5004, 1001, 'Testing', 101, 20, 15, '2023-11-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to_employee_id, estimated_hours, actual_hours, deadline) VALUES (5005, 1001, 'Documentation', 102, 10, 8, '2023-12-01 17:00:00');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, assignment_date) VALUES (4, 1002, 101, 'Reviewer', '2023-07-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, assignment_date) VALUES (5, 1002, 102, 'Consultant', '2023-07-01');

COMMIT;