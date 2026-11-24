DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_name VARCHAR(100),
    department_type VARCHAR(50),
    description TEXT
);

CREATE TABLE employee_details (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address TEXT,
    city VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    last_login_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES employee_details(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT,
    total_budget NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2),
    is_confidential BOOLEAN DEFAULT FALSE,
    milestone_count INTEGER,
    phase VARCHAR(50),
    technical_lead VARCHAR(100),
    client_name VARCHAR(255)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_details(id),
    role VARCHAR(50),
    assignment_date DATE DEFAULT CURRENT_DATE,
    allocation_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    notes TEXT,
    access_level VARCHAR(20),
    manager_approval BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employee_details(id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    hours_estimated INTEGER,
    hours_actual INTEGER,
    priority VARCHAR(20),
    description TEXT,
    category VARCHAR(50),
    tags VARCHAR(255),
    completion_percentage INTEGER,
    blocker_reason TEXT,
    last_updated TIMESTAMP WITH TIME ZONE
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employee_details TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE departments ADD COLUMN internal_code_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN skill_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);

INSERT INTO departments (name, code, office_location, budget) VALUES ('Engineering', 'ENG', 'Building A', 5000000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Marketing', 'MKT', 'Building B', 2000000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Human Resources', 'HR', 'Building C', 1000000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Sales', 'SAL', 'Building D', 3000000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Operations', 'OPS', 'Building E', 2500000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Finance', 'FIN', 'Building F', 1500000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Research', 'RES', 'Building G', 4000000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Legal', 'LEG', 'Building H', 800000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('IT Support', 'ITS', 'Building I', 1200000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Product', 'PRD', 'Building J', 3500000.00);