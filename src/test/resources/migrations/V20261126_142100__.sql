DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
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
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_allocated INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (department_id, department_name, budget, location_city) VALUES (1, 'Engineering', 5000000, 'New York');
INSERT INTO departments (department_id, department_name, budget, location_city) VALUES (2, 'Marketing', 2000000, 'San Francisco');
INSERT INTO departments (department_id, department_name, budget, location_city) VALUES (3, 'Sales', 3000000, 'Chicago');
INSERT INTO departments (department_id, department_name, budget, location_city) VALUES (4, 'Human Resources', 500000, 'Austin');
INSERT INTO departments (department_id, department_name, budget, location_city) VALUES (5, 'Legal', 800000, 'Washington');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 1, 105000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (3, 'Alice', 'Johnson', 'alice.j@corp.com', 2, 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (4, 'Bob', 'Brown', 'bob.brown@corp.com', 3, 75000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (5, 'Charlie', 'Davis', 'charlie.d@corp.com', 4, 65000);

INSERT INTO projects (project_id, project_name, priority_level, budget_allocated, department_id) VALUES (101, 'Cloud Migration', 1, 500000, 1);
INSERT INTO projects (project_id, project_name, priority_level, budget_allocated, department_id) VALUES (102, 'Brand Overhaul', 2, 250000, 2);
INSERT INTO projects (project_id, project_name, priority_level, budget_allocated, department_id) VALUES (103, 'Q4 Sales Drive', 1, 150000, 3);
INSERT INTO projects (project_id, project_name, priority_level, budget_allocated, department_id) VALUES (104, 'Employee Wellness', 3, 50000, 4);

INSERT INTO project_milestones (milestone_id, project_id, milestone_name) VALUES (1, 101, 'Phase 1 Planning');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name) VALUES (2, 101, 'Database Migration');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name) VALUES (3, 102, 'Asset Creation');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name) VALUES (4, 103, 'Lead Generation');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, hours_allocated) VALUES (1, 101, 1, 40);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, hours_allocated) VALUES (2, 101, 2, 60);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, hours_allocated) VALUES (3, 102, 3, 30);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, hours_allocated) VALUES (4, 103, 4, 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN last_updated_by VARCHAR(100);