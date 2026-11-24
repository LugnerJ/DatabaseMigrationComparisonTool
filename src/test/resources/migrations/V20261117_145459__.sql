DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    founded_year INTEGER,
    hq_city VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    tax_id VARCHAR(50) UNIQUE,
    industry VARCHAR(100)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(150) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    title VARCHAR(200),
    priority INTEGER,
    deadline TIMESTAMP,
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(200),
    allocation_percentage INTEGER,
    start_date DATE
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO dev_user;

GRANT SELECT ON companies TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE companies ADD COLUMN region VARCHAR(50);
ALTER TABLE companies ADD COLUMN registration_date DATE;
ALTER TABLE companies ADD COLUMN contact_phone VARCHAR(20);
ALTER TABLE companies ADD COLUMN sector_code VARCHAR(10);
ALTER TABLE companies ADD COLUMN office_count INTEGER;

ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(150);
ALTER TABLE departments ADD COLUMN has_remote_work BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_rating INTEGER;

ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN feedback TEXT;
ALTER TABLE tasks ADD COLUMN hours_spent NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;

ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billable_hours NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;

ALTER TABLE companies ALTER COLUMN name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_name SET NOT NULL;

INSERT INTO companies (name, founded_year, hq_city, industry) VALUES ('Tech Corp', 2005, 'San Francisco', 'Software');
INSERT INTO departments (company_id, dept_name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO employees (dept_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john.doe@techcorp.com');
INSERT INTO tasks (emp_id, title, priority) VALUES (1, 'Initial Database Setup', 1);
INSERT INTO project_assignments (emp_id, project_name) VALUES (1, 'Migration Alpha');

INSERT INTO companies (name, founded_year, hq_city, industry) VALUES ('Data Dynamics', 2012, 'New York', 'Analytics');
INSERT INTO departments (company_id, dept_name, budget) VALUES (2, 'Sales', 250000.00);
INSERT INTO employees (dept_id, first_name, last_name, email) VALUES (2, 'Jane', 'Smith', 'jane.smith@datadynamics.com');
INSERT INTO tasks (emp_id, title, priority) VALUES (2, 'Client Reporting', 2);
INSERT INTO project_assignments (emp_id, project_name) VALUES (2, 'Beta Launch');

INSERT INTO companies (name, founded_year, hq_city, industry) VALUES ('Green Energy', 2018, 'Austin', 'Renewables');
INSERT INTO departments (company_id, dept_name, budget) VALUES (3, 'Research', 750000.00);
INSERT INTO employees (dept_id, first_name, last_name, email) VALUES (3, 'Alice', 'Johnson', 'alice.j@greenenergy.com');
INSERT INTO tasks (emp_id, title, priority) VALUES (3, 'Wind Turbine Study', 1);
INSERT INTO project_assignments (emp_id, project_name) VALUES (3, 'Sustainability Project');

INSERT INTO companies (name, founded_year, hq_city, industry) VALUES ('Retail Hub', 1999, 'Chicago', 'Retail');
INSERT INTO departments (company_id, dept_name, budget) VALUES (4, 'Logistics', 400000.00);
INSERT INTO employees (dept_id, first_name, last_name, email) VALUES (4, 'Bob', 'Brown', 'bob.brown@retailhub.com');
INSERT INTO tasks (emp_id, title, priority) VALUES (4, 'Warehouse Optimization', 3);
INSERT INTO project_assignments (emp_id, project_name) VALUES (4, 'Modern Logistics');

INSERT INTO companies (name, founded_year, hq_city, industry) VALUES ('Fin Services', 2010, 'London', 'Finance');
INSERT INTO departments (company_id, dept_name, budget) VALUES (5, 'Compliance', 300000.00);
INSERT INTO employees (dept_id, first_name, last_name, email) VALUES (5, 'Charlie', 'Davis', 'charlie.d@finservices.com');
INSERT INTO tasks (emp_id, title, priority) VALUES (5, 'Audit Prep', 1);
INSERT INTO project_assignments (emp_id, project_name) VALUES (5, 'Q4 Audit');