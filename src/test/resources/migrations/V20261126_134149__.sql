DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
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
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building A', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Building D', 150000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Brown', 'bob.brown@corp.com', 2, '2019-11-05', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'White', 'alice.white@corp.com', 3, '2022-06-12', 65000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Black', 'charlie.black@corp.com', 4, '2018-08-30', 95000);

INSERT INTO projects (title, start_date, end_date, priority, description) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Migrate servers to cloud');
INSERT INTO projects (title, start_date, end_date, priority, description) VALUES ('Website Redesign', '2023-02-01', '2023-06-01', 2, 'Update company website');
INSERT INTO projects (title, start_date, end_date, priority, description) VALUES ('New Mobile App', '2023-03-01', '2024-03-01', 1, 'Build mobile application');
INSERT INTO projects (title, start_date, end_date, priority, description) VALUES ('Internal Portal', '2023-04-01', '2023-09-01', 3, 'Create HR portal');
INSERT INTO projects (title, start_date, end_date, priority, description) VALUES ('Data Warehouse', '2023-05-01', '2024-05-01', 2, 'Build enterprise warehouse');

INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Requirement Analysis', 'Completed', 40);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Architecture Design', 'In Progress', 80);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (2, 'Design Mockups', 'Completed', 20);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (2, 'Frontend Coding', 'Not Started', 120);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (3, 'API Development', 'In Progress', 200);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Systems Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Content Strategist');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (5, 5, 'Data Engineer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;