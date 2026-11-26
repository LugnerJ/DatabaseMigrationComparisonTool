DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    office_code INTEGER
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed, actual_hours) ON tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, location, budget, manager_name) VALUES ('Engineering', 'Building A', 5000000, 'Alice Smith');
INSERT INTO departments (name, location, budget, manager_name) VALUES ('Marketing', 'Building B', 2000000, 'Bob Jones');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Charlie', 'Davis', 'charlie@example.com', 'Lead Developer');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Eve', 'White', 'eve@example.com', 'Junior Developer');
INSERT INTO projects (name, start_date, status, department_id) VALUES ('Cloud Migration', '2023-01-01', 'In Progress', 1);
INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (1, 'Database Schema Design', 1, 1, 40);
INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (1, 'API Integration', 2, 2, 80);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Contributor');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN efficiency_score INTEGER;

INSERT INTO departments (name, location, budget, manager_name) VALUES ('Sales', 'Building C', 1000000, 'Frank Miller');
INSERT INTO departments (name, location, budget, manager_name) VALUES ('HR', 'Building D', 500000, 'Grace Lee');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (2, 'Hank', 'Hill', 'hank@example.com', 'Marketing Lead');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (3, 'Ivy', 'Sun', 'ivy@example.com', 'Account Manager');
INSERT INTO projects (name, start_date, status, department_id) VALUES ('Summer Campaign', '2023-06-01', 'Planned', 2);
INSERT INTO projects (name, start_date, status, department_id) VALUES ('Recruitment Drive', '2023-09-01', 'Planned', 3);
INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (2, 'Ads Campaign', 3, 2, 100);
INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (3, 'Interviewing', 4, 3, 200);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Manager');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 4, 'HR Specialist');

ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER;

UPDATE departments SET region = 'North' WHERE department_id = 1;
UPDATE departments SET region = 'East' WHERE department_id = 2;
UPDATE departments SET region = 'West' WHERE department_id = 3;
UPDATE departments SET region = 'South' WHERE department_id = 4;
UPDATE employees SET address = '123 Maple St' WHERE employee_id = 1;
UPDATE employees SET address = '456 Oak Ave' WHERE employee_id = 2;
UPDATE employees SET address = '789 Pine Rd' WHERE employee_id = 3;
UPDATE employees SET address = '101 Birch Ln' WHERE employee_id = 4;
UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;
UPDATE projects SET priority_level = 3 WHERE project_id = 3;
UPDATE tasks SET notes = 'Critical path' WHERE task_id = 1;
UPDATE tasks SET notes = 'Secondary focus' WHERE task_id = 2;
UPDATE tasks SET notes = 'Draft phase' WHERE task_id = 3;
UPDATE tasks SET notes = 'Ongoing' WHERE task_id = 4;
UPDATE project_assignments SET efficiency_score = 95 WHERE assignment_id = 1;
UPDATE project_assignments SET efficiency_score = 80 WHERE assignment_id = 2;
UPDATE project_assignments SET efficiency_score = 90 WHERE assignment_id = 3;
UPDATE project_assignments SET efficiency_score = 85 WHERE assignment_id = 4;