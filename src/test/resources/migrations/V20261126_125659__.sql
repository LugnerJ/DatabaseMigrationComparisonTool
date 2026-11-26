DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) NOT NULL,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    estimated_cost NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1,
    project_lead_email VARCHAR(255),
    status_code VARCHAR(20) DEFAULT 'PLANNING'
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    hours_allocated INTEGER,
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE employee_performance (
    perf_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE NOT NULL,
    score INTEGER,
    reviewer_comments TEXT,
    target_kpi_met BOOLEAN
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(100),
    inventory_count INTEGER,
    last_audit_date DATE,
    needs_maintenance BOOLEAN DEFAULT FALSE
);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO hr_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON employee_performance TO data_analyst;

INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (1, 'Engineering', 'US-NY', 5000000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (2, 'Marketing', 'US-CA', 2500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (3, 'HR', 'US-TX', 1000000.00);

INSERT INTO projects (project_id, project_name, start_date, estimated_cost) VALUES (101, 'Cloud Migration', '2023-01-15', 1200000.00);
INSERT INTO projects (project_id, project_name, start_date, estimated_cost) VALUES (102, 'Brand Refresh', '2023-03-01', 450000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-05-20', 1, 120000, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-06-15', 1, 95000, 'DevOps Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2022-01-10', 2, 85000, 'Marketing Lead');

INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated) VALUES (1, 101, 'System Architect', 160);
INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated) VALUES (2, 101, 'Infrastructure', 120);
INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated) VALUES (3, 102, 'Brand Manager', 80);

INSERT INTO employee_performance (emp_id, review_date, score, reviewer_comments, target_kpi_met) VALUES (1, '2023-12-01', 95, 'Exceeded expectations on migration', TRUE);
INSERT INTO employee_performance (emp_id, review_date, score, reviewer_comments, target_kpi_met) VALUES (2, '2023-12-01', 88, 'Strong performance on DevOps tasks', TRUE);
INSERT INTO employee_performance (emp_id, review_date, score, reviewer_comments, target_kpi_met) VALUES (3, '2023-12-01', 92, 'Excellent design creativity', TRUE);

INSERT INTO department_resources (dept_id, resource_name, inventory_count, last_audit_date, needs_maintenance) VALUES (1, 'Server Rack A', 10, '2023-11-01', FALSE);
INSERT INTO department_resources (dept_id, resource_name, inventory_count, last_audit_date, needs_maintenance) VALUES (1, 'Server Rack B', 8, '2023-11-01', TRUE);
INSERT INTO department_resources (dept_id, resource_name, inventory_count, last_audit_date, needs_maintenance) VALUES (2, 'Design Tablet Pro', 5, '2023-10-15', FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_building_number INTEGER;
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE projects ADD COLUMN technical_debt_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN internal_project_code VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE department_resources ADD COLUMN manufacturer_name VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN purchase_price NUMERIC(15, 2);
ALTER TABLE department_resources ADD COLUMN warranty_expiry_date DATE;

UPDATE employees SET middle_name = 'Ann' WHERE emp_id = 1;
UPDATE employees SET is_remote = TRUE WHERE emp_id = 2;
UPDATE projects SET technical_debt_level = 3 WHERE project_id = 101;
UPDATE department_resources SET purchase_price = 5000.00 WHERE resource_id = 1;

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN start_date SET NOT NULL;

DELETE FROM project_assignments WHERE hours_allocated = 0;
DELETE FROM employee_performance WHERE score < 50;