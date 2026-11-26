DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100) NOT NULL,
    start_date DATE,
    deadline DATE,
    status VARCHAR(20),
    priority_level INTEGER
);

CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(100),
    quantity INTEGER,
    unit_cost NUMERIC(10, 2),
    last_maintained TIMESTAMP
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    score INTEGER,
    reviewer_name VARCHAR(100),
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_date DATE,
    hours_allocated INTEGER,
    role_description VARCHAR(200)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON department_resources TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO junior_analyst;
GRANT SELECT ON employees TO junior_analyst;
GRANT SELECT ON projects TO junior_analyst;
GRANT SELECT ON project_assignments TO junior_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 100000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000, 'Senior Dev');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 75000, 'Junior Dev');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-07-10', 65000, 'Analyst');

INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects VALUES (502, 'New Website', '2023-06-01', '2023-09-01', 'Planning', 2);
INSERT INTO projects VALUES (503, 'Internal Audit', '2023-02-01', '2023-05-01', 'Completed', 3);

INSERT INTO department_resources VALUES (1001, 1, 'Server Rack', 5, 2000.00, CURRENT_TIMESTAMP);
INSERT INTO department_resources VALUES (1002, 1, 'High Speed Switches', 10, 500.00, CURRENT_TIMESTAMP);
INSERT INTO department_resources VALUES (1003, 2, 'Digital Ad Credits', 1000, 10.00, CURRENT_TIMESTAMP);

INSERT INTO employee_performance VALUES (1, 101, '2023-01-01', 5, 'Manager X', 'Excellent performance');
INSERT INTO employee_performance VALUES (2, 102, '2023-01-01', 4, 'Manager X', 'Good progress');
INSERT INTO employee_performance VALUES (3, 103, '2023-01-01', 3, 'Manager Y', 'Requires more training');

INSERT INTO project_assignments VALUES (1, 101, 501, '2023-01-05', 40, 'Lead Architect');
INSERT INTO project_assignments VALUES (2, 102, 501, '2023-01-05', 30, 'Support Developer');
INSERT INTO project_assignments VALUES (3, 103, 502, '2023-06-05', 20, 'Marketing Analyst');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN status VARCHAR(10);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN password_hash VARCHAR(255);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_hours_budgeted INTEGER;
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);

ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN primary_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_end DATE;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);