DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_contacts;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS hr_admin;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER
);
CREATE TABLE employee_contacts (
    contact_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    email_address VARCHAR(255),
    phone_number VARCHAR(50),
    emergency_contact_name VARCHAR(255)
);
CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE
);
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employee_contacts TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_admin;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments VALUES (1, 'Engineering', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Human Resources', 150000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Marketing', 250000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (4, 'Sales', 300000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (5, 'Research', 600000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO employees VALUES (101, 'John', 'Doe', 1, '2020-01-15', 85000);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 2, '2019-03-22', 70000);
INSERT INTO employees VALUES (103, 'Alice', 'Johnson', 1, '2021-06-10', 95000);
INSERT INTO employees VALUES (104, 'Bob', 'Brown', 3, '2022-02-01', 60000);
INSERT INTO employees VALUES (105, 'Charlie', 'Davis', 4, '2021-11-15', 75000);
INSERT INTO employee_contacts VALUES (1, 101, 'j.doe@company.com', '555-0101', 'Jane Doe');
INSERT INTO employee_contacts VALUES (2, 102, 'j.smith@company.com', '555-0102', 'Tom Smith');
INSERT INTO employee_contacts VALUES (3, 103, 'a.johnson@company.com', '555-0103', 'Mark Johnson');
INSERT INTO employee_contacts VALUES (4, 104, 'b.brown@company.com', '555-0104', 'Sara Brown');
INSERT INTO employee_contacts VALUES (5, 105, 'c.davis@company.com', '555-0105', 'Lisa Davis');
INSERT INTO employee_performance VALUES (1, 101, '2023-01-10', 5, 'Exceptional performance');
INSERT INTO employee_performance VALUES (2, 102, '2023-01-15', 4, 'Very good');
INSERT INTO employee_performance VALUES (3, 103, '2023-02-01', 5, 'Outstanding lead');
INSERT INTO employee_performance VALUES (4, 104, '2023-02-10', 3, 'Meeting expectations');
INSERT INTO employee_performance VALUES (5, 105, '2023-03-01', 4, 'Consistent work');
INSERT INTO project_assignments VALUES (1, 101, 'Alpha', '2023-01-01', '2023-12-31');
INSERT INTO project_assignments VALUES (2, 103, 'Beta', '2023-02-01', '2023-11-30');
INSERT INTO project_assignments VALUES (3, 105, 'Gamma', '2023-03-01', '2023-09-30');
INSERT INTO project_assignments VALUES (4, 101, 'Delta', '2023-06-01', '2024-01-01');
INSERT INTO project_assignments VALUES (5, 104, 'Epsilon', '2023-07-01', '2023-12-01');
ALTER TABLE employees ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS sustainable_packaging_innovation_contribution_rating INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS agility_score INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS resilience_score INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS total_earned_to_date NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS veteran_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS disability_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS home_address TEXT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS biography TEXT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS github_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS twitter_handle VARCHAR(100)