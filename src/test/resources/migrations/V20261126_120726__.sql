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
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    department_id INTEGER REFERENCES departments(id),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    is_active BOOLEAN DEFAULT TRUE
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
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    details TEXT,
    category VARCHAR(100)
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
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00), ('Marketing', 250000.00), ('Sales', 300000.00), ('HR', 150000.00), ('IT', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES 
('John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', 85000, 'Active'),
('Jane', 'Smith', 'jane.smith@company.com', 1, '2019-03-22', 92000, 'Active'),
('Alice', 'Johnson', 'alice.j@company.com', 2, '2021-06-10', 70000, 'Active'),
('Bob', 'Brown', 'bob.b@company.com', 3, '2022-02-14', 65000, 'On Leave'),
('Charlie', 'Davis', 'charlie.d@company.com', 5, '2018-11-30', 78000, 'Active');

INSERT INTO projects (title, description, department_id, start_date, end_date, priority) VALUES 
('Cloud Migration', 'Migrate all servers to AWS', 5, '2023-01-01', '2023-12-31', 1),
('New Website', 'Redesign customer portal', 2, '2023-04-01', '2023-09-30', 2),
('Security Audit', 'Comprehensive audit of systems', 5, '2023-05-01', '2023-07-01', 1);

INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, completion_percentage, details, category) VALUES
(1, 5, 'Setup VPC', '2023-02-01 10:00:00', 100, 'Configure network architecture', 'Network'),
(1, 5, 'Data Transfer', '2023-06-01 10:00:00', 50, 'Move legacy SQL data', 'Database'),
(2, 3, 'Draft UI', '2023-05-01 09:00:00', 80, 'Create wireframes for homepage', 'Design'),
(3, 5, 'Vulnerability scan', '2023-05-15 12:00:00', 20, 'Scan internal subnet', 'Security'),
(1, 1, 'Review access logs', '2023-07-01 17:00:00', 0, 'Clean up old permissions', 'Admin');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE projects ADD COLUMN lead_employee_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE employees ADD COLUMN qualification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN effort_hours_estimated INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;