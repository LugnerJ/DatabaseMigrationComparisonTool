DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-05-22', 1, 92000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'Johnson', 'bob.johnson@example.com', '2021-03-10', 2, 70000.00);

INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 1, 'in-progress');
INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Cloud Infra', '2023-06-01', '2024-06-01', 1, 'planned');

INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 1, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, estimated_hours) VALUES (1, 'Data Import', 2, 2, 80);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, estimated_hours) VALUES (2, 'Networking', 1, 3, 120);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN organization_unit VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;