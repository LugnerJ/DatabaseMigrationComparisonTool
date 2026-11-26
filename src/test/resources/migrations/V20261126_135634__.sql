DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code VARCHAR(50),
    head_of_department VARCHAR(100),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    office_floor INTEGER,
    internal_phone_extension VARCHAR(10),
    notes TEXT
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    manager_id INTEGER,
    date_of_birth DATE,
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    address_zip VARCHAR(20),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id),
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    client_name VARCHAR(255),
    priority_level INTEGER,
    description TEXT,
    is_confidential BOOLEAN DEFAULT FALSE,
    milestone_count INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    joined_date DATE,
    allocation_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    priority VARCHAR(20),
    status VARCHAR(50),
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    completion_percentage INTEGER DEFAULT 0,
    notes TEXT,
    created_by INTEGER REFERENCES employees(employee_id),
    modified_by INTEGER REFERENCES employees(employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_id, name, location, budget_code, head_of_department, established_date, is_active, office_floor, internal_phone_extension, notes) 
VALUES (1, 'Engineering', 'Building A', 'ENG-100', 'Alice Smith', '2020-01-01', TRUE, 2, '1001', 'Primary software dev'),
       (2, 'Sales', 'Building B', 'SAL-200', 'Bob Johnson', '2020-02-01', TRUE, 1, '2002', 'Sales and Marketing'),
       (3, 'Operations', 'Building C', 'OPS-300', 'Charlie Brown', '2020-03-01', TRUE, 3, '3003', 'Operations team');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title, manager_id, date_of_birth, address_street, address_city, address_zip, emergency_contact_name, emergency_contact_phone)
VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2021-01-01', 85000.00, 1, 'Software Engineer', NULL, '1990-05-15', 'Main St', 'Cityville', '12345', 'Jane Doe', '555-0101'),
       (102, 'Sarah', 'Connor', 'sarah.c@corp.com', '2021-06-01', 95000.00, 1, 'Senior Engineer', 101, '1988-08-20', 'Second St', 'Metropolis', '67890', 'Kyle Reese', '555-0202');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, budget, department_id, lead_employee_id, client_name, priority_level, description, is_confidential, milestone_count, created_at, updated_at)
VALUES (501, 'Alpha Upgrade', '2023-01-01', '2023-12-31', 'In Progress', 500000.00, 1, 102, 'Global Corp', 1, 'Core platform migration', FALSE, 5, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO project_members (project_id, employee_id, role_description, joined_date, allocation_percentage, is_lead)
VALUES (501, 101, 'Backend Developer', '2023-01-05', 100, FALSE),
       (501, 102, 'Project Lead', '2023-01-01', 100, TRUE);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority, status, estimated_hours, actual_hours, completion_percentage, notes, created_by, modified_by)
VALUES (9001, 501, 'Database Schema Design', 101, '2023-02-01', 'High', 'Completed', 40.0, 38.5, 100, 'All tables created', 102, 101);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN quarterly_review_month INTEGER;