DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_metadata;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_metadata (
    key_name VARCHAR(100) PRIMARY KEY,
    key_value TEXT,
    last_updated TIMESTAMP
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Senior Engineer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 90000, 'Lead Architect');
INSERT INTO projects VALUES (50, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO project_tasks VALUES (1000, 50, 'Setup Database', 1, '2023-02-01 12:00:00');
INSERT INTO project_tasks VALUES (1001, 50, 'Deploy API', 2, '2023-03-01 12:00:00');
INSERT INTO project_assignments VALUES (5000, 101, 50, 'Backend Developer', CURRENT_TIMESTAMP);
INSERT INTO company_metadata VALUES ('version', '1.0.0', CURRENT_TIMESTAMP);
INSERT INTO company_metadata VALUES ('maintenance_mode', 'false', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE company_metadata ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE company_metadata ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE company_metadata ADD COLUMN environment_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_granted_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE company_metadata ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_metadata ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(255);
ALTER TABLE projects ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN physical_address_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE company_metadata ADD COLUMN configuration_path TEXT;
ALTER TABLE company_metadata ADD COLUMN max_concurrent_users INTEGER;