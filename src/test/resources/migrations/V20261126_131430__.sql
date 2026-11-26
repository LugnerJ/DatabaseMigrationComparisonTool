DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10) NOT NULL,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(200),
    office_floor INTEGER,
    has_security_clearance BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER,
    owner_id INTEGER REFERENCES employees(employee_id),
    is_public BOOLEAN DEFAULT FALSE,
    project_category VARCHAR(50),
    estimated_cost NUMERIC(15, 2),
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    access_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    status_code VARCHAR(20),
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    is_milestone BOOLEAN DEFAULT FALSE,
    notes TEXT,
    priority_weight INTEGER,
    dependency_id INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'US-NY-01', 5000000.00, CURRENT_TIMESTAMP, 101);
INSERT INTO departments VALUES (2, 'Marketing', 'US-CA-02', 2500000.00, CURRENT_TIMESTAMP, 102);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 95000.00, 1, TRUE, 'Senior Engineer', '555-0101', 'Bob Smith', 5, TRUE, 10);
INSERT INTO employees VALUES (102, 'Charlie', 'Brown', 'charlie.brown@corp.com', '2021-03-22', 82000.00, 2, TRUE, 'Marketing Lead', '555-0102', 'Lucy Brown', 3, FALSE, 6);

INSERT INTO projects VALUES (1001, 'Cloud Migration', '2023-06-01', '2024-06-01', 1, 101, TRUE, 'Infrastructure', 750000.00, 'Migrating on-prem servers to cloud');
INSERT INTO projects VALUES (1002, 'Brand Campaign', '2023-09-15', '2024-03-15', 2, 102, FALSE, 'Marketing', 200000.00, 'Global brand awareness launch');

INSERT INTO project_members (project_id, employee_id, role_description, access_level) VALUES (1001, 101, 'Lead', 10);
INSERT INTO project_members (project_id, employee_id, role_description, access_level) VALUES (1002, 102, 'Coordinator', 5);

INSERT INTO project_tasks VALUES (5001, 1001, 'Setup VPC', 101, '2023-07-01', 'COMPLETED', 40.0, 42.5, TRUE, 'Critical setup phase', 1, NULL);
INSERT INTO project_tasks VALUES (5002, 1001, 'Migrate DB', 101, '2023-08-15', 'IN_PROGRESS', 80.0, 20.0, TRUE, 'Data integrity check required', 1, 5001);

ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_manager VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(64);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);