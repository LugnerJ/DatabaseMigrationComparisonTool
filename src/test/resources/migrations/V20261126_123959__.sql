DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS clients;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE clients (
    client_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    annual_revenue NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    client_id INT REFERENCES clients(client_id),
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    start_date DATE,
    end_date DATE,
    priority INT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code VARCHAR(20)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    log_entry TEXT,
    severity VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE clients ADD COLUMN region VARCHAR(50);
ALTER TABLE clients ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INT;

INSERT INTO departments (dept_name, location, budget_code) VALUES ('Engineering', 'New York', 'ENG-001');
INSERT INTO departments (dept_name, location, budget_code) VALUES ('Marketing', 'Chicago', 'MKT-001');
INSERT INTO departments (dept_name, location, budget_code) VALUES ('Sales', 'San Francisco', 'SAL-001');
INSERT INTO departments (dept_name, location, budget_code) VALUES ('HR', 'Austin', 'HR-001');
INSERT INTO departments (dept_name, location, budget_code) VALUES ('Finance', 'Boston', 'FIN-001');

INSERT INTO clients (name, industry, annual_revenue, region) VALUES ('Global Tech', 'Software', 5000000.00, 'North America');
INSERT INTO clients (name, industry, annual_revenue, region) VALUES ('Green Energy', 'Renewables', 12000000.00, 'Europe');
INSERT INTO clients (name, industry, annual_revenue, region) VALUES ('Build It', 'Construction', 3000000.00, 'North America');
INSERT INTO clients (name, industry, annual_revenue, region) VALUES ('Fast Foods', 'Hospitality', 8500000.00, 'Asia');
INSERT INTO clients (name, industry, annual_revenue, region) VALUES ('Alpha Health', 'Healthcare', 20000000.00, 'Europe');

INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@tech.com', '2020-01-15', 95000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@tech.com', '2021-03-22', 88000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@tech.com', '2019-11-05', 75000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'David', 'Davis', 'david@tech.com', '2022-07-30', 92000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Eve', 'Evans', 'eve@tech.com', '2023-01-10', 70000.00);

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_logs TO project_manager_user;
GRANT SELECT ON clients TO project_manager_user;
GRANT SELECT ON employees TO project_manager_user;
GRANT SELECT ON departments TO project_manager_user;
GRANT SELECT ON clients TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
GRANT SELECT ON project_logs TO data_analyst_user;

ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE clients ADD COLUMN website VARCHAR(255);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE project_logs ADD COLUMN user_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE clients ADD COLUMN fiscal_year_end INT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT;

CREATE TABLE audit_trail (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(20),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor VARCHAR(100)
);

ALTER TABLE audit_trail ADD COLUMN details TEXT;
ALTER TABLE audit_trail ADD COLUMN row_id INT;
ALTER TABLE audit_trail ADD COLUMN status VARCHAR(50);
ALTER TABLE audit_trail ADD COLUMN note TEXT;
ALTER TABLE audit_trail ADD COLUMN application_id VARCHAR(50);
ALTER TABLE audit_trail ADD COLUMN severity_level INT;
ALTER TABLE audit_trail ADD COLUMN category VARCHAR(100);
ALTER TABLE audit_trail ADD COLUMN environment VARCHAR(50);
ALTER TABLE audit_trail ADD COLUMN source_ip VARCHAR(50);
ALTER TABLE audit_trail ADD COLUMN session_id VARCHAR(100);

GRANT ALL PRIVILEGES ON TABLE clients TO project_manager_user;
GRANT ALL PRIVILEGES ON TABLE projects TO project_manager_user;
GRANT ALL PRIVILEGES ON TABLE departments TO project_manager_user;
GRANT ALL PRIVILEGES ON TABLE employees TO project_manager_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO project_manager_user;
GRANT ALL PRIVILEGES ON TABLE project_logs TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;