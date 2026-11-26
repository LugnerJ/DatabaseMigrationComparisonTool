DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS system_analyst;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    department_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    contract_type VARCHAR(50),
    emergency_contact_phone VARCHAR(20),
    office_location VARCHAR(100)
);

CREATE TABLE departments (
    department_code VARCHAR(10) PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    budget_limit NUMERIC(15, 2),
    head_employee_id INTEGER REFERENCES employees(employee_id),
    established_year INTEGER,
    building_code VARCHAR(10),
    is_operational BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    client_name VARCHAR(200),
    manager_id INTEGER REFERENCES employees(employee_id),
    status_code VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    completion_percentage INTEGER DEFAULT 0,
    dependency_task_id INTEGER
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_code VARCHAR(10) REFERENCES departments(department_code),
    resource_type VARCHAR(50),
    quantity INTEGER,
    last_maintenance_date DATE,
    is_shared BOOLEAN
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    feedback_notes TEXT,
    reviewer_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    allocation_percentage INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON employees TO system_analyst;
GRANT SELECT ON departments TO system_analyst;
GRANT SELECT ON projects TO system_analyst;
GRANT SELECT ON project_tasks TO system_analyst;
GRANT SELECT ON department_resources TO system_analyst;
GRANT SELECT ON employee_performance TO system_analyst;
GRANT SELECT ON project_assignments TO system_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN regional_headquarters VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_recommendations TEXT;
ALTER TABLE employee_performance ADD COLUMN career_path_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

INSERT INTO departments (department_code, department_name, budget_limit, established_year, building_code) VALUES ('IT', 'Information Technology', 5000000, 1995, 'HQ-A');
INSERT INTO departments (department_code, department_name, budget_limit, established_year, building_code) VALUES ('HR', 'Human Resources', 1200000, 1980, 'HQ-B');
INSERT INTO departments (department_code, department_name, budget_limit, established_year, building_code) VALUES ('FIN', 'Finance', 3000000, 1975, 'HQ-C');
INSERT INTO departments (department_code, department_name, budget_limit, established_year, building_code) VALUES ('MKT', 'Marketing', 2500000, 2005, 'HQ-A');
INSERT INTO departments (department_code, department_name, budget_limit, established_year, building_code) VALUES ('OPS', 'Operations', 4000000, 1990, 'HQ-B');

INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Alice', 'Smith', 'alice@company.com', 85000, 'IT');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Bob', 'Johnson', 'bob@company.com', 75000, 'HR');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Charlie', 'Davis', 'charlie@company.com', 95000, 'FIN');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Diana', 'Prince', 'diana@company.com', 82000, 'MKT');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Evan', 'Wright', 'evan@company.com', 78000, 'OPS');