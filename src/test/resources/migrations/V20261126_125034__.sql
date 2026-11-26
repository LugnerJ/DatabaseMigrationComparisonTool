DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_certifications;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS project_manager;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    cost_center_code VARCHAR(20) NOT NULL,
    location_city VARCHAR(50),
    established_date DATE,
    budget_limit NUMERIC(15, 2),
    head_of_department VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    internal_ref_id UUID
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER,
    assigned_budget NUMERIC(15, 2),
    client_contact VARCHAR(100),
    is_confidential BOOLEAN DEFAULT FALSE,
    project_category VARCHAR(50)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email_address VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary_grade INTEGER,
    status VARCHAR(20),
    manager_id INTEGER,
    phone_number VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100),
    allocation_percentage NUMERIC(5, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE employee_performance_logs (
    log_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    evaluation_date DATE NOT NULL,
    reviewer_name VARCHAR(100),
    rating_score INTEGER,
    comments TEXT,
    is_finalized BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_certifications (
    cert_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    certification_name VARCHAR(150),
    issue_date DATE,
    expiry_date DATE,
    issuing_authority VARCHAR(100)
);

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employee_performance_logs TO hr_admin;
GRANT SELECT ON projects TO hr_admin;

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO project_manager;

INSERT INTO departments VALUES (1, 'Engineering', 'ENG-001', 'Berlin', '2020-01-01', 5000000.00, 'Alice Smith', TRUE, '550e8400-e29b-41d4-a716-446655440000');
INSERT INTO departments VALUES (2, 'HR', 'HR-001', 'Berlin', '2020-01-01', 1000000.00, 'Bob Jones', TRUE, '550e8400-e29b-41d4-a716-446655440001');

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2021-05-15', 1, 5, 'Active', NULL, '+49123456789');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-06-01', 1, 4, 'Active', 101, '+49123456790');

INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2024-01-01', 1, 250000.00, 'Global Corp', FALSE, 'Infrastructure');
INSERT INTO projects VALUES (502, 'AI Integration', '2023-06-01', '2025-06-01', 2, 750000.00, 'Tech Solutions', TRUE, 'Development');

INSERT INTO project_assignments VALUES (1001, 101, 501, 'Lead Architect', 100.00, '2023-01-01', '2024-01-01');
INSERT INTO project_assignments VALUES (1002, 102, 502, 'Data Scientist', 80.00, '2023-06-01', '2025-06-01');

INSERT INTO employee_performance_logs VALUES (2001, 101, '2023-12-01', 'Manager Alpha', 9, 'Excellent performance', TRUE);
INSERT INTO employee_performance_logs VALUES (2002, 102, '2023-12-01', 'Manager Alpha', 8, 'Strong contribution', TRUE);

INSERT INTO employee_certifications VALUES (3001, 101, 'AWS Solutions Architect', '2022-01-01', '2025-01-01', 'Amazon');
INSERT INTO employee_certifications VALUES (3002, 102, 'Google Cloud Data Engineer', '2022-06-01', '2025-06-01', 'Google');

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employee_certifications ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE employee_performance_logs ADD COLUMN reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN termination_date DATE;

-- End of migration script segment demonstrating structural complexity and permission management.