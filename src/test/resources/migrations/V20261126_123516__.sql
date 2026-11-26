DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    office_location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    is_full_time BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    client_name VARCHAR(255),
    estimated_hours INTEGER,
    is_billable BOOLEAN DEFAULT FALSE,
    internal_notes TEXT
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_minutes INTEGER DEFAULT 0,
    completed_at TIMESTAMP WITH TIME ZONE,
    created_by INTEGER
);
CREATE TABLE time_entries (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    start_time TIMESTAMP WITH TIME ZONE NOT NULL,
    end_time TIMESTAMP WITH TIME ZONE NOT NULL,
    notes TEXT,
    approved BOOLEAN DEFAULT FALSE,
    hourly_rate_applied NUMERIC(10, 2)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT ALL PRIVILEGES ON TABLE departments TO application_manager;
GRANT ALL PRIVILEGES ON TABLE employees TO application_manager;
GRANT ALL PRIVILEGES ON TABLE projects TO application_manager;
GRANT ALL PRIVILEGES ON TABLE tasks TO application_manager;
GRANT ALL PRIVILEGES ON TABLE time_entries TO application_manager;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO application_manager;
GRANT SELECT ON TABLE departments TO report_viewer;
GRANT SELECT ON TABLE employees TO report_viewer;
GRANT SELECT ON TABLE projects TO report_viewer;
GRANT SELECT ON TABLE tasks TO report_viewer;
GRANT SELECT ON TABLE time_entries TO report_viewer;
GRANT SELECT ON TABLE project_assignments TO report_viewer;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_factor FLOAT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE time_entries ADD COLUMN billing_category VARCHAR(50);
ALTER TABLE time_entries ADD COLUMN location_ip VARCHAR(45);
ALTER TABLE time_entries ADD COLUMN device_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hourly_allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN termination_date TIMESTAMP WITH TIME ZONE;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('John', 'Doe', 'jdoe@example.com', '2020-01-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Jane', 'Smith', 'jsmith@example.com', '2021-05-15');
INSERT INTO projects (name, start_date) VALUES ('Database Migration', '2023-01-01');
INSERT INTO projects (name, start_date) VALUES ('Security Audit', '2023-06-01');
INSERT INTO tasks (title, status) VALUES ('Initial Setup', 'completed');
INSERT INTO tasks (title, status) VALUES ('Data Migration', 'in-progress');