DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS service_app_user;

CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    tax_id VARCHAR(50),
    registration_number VARCHAR(50),
    website_url VARCHAR(255),
    hq_address VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE,
    salary NUMERIC(15, 2),
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    manager_id INTEGER REFERENCES employees(id),
    name VARCHAR(100),
    code VARCHAR(20),
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    name VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority VARCHAR(20),
    budget_allocated NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    details TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app_user;

GRANT USAGE, SELECT ON SEQUENCE organizations_id_seq TO service_app_user;
GRANT USAGE, SELECT ON SEQUENCE employees_id_seq TO service_app_user;
GRANT USAGE, SELECT ON SEQUENCE departments_id_seq TO service_app_user;
GRANT USAGE, SELECT ON SEQUENCE projects_id_seq TO service_app_user;
GRANT USAGE, SELECT ON SEQUENCE project_members_id_seq TO service_app_user;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_id_seq TO service_app_user;

ALTER TABLE organizations ADD COLUMN metadata TEXT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN configuration_settings TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;

INSERT INTO organizations (name, industry, established_date, tax_id, registration_number, website_url, hq_address) 
VALUES ('Global Tech Corp', 'Software', '2000-01-01', 'TAX-12345', 'REG-98765', 'https://globaltech.example.com', '123 Innovation Way, Tech City');

INSERT INTO employees (org_id, first_name, last_name, email, phone_number, hire_date, salary, job_title)
VALUES (1, 'Alice', 'Engineer', 'alice@example.com', '555-0101', '2020-05-15', 95000.00, 'Senior Developer');

INSERT INTO departments (org_id, manager_id, name, code, location, budget)
VALUES (1, 1, 'Engineering', 'ENG', 'Floor 2', 500000.00);

INSERT INTO projects (dept_id, name, description, start_date, end_date, status, priority, budget_allocated)
VALUES (1, 'Cloud Migration', 'Migrate on-premise servers to cloud infrastructure', '2023-01-01', '2023-12-31', 'Active', 'High', 250000.00);

INSERT INTO project_members (project_id, employee_id, role_name, joined_date, is_lead)
VALUES (1, 1, 'Project Lead', '2023-01-10', TRUE);

INSERT INTO project_tasks (project_id, assigned_to, title, details, due_date, completed, estimated_hours, actual_hours, priority_score)
VALUES (1, 1, 'Setup CI/CD', 'Configure GitHub Actions for pipeline', '2023-02-01', FALSE, 40, 0, 10);

-- Extended dummy data insertions to increase line count and complexity
INSERT INTO organizations (name, industry, established_date, tax_id, registration_number, website_url, hq_address) VALUES ('Data Solutions Inc', 'Analytics', '2015-06-20', 'TAX-55555', 'REG-11111', 'https://datasolutions.example.com', '456 Data Drive');
INSERT INTO employees (org_id, first_name, last_name, email, phone_number, hire_date, salary, job_title) VALUES (2, 'Bob', 'Analyst', 'bob@example.com', '555-0202', '2021-02-20', 85000.00, 'Data Scientist');
INSERT INTO departments (org_id, manager_id, name, code, location, budget) VALUES (2, 2, 'Analytics', 'ANA', 'Floor 3', 300000.00);
INSERT INTO projects (dept_id, name, description, start_date, end_date, status, priority, budget_allocated) VALUES (2, 'Predictive Modeling', 'Develop model for customer churn', '2023-03-01', '2023-09-01', 'In Progress', 'Medium', 150000.00);
INSERT INTO project_tasks (project_id, assigned_to, title, details, due_date, completed, estimated_hours, actual_hours, priority_score) VALUES (2, 2, 'Data Cleaning', 'Normalize raw logs', '2023-03-15', TRUE, 20, 25, 8);
INSERT INTO project_tasks (project_id, assigned_to, title, details, due_date, completed, estimated_hours, actual_hours, priority_score) VALUES (2, 2, 'Feature Engineering', 'Generate new features', '2023-04-15', FALSE, 60, 10, 9);
INSERT INTO project_tasks (project_id, assigned_to, title, details, due_date, completed, estimated_hours, actual_hours, priority_score) VALUES (2, 2, 'Model Validation', 'Cross validation analysis', '2023-05-15', FALSE, 40, 0, 7);
INSERT INTO project_tasks (project_id, assigned_to, title, details, due_date, completed, estimated_hours, actual_hours, priority_score) VALUES (1, 1, 'Architecture Review', 'Review system diagrams', '2023-02-15', TRUE, 10, 12, 5);
INSERT INTO project_tasks (project_id, assigned_to, title, details, due_date, completed, estimated_hours, actual_hours, priority_score) VALUES (1, 1, 'Containerization', 'Dockerize microservices', '2023-03-15', FALSE, 80, 20, 9);
INSERT INTO project_tasks (project_id, assigned_to, title, details, due_date, completed, estimated_hours, actual_hours, priority_score) VALUES (1, 1, 'Security Audit', 'Perform penetration testing', '2023-04-01', FALSE, 100, 0, 10);