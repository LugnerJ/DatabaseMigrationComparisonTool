DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    description TEXT,
    office_code VARCHAR(20)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact VARCHAR(255),
    performance_rating INT,
    last_login TIMESTAMP
);

CREATE TABLE employee_salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    base_salary NUMERIC(15, 2),
    bonus_amount NUMERIC(15, 2),
    currency VARCHAR(3) DEFAULT 'USD',
    effective_date DATE,
    pay_period_start DATE,
    pay_period_end DATE,
    tax_withheld NUMERIC(15, 2),
    net_pay NUMERIC(15, 2),
    is_paid BOOLEAN DEFAULT FALSE,
    comments TEXT,
    processed_by VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    hours_allocated INT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INT,
    assigned_by VARCHAR(100),
    completion_percentage INT,
    remarks TEXT,
    resource_type VARCHAR(50),
    is_billable BOOLEAN DEFAULT TRUE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_salaries TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT ALL PRIVILEGES ON departments TO manager_user;
GRANT ALL PRIVILEGES ON employees TO manager_user;
GRANT ALL PRIVILEGES ON employee_salaries TO manager_user;
GRANT ALL PRIVILEGES ON project_assignments TO manager_user;

INSERT INTO departments (name, budget, location, office_code) VALUES ('Engineering', 500000.00, 'New York', 'ENG-01');
INSERT INTO departments (name, budget, location, office_code) VALUES ('Marketing', 250000.00, 'London', 'MKT-02');
INSERT INTO departments (name, budget, location, office_code) VALUES ('Human Resources', 150000.00, 'Paris', 'HR-03');
INSERT INTO departments (name, budget, location, office_code) VALUES ('Sales', 400000.00, 'Tokyo', 'SLS-04');
INSERT INTO departments (name, budget, location, office_code) VALUES ('Support', 100000.00, 'Berlin', 'SPT-05');

INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', 'DevOps Lead');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (2, 'Alice', 'Johnson', 'alice.j@company.com', 'Marketing Manager');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (4, 'Bob', 'Brown', 'bob.b@company.com', 'Sales Rep');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (3, 'Charlie', 'Davis', 'charlie.d@company.com', 'HR Generalist');

INSERT INTO employee_salaries (employee_id, base_salary, bonus_amount, effective_date) VALUES (1, 120000.00, 5000.00, '2023-01-01');
INSERT INTO employee_salaries (employee_id, base_salary, bonus_amount, effective_date) VALUES (2, 130000.00, 6000.00, '2023-01-01');
INSERT INTO employee_salaries (employee_id, base_salary, bonus_amount, effective_date) VALUES (3, 95000.00, 2000.00, '2023-01-01');
INSERT INTO employee_salaries (employee_id, base_salary, bonus_amount, effective_date) VALUES (4, 80000.00, 10000.00, '2023-01-01');
INSERT INTO employee_salaries (employee_id, base_salary, bonus_amount, effective_date) VALUES (5, 75000.00, 1500.00, '2023-01-01');

INSERT INTO project_assignments (employee_id, project_name, hours_allocated, status) VALUES (1, 'Cloud Migration', 160, 'In Progress');
INSERT INTO project_assignments (employee_id, project_name, hours_allocated, status) VALUES (2, 'Infrastructure Setup', 80, 'Completed');
INSERT INTO project_assignments (employee_id, project_name, hours_allocated, status) VALUES (3, 'Q4 Campaign', 120, 'Not Started');
INSERT INTO project_assignments (employee_id, project_name, hours_allocated, status) VALUES (4, 'New Market Penetration', 200, 'In Progress');
INSERT INTO project_assignments (employee_id, project_name, hours_allocated, status) VALUES (5, 'Employee Handbook Update', 40, 'In Progress');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN certification_level INT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);

ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN foundation_year INT;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_wiki_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN primary_contact_id INT;
ALTER TABLE departments ADD COLUMN secondary_contact_id INT;
ALTER TABLE departments ADD COLUMN max_headcount INT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN regulatory_compliance_status VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN delivery_date DATE;
ALTER TABLE project_assignments ADD COLUMN risk_score INT;
ALTER TABLE project_assignments ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN dependency_list TEXT;
ALTER TABLE project_assignments ADD COLUMN stakeholders TEXT;
ALTER TABLE project_assignments ADD COLUMN documentation_url VARCHAR(255);