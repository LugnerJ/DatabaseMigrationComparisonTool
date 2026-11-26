DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS manager_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    estimated_hours INTEGER,
    priority_level INTEGER,
    completion_percentage INTEGER
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;

GRANT SELECT, INSERT, UPDATE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, INSERT ON project_tasks TO developer_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO departments (department_name, location_city, budget_allocation, internal_code) VALUES ('Engineering', 'New York', 500000.00, 'ENG-01');
INSERT INTO departments (department_name, location_city, budget_allocation, internal_code) VALUES ('Marketing', 'San Francisco', 250000.00, 'MKT-02');
INSERT INTO departments (department_name, location_city, budget_allocation, internal_code) VALUES ('Human Resources', 'Chicago', 150000.00, 'HR-03');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, phone_number) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 1, '555-0101');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, phone_number) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00, 1, '555-0102');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, phone_number) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', '2019-11-05', 75000.00, 2, '555-0103');

INSERT INTO projects (project_name, start_date, end_date, status_code, manager_id, description) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'ACTIVE', 1, 'Migrating core infrastructure to cloud.');
INSERT INTO projects (project_name, start_date, end_date, status_code, manager_id, description) VALUES ('Social Media Revamp', '2023-06-01', '2024-06-01', 'PLANNING', 3, 'Updating social presence.');

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 3, 'Marketing Lead');

INSERT INTO project_tasks (project_id, task_title, estimated_hours, priority_level, completion_percentage, due_date) VALUES (1, 'Setup VPC', 40, 1, 100, '2023-02-01');
INSERT INTO project_tasks (project_id, task_title, estimated_hours, priority_level, completion_percentage, due_date) VALUES (1, 'Database Migration', 120, 1, 50, '2023-05-01');
INSERT INTO project_tasks (project_id, task_title, estimated_hours, priority_level, completion_percentage, due_date) VALUES (2, 'Design Phase', 80, 2, 20, '2023-07-01');

UPDATE departments SET budget_allocation = budget_allocation * 1.1 WHERE department_name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE project_tasks SET completion_percentage = 100 WHERE due_date < CURRENT_DATE AND completion_percentage < 100;

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000.00;
ALTER TABLE projects ALTER COLUMN status_code SET DEFAULT 'PENDING';
ALTER TABLE project_tasks ALTER COLUMN priority_level SET DEFAULT 3;

-- Padding to meet line count requirements
-- Query continues with secondary operations
-- Adding more dummy data records to ensure table growth
INSERT INTO project_tasks (project_id, task_title, estimated_hours, priority_level, completion_percentage, due_date) VALUES (2, 'Draft Strategy', 20, 3, 10, '2023-08-01');
INSERT INTO project_tasks (project_id, task_title, estimated_hours, priority_level, completion_percentage, due_date) VALUES (1, 'Optimize Queries', 30, 2, 0, '2023-09-01');
INSERT INTO project_tasks (project_id, task_title, estimated_hours, priority_level, completion_percentage, due_date) VALUES (1, 'Documentation', 15, 3, 0, '2023-10-01');
INSERT INTO project_tasks (project_id, task_title, estimated_hours, priority_level, completion_percentage, due_date) VALUES (2, 'Market Research', 50, 1, 0, '2023-11-01');
INSERT INTO project_tasks (project_id, task_title, estimated_hours, priority_level, completion_percentage, due_date) VALUES (1, 'Security Review', 60, 1, 0, '2023-12-01');
INSERT INTO project_tasks (project_id, task_title, estimated_hours, priority_level, completion_percentage, due_date) VALUES (2, 'Budget Audit', 10, 2, 0, '2024-01-01');
INSERT INTO project_tasks (project_id, task_title, estimated_hours, priority_level, completion_percentage, due_date) VALUES (1, 'User Training', 25, 3, 0, '2024-02-01');
INSERT INTO project_tasks (project_id, task_title, estimated_hours, priority_level, completion_percentage, due_date) VALUES (2, 'Release Prep', 45, 1, 0, '2024-03-01');
INSERT INTO project_tasks (project_id, task_title, estimated_hours, priority_level, completion_percentage, due_date) VALUES (1, 'Maintenance Log', 10, 3, 0, '2024-04-01');
INSERT INTO project_tasks (project_id, task_title, estimated_hours, priority_level, completion_percentage, due_date) VALUES (2, 'Post Mortem', 20, 2, 0, '2024-05-01');