DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS internal_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    department_code VARCHAR(50) UNIQUE,
    headcount INT DEFAULT 0
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INT REFERENCES departments(department_id),
    status VARCHAR(50),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    address VARCHAR(500)
);
CREATE TABLE internal_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INT,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    manager_id INT REFERENCES employees(employee_id),
    description TEXT,
    milestone_date DATE,
    client_name VARCHAR(255),
    project_type VARCHAR(100)
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    resource_type VARCHAR(100),
    purchase_date DATE,
    cost NUMERIC(12, 2),
    serial_number VARCHAR(255),
    maintenance_date DATE,
    status VARCHAR(50),
    notes TEXT,
    vendor_name VARCHAR(255),
    warranty_expiry DATE
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    review_date DATE,
    rating INT,
    comments TEXT,
    reviewer_id INT REFERENCES employees(employee_id),
    goals_achieved BOOLEAN,
    training_required BOOLEAN,
    next_review_date DATE,
    kpi_score NUMERIC(5, 2),
    bonus_eligible BOOLEAN,
    feedback_summary TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES internal_projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assignment_start DATE,
    assignment_end DATE,
    is_primary BOOLEAN,
    hours_allocated INT,
    status VARCHAR(50),
    task_priority INT,
    deliverables_due_date DATE,
    reporting_to INT REFERENCES employees(employee_id)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON internal_projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO manager_role;
GRANT SELECT ON employees TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (name, budget, location, department_code) VALUES ('Engineering', 5000000.00, 'Floor 1', 'ENG-01');
INSERT INTO departments (name, budget, location, department_code) VALUES ('Human Resources', 1000000.00, 'Floor 2', 'HR-01');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-01', 85000.00, 1, 'Active', 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-05-15', 75000.00, 1, 'Active', 'Software Developer');
INSERT INTO internal_projects (project_name, start_date, priority, budget_allocated, status, manager_id) VALUES ('Core Migration', '2023-01-01', 1, 500000.00, 'In Progress', 1);
INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_id, kpi_score, bonus_eligible) VALUES (2, '2023-12-01', 5, 'Exemplary work.', 1, 98.5, TRUE);
INSERT INTO department_resources (department_id, resource_name, resource_type, cost, status) VALUES (1, 'Server Rack A', 'Hardware', 15000.00, 'Operational');
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_start, hours_allocated, status) VALUES (1, 2, 'Backend lead', '2023-01-02', 40, 'Active');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_mail_address VARCHAR(255);
ALTER TABLE internal_projects ADD COLUMN risk_level INT;
ALTER TABLE internal_projects ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE department_resources ADD COLUMN location_room VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INT;
ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE internal_projects ALTER COLUMN status SET DEFAULT 'Proposed';
ALTER TABLE department_resources ALTER COLUMN cost SET DEFAULT 0.00;
ALTER TABLE employee_performance ALTER COLUMN goals_achieved SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN is_primary SET DEFAULT TRUE;
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status, job_title) VALUES ('Alice', 'Brown', 'alice.b@corp.com', '2022-02-10', 92000.00, 2, 'Active', 'HR Manager');
INSERT INTO internal_projects (project_name, start_date, priority, budget_allocated, status, manager_id) VALUES ('Employee Onboarding Revamp', '2023-06-01', 2, 50000.00, 'Planning', 3);
INSERT INTO department_resources (department_id, resource_name, resource_type, cost, status) VALUES (2, 'Office Chair', 'Furniture', 500.00, 'New');
INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_id, kpi_score, bonus_eligible) VALUES (3, '2023-11-20', 4, 'Good leadership.', 3, 90.0, TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_start, hours_allocated, status) VALUES (2, 3, 'HR Consultant', '2023-06-15', 20, 'Active');
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN department_website VARCHAR(255);
ALTER TABLE internal_projects ADD COLUMN completion_percentage INT;
ALTER TABLE internal_projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE department_resources ADD COLUMN last_audit_date DATE;
ALTER TABLE department_resources ADD COLUMN assigned_to_employee_id INT;
ALTER TABLE employee_performance ADD COLUMN peer_review_score INT;
ALTER TABLE project_assignments ADD COLUMN billable_hours INT;