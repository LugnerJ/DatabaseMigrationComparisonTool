DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name TEXT,
    location_city TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    role_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact_phone VARCHAR(20),
    office_floor INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    total_estimated_hours INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    estimated_cost INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    allocation_percentage INTEGER,
    assigned_on TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, employee_id)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

INSERT INTO departments (name, code, budget, manager_name, location_city) 
VALUES ('Engineering', 'ENG', 500000.00, 'Alice Smith', 'New York'),
       ('Marketing', 'MKT', 250000.00, 'Bob Jones', 'Chicago'),
       ('Human Resources', 'HR', 100000.00, 'Charlie Brown', 'Austin');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title)
VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 95000, 'Senior Dev'),
       ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 88000, 'DevOps'),
       ('Sam', 'Wilson', 'sam.wilson@corp.com', 2, '2019-11-05', 75000, 'Content Manager');

INSERT INTO projects (title, description, start_date, end_date, priority_level, status, total_estimated_hours, department_id)
VALUES ('Cloud Migration', 'Migrate on-prem servers', '2023-01-01', '2023-12-31', 1, 'In-Progress', 1200, 1),
       ('Q4 Branding', 'New logo campaign', '2023-10-01', '2023-12-01', 2, 'Planned', 200, 2);

INSERT INTO tasks (project_id, assigned_to, task_name, details, due_date, complexity_score, estimated_cost)
VALUES (1, 1, 'Setup Terraform', 'Define infra as code', '2023-02-01', 8, 5000),
       (1, 2, 'Dockerize Apps', 'Convert legacy apps', '2023-03-01', 9, 7000),
       (2, 3, 'Draft Press Release', 'Announce new brand', '2023-10-15', 5, 1000);

INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage)
VALUES (1, 1, 'Lead Architect', 50),
       (1, 2, 'Infrastructure Lead', 100),
       (2, 3, 'Project Coordinator', 80);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN internal_website_url TEXT;
ALTER TABLE departments ADD COLUMN headquarters_address TEXT;
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_approved_by VARCHAR(255);
ALTER TABLE projects ADD COLUMN sponsor_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hardware_provided BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN workspace_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_director VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_assignments ADD COLUMN manager_approval_date TIMESTAMP WITH TIME ZONE;