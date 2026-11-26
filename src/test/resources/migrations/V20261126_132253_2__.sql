DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50) UNIQUE,
    head_of_department VARCHAR(255),
    description TEXT
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(100) DEFAULT 'USA',
    is_manager BOOLEAN DEFAULT FALSE,
    skills TEXT[],
    date_of_birth DATE,
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(20),
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    assigned_manager_id INTEGER REFERENCES employees(employee_id),
    total_budget NUMERIC(15, 2),
    notes TEXT,
    milestone_date DATE,
    client_name VARCHAR(255),
    is_confidential BOOLEAN DEFAULT FALSE,
    category VARCHAR(100),
    version_number VARCHAR(20),
    tags TEXT[]
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_by VARCHAR(100),
    is_completed BOOLEAN DEFAULT FALSE,
    blocker_reason TEXT,
    priority_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_primary BOOLEAN DEFAULT TRUE,
    reports_to INTEGER REFERENCES employees(employee_id)
);

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN suffix VARCHAR(10);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN archieved_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(1024);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN override_manager_id INTEGER;

INSERT INTO departments (department_id, name, location, budget, internal_code) VALUES (1, 'Engineering', 'Building A', 500000.00, 'ENG-001');
INSERT INTO departments (department_id, name, location, budget, internal_code) VALUES (2, 'HR', 'Building B', 100000.00, 'HR-002');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, job_title) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-01', 1, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, job_title) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-15', 2, 'HR Manager');
INSERT INTO projects (project_id, project_name, status, priority, assigned_manager_id) VALUES (500, 'Migration Beta', 'Active', 1, 101);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, priority_level) VALUES (9001, 500, 'Setup Database', 101, 'In Progress', 1);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (1001, 500, 101, 'Lead Developer');