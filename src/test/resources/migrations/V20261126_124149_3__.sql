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
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    comments TEXT
);

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

GRANT ALL PRIVILEGES ON employees TO project_manager;
GRANT ALL PRIVILEGES ON departments TO project_manager;
GRANT ALL PRIVILEGES ON projects TO project_manager;
GRANT ALL PRIVILEGES ON project_tasks TO project_manager;
GRANT ALL PRIVILEGES ON project_members TO project_manager;

INSERT INTO departments (department_name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (department_name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 95000.00);

INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'active');
INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Brand Launch', '2023-06-01', '2023-09-01', 2, 'planned');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup VPC', 1, '2023-02-01', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Database Mig', 2, '2023-03-01', 80);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);

-- Extending table logic and structure
INSERT INTO employees (first_name, last_name, email, salary, middle_name) VALUES ('Alice', 'Brown', 'alice@corp.com', 75000.00, 'Marie');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'DBA');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 3, 'Marketing Lead');

-- Adding more dummy data to ensure high volume of entries
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, actual_hours, comments) VALUES (2, 'Design Logo', 3, '2023-06-15', 20, 15, 'Completed early');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, actual_hours, comments) VALUES (2, 'Campaign Setup', 3, '2023-07-01', 50, 45, 'On track');

ALTER TABLE departments ALTER COLUMN location SET DATA TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);

-- Final verification entries
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('System', 'Admin', 'admin@corp.com', 120000.00);
INSERT INTO projects (project_name, start_date, department_id, status) VALUES ('Internal Audit', '2023-10-01', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (3, 'Compliance Check', 4, '2023-11-01');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, 4, 'Auditor');

-- Ensure permissions apply correctly
GRANT USAGE ON SCHEMA public TO project_manager;
GRANT USAGE ON SCHEMA public TO data_analyst;