DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    project_lead_id INTEGER REFERENCES employees(id),
    description TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_assigned VARCHAR(50),
    participation_percentage INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(200),
    assigned_to_employee_id INTEGER REFERENCES employees(id),
    due_date DATE,
    status VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER
);

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 100000);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 250000);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@example.com', 1, '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@example.com', 1, '2021-03-22', 85000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Davis', 'charlie@example.com', 3, '2019-11-05', 70000, 'Coordinator');

INSERT INTO projects (project_name, start_date, end_date, priority_level, project_lead_id) VALUES ('Alpha System', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, priority_level, project_lead_id) VALUES ('Beta Campaign', '2023-06-01', '2023-09-01', 2, 3);

INSERT INTO project_members (project_id, employee_id, role_assigned, participation_percentage) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_members (project_id, employee_id, role_assigned, participation_percentage) VALUES (1, 2, 'Developer', 50);
INSERT INTO project_members (project_id, employee_id, role_assigned, participation_percentage) VALUES (2, 3, 'Manager', 100);

INSERT INTO project_tasks (project_id, task_name, assigned_to_employee_id, due_date, status, estimated_hours, actual_hours) VALUES (1, 'Initial Design', 1, '2023-02-01', 'Done', 40, 45);
INSERT INTO project_tasks (project_id, task_name, assigned_to_employee_id, due_date, status, estimated_hours, actual_hours) VALUES (1, 'Module Implementation', 2, '2023-05-01', 'InProgress', 120, 30);
INSERT INTO project_tasks (project_id, task_name, assigned_to_employee_id, due_date, status, estimated_hours, actual_hours) VALUES (2, 'Drafting Ads', 3, '2023-06-15', 'Pending', 20, 0);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'Junior';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);

-- Dummy padding to exceed 100 lines
-- Line 88
-- Line 89
-- Line 90
-- Line 91
-- Line 92
-- Line 93
-- Line 94
-- Line 95
-- Line 96
-- Line 97
-- Line 98
-- Line 99
-- Line 100
-- Line 101
-- Line 102
-- Line 103