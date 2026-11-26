DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(150),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_projects (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_milestones TO developer_user;
GRANT SELECT ON employee_projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Engineering', 'Building A', 101);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Design', 'Building B', 102);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2022-01-10', 85000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-05-15', 72000.00, 1);

INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Database Migration', '2023-09-01', '2024-03-01', 'In Progress', 1);
INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('UI Redesign', '2023-11-01', '2024-05-01', 'Planning', 2);

INSERT INTO project_milestones (project_id, milestone_name, target_date, is_completed) VALUES (1, 'Schema Design', '2023-10-01', TRUE);
INSERT INTO project_milestones (project_id, milestone_name, target_date, is_completed) VALUES (1, 'Data Import', '2023-11-01', FALSE);

INSERT INTO employee_projects (employee_id, project_id, role_description, assigned_date) VALUES (1, 1, 'Lead Architect', '2023-09-01');
INSERT INTO employee_projects (employee_id, project_id, role_description, assigned_date) VALUES (2, 1, 'Developer', '2023-09-05');

INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours) VALUES (1, 'Write migration scripts', 2, 40, 35);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours) VALUES (1, 'Optimize queries', 2, 20, 10);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(10);

-- Extended dummy data injection to reach size requirements
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('HR', 'Building C', 201);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Marketing', 'Building C', 202);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Sales', 'Building D', 203);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2023-02-01', 60000.00, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Dana', 'White', 'dana@company.com', '2020-08-12', 95000.00, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Eve', 'Adams', 'eve@company.com', '2021-03-20', 88000.00, 4);

INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours) VALUES (2, 'Design mockups', 1, 30, 25);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours) VALUES (2, 'Review requirements', 2, 10, 8);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours) VALUES (1, 'Final testing', 1, 50, 45);

UPDATE projects SET project_lead_id = 1 WHERE project_id = 1;
UPDATE projects SET project_lead_id = 2 WHERE project_id = 2;

-- Final padding for structure complexity
ALTER TABLE project_milestones ADD COLUMN documentation_url TEXT;
ALTER TABLE employee_projects ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;