DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user;

CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(10),
    region_code VARCHAR(10)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INT REFERENCES departments(department_id),
    salary INT,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address TEXT,
    city VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(100),
    status VARCHAR(50),
    notes TEXT,
    emergency_contact VARCHAR(255)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INT,
    lead_employee_id INT REFERENCES employees(employee_id),
    status VARCHAR(50),
    priority INT,
    phase VARCHAR(50),
    tags TEXT,
    client_name VARCHAR(255),
    category VARCHAR(100),
    is_internal BOOLEAN,
    version VARCHAR(20)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_date DATE,
    hours_allocated INT,
    is_lead BOOLEAN,
    access_level INT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    difficulty_rating INT,
    estimated_hours INT,
    actual_hours INT,
    milestone_id INT,
    description TEXT,
    is_blocked BOOLEAN,
    dependency_task_id INT
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN office_floor INT;
ALTER TABLE employees ADD COLUMN desk_number INT;
ALTER TABLE employees ADD COLUMN remote_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN clearance_level INT;

ALTER TABLE projects ADD COLUMN archieved BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE projects ADD COLUMN sustainability_index INT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE projects ADD COLUMN launch_quarter VARCHAR(10);
ALTER TABLE projects ADD COLUMN secondary_contact VARCHAR(255);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_lead ON projects(lead_employee_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);

INSERT INTO departments VALUES (1, 'Engineering', 500000, 'Building A', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'eng@company.com', TRUE, 'A1', 'NORTH');
INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@test.com', '2020-01-01', 1, 80000, 'Developer', '555-0101', '123 Main', 'New York', '10001', 'USA', 'Active', 'None', 'Jane Doe', 'Middle', '1990-01-01', 'USA', 'Single', '555-0202', 'O+', 1, 101, TRUE, 5);
INSERT INTO projects VALUES (1, 'Apollo', 'Mars Project', '2023-01-01', '2025-01-01', 1000000, 1, 'In Progress', 1, 'Phase 1', 'Science', 'NASA', 'Research', FALSE, '1.0.0', FALSE, 'Public', 'http://repo.com', 'http://docs.com', 'ISO', 10, 8, 'Aerospace', 'Q1', 'Admin');
INSERT INTO project_members VALUES (1, 1, 1, 'Lead', '2023-01-01', 40, TRUE, 5);
INSERT INTO project_tasks VALUES (1, 1, 'Design', 1, '2023-06-01', 'Open', 3, 100, 0, 1, 'System Architecture', FALSE, NULL)