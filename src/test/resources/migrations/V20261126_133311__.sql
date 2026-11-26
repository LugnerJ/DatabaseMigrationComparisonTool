DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS company_locations;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS reporting_user;

CREATE TABLE company_locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    address TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    location_id INTEGER REFERENCES company_locations(location_id),
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    is_manager BOOLEAN DEFAULT FALSE,
    termination_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority SMALLINT,
    project_code VARCHAR(50) UNIQUE,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON company_locations TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;

GRANT SELECT ON company_locations TO reporting_user;
GRANT SELECT ON company_departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

INSERT INTO company_locations (name, address, city, postal_code, country) VALUES ('HQ North', '123 Tech Lane', 'San Francisco', '94105', 'USA');
INSERT INTO company_locations (name, address, city, postal_code, country) VALUES ('Berlin Office', 'Friedrichstr 100', 'Berlin', '10117', 'Germany');
INSERT INTO company_departments (location_id, name, code, budget) VALUES (1, 'Engineering', 'ENG-01', 5000000.00);
INSERT INTO company_departments (location_id, name, code, budget) VALUES (2, 'Sales', 'SAL-01', 2000000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 88000, 'Sales Manager');
INSERT INTO projects (department_id, title, status, project_code, manager_id) VALUES (1, 'Core Migration', 'In Progress', 'PROJ-001', 1);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, assigned_to, title, details, due_date, estimated_hours) VALUES (1, 1, 'Schema Design', 'Define base tables', '2023-12-31', 40);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN region VARCHAR(50);
ALTER TABLE company_locations ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE company_departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE company_locations ADD COLUMN square_footage INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_members ADD COLUMN allocated_percentage INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE company_locations ADD COLUMN facility_manager_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN primary_system_url TEXT;
ALTER TABLE employees ADD COLUMN social_security_number_mask VARCHAR(20);
ALTER TABLE projects ADD COLUMN milestones_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE company_departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_department_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN execution_order SMALLINT;
ALTER TABLE company_locations ADD COLUMN site_security_rating INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholder_emails TEXT;
ALTER TABLE project_tasks ADD COLUMN blockers_list TEXT;
ALTER TABLE company_departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_logo_path TEXT;
ALTER TABLE project_tasks ADD COLUMN last_activity_timestamp TIMESTAMP;
ALTER TABLE company_locations ADD COLUMN lease_expiry_date DATE;
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN quality_assurance_lead VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE company_departments ADD COLUMN target_market VARCHAR(100);
ALTER TABLE employees ADD COLUMN medical_conditions_disclosure TEXT;
ALTER TABLE projects ADD COLUMN client_representative VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN automated_test_result VARCHAR(20);
ALTER TABLE company_locations ADD COLUMN cafeteria_available BOOLEAN;
ALTER TABLE employees ADD COLUMN employee_handbook_signed BOOLEAN;
ALTER TABLE projects ADD COLUMN architectural_style VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;