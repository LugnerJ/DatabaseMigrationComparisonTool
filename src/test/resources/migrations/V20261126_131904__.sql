DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS hr_manager_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title TEXT,
    contract_type TEXT,
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact TEXT,
    office_floor INTEGER,
    performance_score INTEGER,
    years_of_experience INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    status TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    priority_level TEXT,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name TEXT,
    quantity INTEGER,
    last_maintained DATE,
    maintenance_status TEXT,
    purchase_date DATE,
    depreciation_rate REAL
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    reviewer_id INTEGER REFERENCES employees(employee_id),
    rating INTEGER,
    comments TEXT,
    goals_met_percentage REAL,
    is_promoted BOOLEAN
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role TEXT,
    hours_per_week INTEGER,
    start_date DATE,
    is_primary_project BOOLEAN
);

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON employee_performance TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_manager_user;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN personal_email TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN desk_number TEXT;
ALTER TABLE employees ADD COLUMN secondary_department_id INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN training_status TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN biometric_id TEXT;

ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE projects ADD COLUMN project_code TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN external_reference_id TEXT;
ALTER TABLE projects ADD COLUMN funding_source TEXT;
ALTER TABLE projects ADD COLUMN compliance_officer TEXT;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name TEXT;

ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_level TEXT;
ALTER TABLE project_tasks ADD COLUMN tech_stack_required TEXT;
ALTER TABLE project_tasks ADD COLUMN time_spent_so_far INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;

ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN division_code TEXT;
ALTER TABLE departments ADD COLUMN tax_id_number TEXT;
ALTER TABLE departments ADD COLUMN building_name TEXT;
ALTER TABLE departments ADD COLUMN operating_hours TEXT;
ALTER TABLE departments ADD COLUMN contact_extension TEXT;
ALTER TABLE departments ADD COLUMN is_remote_allowed BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_language TEXT;
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE departments ADD COLUMN inventory_managed BOOLEAN;

INSERT INTO departments (name, location, budget, manager_name) VALUES ('Engineering', 'Building A', 500000.00, 'Alice Smith');
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', '2023-01-15', 85000);
INSERT INTO projects (name, status, budget_allocated) VALUES ('Migration Alpha', 'Active', 100000);