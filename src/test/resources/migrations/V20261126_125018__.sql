DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) NOT NULL,
    manager_id INT REFERENCES employees(employee_id),
    budget_limit NUMERIC(15, 2) DEFAULT 0.00,
    headcount_capacity INT DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INT DEFAULT 1,
    status_code VARCHAR(20) DEFAULT 'PLANNING',
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_assignment VARCHAR(50) DEFAULT 'CONTRIBUTOR',
    joining_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    task_description TEXT,
    estimated_hours INT DEFAULT 0,
    actual_hours INT DEFAULT 0,
    due_date DATE,
    completion_percentage INT DEFAULT 0,
    task_priority VARCHAR(20) DEFAULT 'MEDIUM'
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@enterprise.com', '2020-01-15', 75000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@enterprise.com', '2019-05-20', 85000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Johnson', 'alice.j@enterprise.com', '2021-03-10', 92000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Bob', 'Brown', 'bob.brown@enterprise.com', '2022-08-01', 68000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie.d@enterprise.com', '2023-01-15', 71000.00);

INSERT INTO departments (department_name, location_code, manager_id, budget_limit, headcount_capacity) VALUES ('Engineering', 'NYC-01', 1, 500000.00, 50);
INSERT INTO departments (department_name, location_code, manager_id, budget_limit, headcount_capacity) VALUES ('Operations', 'LON-02', 2, 300000.00, 30);
INSERT INTO departments (department_name, location_code, manager_id, budget_limit, headcount_capacity) VALUES ('Marketing', 'SFO-03', 3, 250000.00, 20);

INSERT INTO projects (project_name, department_id, start_date, status_code) VALUES ('Cloud Migration', 1, '2023-06-01', 'ACTIVE');
INSERT INTO projects (project_name, department_id, start_date, status_code) VALUES ('Data Warehouse', 1, '2023-09-15', 'PLANNING');
INSERT INTO projects (project_name, department_id, start_date, status_code) VALUES ('Customer Survey', 3, '2024-01-10', 'ACTIVE');

INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (1, 4, 'DEVELOPER');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (1, 5, 'TESTER');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (2, 4, 'ARCHITECT');

INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours, due_date) VALUES (1, 4, 'Setup Kubernetes Cluster', 40, '2023-07-01');
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours, due_date) VALUES (1, 5, 'Write Unit Tests', 20, '2023-07-05');
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours, due_date) VALUES (2, 4, 'Design Schema', 60, '2023-10-01');
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours, due_date) VALUES (3, 3, 'Create Feedback Form', 10, '2024-01-20');
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours, due_date) VALUES (3, 5, 'Analyze Responses', 30, '2024-02-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;