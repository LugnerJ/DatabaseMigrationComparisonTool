DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE,
    rank_level INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    title VARCHAR(500),
    deadline DATE,
    estimated_hours INTEGER,
    priority_code VARCHAR(10)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    status VARCHAR(50),
    assigned_to_emp INTEGER REFERENCES employees(emp_id),
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN work_address VARCHAR(500);
ALTER TABLE employees ADD COLUMN remote_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN access_code UUID;

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN tech_stack TEXT[];
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE projects ADD COLUMN lead_architect_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);

ALTER TABLE departments ADD COLUMN regional_head VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN facility_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;

ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies_list INTEGER[];

ALTER TABLE project_assignments ADD COLUMN hours_logged NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, DEFAULT, TRUE, 'John Doe', 'ENG01', 'Office', 'Monthly');
INSERT INTO departments VALUES (2, 'Research', 'Building B', 750000.00, DEFAULT, TRUE, 'Jane Smith', 'RES02', 'Lab', 'Weekly');

INSERT INTO employees VALUES (101, 1, 'Alice', 'Engineer', 'alice@company.com', 95000.00, '2020-01-01', 5, 'Marie', '555-0101', 'Bob', 'Street 1', TRUE, '550e8400-e29b-41d4-a716-446655440000');
INSERT INTO employees VALUES (102, 2, 'Charlie', 'Scientist', 'charlie@company.com', 85000.00, '2021-06-15', 4, 'James', '555-0102', 'Sarah', 'Street 2', FALSE, '7d444840-9dc0-11d1-b245-555000000000');

INSERT INTO projects VALUES (5001, 1, 'Cloud Migration', '2024-12-31', 1000, 'HIGH', 10, ARRAY['AWS', 'Terraform'], 'Low risk', 101, 200000.00);
INSERT INTO projects VALUES (5002, 2, 'Quantum AI', '2025-05-20', 2000, 'CRITICAL', 5, ARRAY['Python', 'PyTorch'], 'High complexity', 102, 500000.00);

INSERT INTO project_tasks VALUES (9001, 5001, 'Setup VPC', 'In Progress', 101, '2024-03-01', 1, 3, 'Critical path', ARRAY[9002]);
INSERT INTO project_tasks VALUES (9002, 5001, 'Database Sharding', 'Pending', 101, '2024-04-01', 2, 5, 'Scaling effort', ARRAY[9003]);

INSERT INTO project_assignments VALUES (10001, 5001, 101, 'Lead Dev', DEFAULT, 120.5, 5, TRUE);
INSERT INTO project_assignments VALUES (10002, 5002, 102, 'Lead Scientist', DEFAULT, 200.0, 5, TRUE);

GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_role;

GRANT manager_role TO analyst_user;