DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_phases;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_phases (
    phase_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    phase_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    description TEXT
);

CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    details TEXT,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_phases TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_phases TO data_analyst;
GRANT SELECT ON employee_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1000000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2500000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 3000000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 1500000.00, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000.00, 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 78000.00, 'Backend Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role) VALUES (2, 'Alice', 'Johnson', 'alice.johnson@company.com', '2019-07-10', 65000.00, 'HR Manager');

INSERT INTO projects (name, start_date, end_date, status, priority, description) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1, 'Migrate servers to cloud infrastructure');
INSERT INTO projects (name, start_date, end_date, status, priority, description) VALUES ('Website Redesign', '2023-06-01', '2023-09-30', 'Planned', 2, 'Update company web portal');

INSERT INTO project_phases (project_id, phase_name, start_date, end_date, description) VALUES (1, 'Assessment', '2023-01-01', '2023-02-28', 'Evaluate existing hardware');
INSERT INTO project_phases (project_id, phase_name, start_date, end_date, description) VALUES (1, 'Implementation', '2023-03-01', '2023-10-31', 'Execution phase');

INSERT INTO employee_tasks (employee_id, title, details, deadline, priority_level) VALUES (1, 'Setup Terraform', 'Initialize cloud environment', '2023-03-15', 1);
INSERT INTO employee_tasks (employee_id, title, details, deadline, priority_level) VALUES (2, 'API Optimization', 'Refactor database queries', '2023-04-01', 2);

INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 1, 'Architect');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 2, 'Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN office_number INTEGER;
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN git_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN anniversary_date DATE;
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE projects ADD COLUMN kpi_goal_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN phase_count INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN success_metrics TEXT;