DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_details (
    project_id INTEGER PRIMARY KEY,
    description TEXT,
    milestones TEXT,
    technical_stack VARCHAR(255),
    risk_level VARCHAR(20)
);

CREATE TABLE employee_projects (
    employee_id INTEGER,
    project_id INTEGER,
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    assigned_to INTEGER,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_details TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_details TO auditor_user;
GRANT SELECT ON employee_projects TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;

INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG-001', 'Floor 1', 500000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Human Resources', 'HR-001', 'Floor 2', 150000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Marketing', 'MKT-001', 'Floor 3', 300000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Sales', 'SLS-001', 'Floor 4', 400000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Legal', 'LEG-001', 'Floor 5', 200000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000, 'DevOps Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 75000, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'White', 'bob.white@corp.com', 4, 85000, 'Sales Lead');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', 3, 60000, 'Marketing Assistant');

INSERT INTO projects (title, start_date, status, priority) VALUES ('Cloud Migration', '2023-01-01', 'active', 1);
INSERT INTO projects (title, start_date, status, priority) VALUES ('Security Audit', '2023-02-15', 'planned', 2);
INSERT INTO projects (title, start_date, status, priority) VALUES ('Mobile App Redesign', '2023-03-10', 'active', 1);
INSERT INTO projects (title, start_date, status, priority) VALUES ('HR Portal Update', '2023-04-05', 'active', 3);
INSERT INTO projects (title, start_date, status, priority) VALUES ('Q4 Sales Campaign', '2023-10-01', 'planned', 2);

INSERT INTO project_details (project_id, description, technical_stack, risk_level) VALUES (1, 'Migrating on-prem to cloud', 'AWS/Terraform', 'High');
INSERT INTO project_details (project_id, description, technical_stack, risk_level) VALUES (2, 'Annual security review', 'Security Tools', 'Medium');
INSERT INTO project_details (project_id, description, technical_stack, risk_level) VALUES (3, 'Redesign mobile frontend', 'React Native', 'Low');
INSERT INTO project_details (project_id, description, technical_stack, risk_level) VALUES (4, 'Modernize internal HR system', 'Java/Postgres', 'Medium');
INSERT INTO project_details (project_id, description, technical_stack, risk_level) VALUES (5, 'Drive year end sales', 'Salesforce', 'Low');

INSERT INTO employee_projects (employee_id, project_id, role_assigned) VALUES (1, 1, 'Lead Architect');
INSERT INTO employee_projects (employee_id, project_id, role_assigned) VALUES (2, 1, 'DevOps Lead');
INSERT INTO employee_projects (employee_id, project_id, role_assigned) VALUES (3, 4, 'Project Manager');
INSERT INTO employee_projects (employee_id, project_id, role_assigned) VALUES (4, 5, 'Strategic Lead');
INSERT INTO employee_projects (employee_id, project_id, role_assigned) VALUES (5, 3, 'Marketing Lead');

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Initial Setup', 1, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Data Migration', 2, 120);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (4, 'Requirements Doc', 3, 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (3, 'UI Mockups', 5, 60);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (5, 'Campaign Planning', 4, 30);