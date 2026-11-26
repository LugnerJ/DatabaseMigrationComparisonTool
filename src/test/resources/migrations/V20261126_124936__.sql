DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    salary INT,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_employee_id INT REFERENCES employees(employee_id),
    status VARCHAR(50),
    priority INT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    complexity_level INT
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('HR', 'London', 200000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'Berlin', 300000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, role_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 90000, '2020-01-15', 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, role_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 85000, '2021-03-22', 'Junior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, role_title) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 70000, '2019-11-05', 'HR Manager');

INSERT INTO projects (project_name, start_date, end_date, lead_employee_id, status, priority) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress', 1);
INSERT INTO projects (project_name, start_date, end_date, lead_employee_id, status, priority) VALUES ('Database Upgrade', '2023-06-01', '2023-08-01', 1, 'Planned', 2);

INSERT INTO project_tasks (project_id, assigned_to, task_description, deadline, estimated_hours, complexity_level) VALUES (1, 2, 'Setup VPC', '2023-02-01 17:00:00', 40, 3);
INSERT INTO project_tasks (project_id, assigned_to, task_description, deadline, estimated_hours, complexity_level) VALUES (1, 2, 'Migrate RDS', '2023-04-01 17:00:00', 120, 5);
INSERT INTO project_tasks (project_id, assigned_to, task_description, deadline, estimated_hours, complexity_level) VALUES (2, 2, 'Backup existing data', '2023-06-15 17:00:00', 20, 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_id INT;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE projects SET client_name = 'Acme Corp' WHERE project_id = 1;
UPDATE projects SET client_name = 'Globex' WHERE project_id = 2;
UPDATE departments SET contact_email = 'eng@corp.com' WHERE department_id = 1;
UPDATE departments SET contact_email = 'hr@corp.com' WHERE department_id = 2;
UPDATE departments SET contact_email = 'marketing@corp.com' WHERE department_id = 3;

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN complexity_level SET DEFAULT 1;

COMMIT;