DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_contacts;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_contacts (
    contact_id INTEGER PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    phone_number VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_phone VARCHAR(20)
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE NOT NULL,
    rating INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_contacts TO manager_user;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Sales', 'Building B', 300000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (3, 'HR', 'Building C', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 90000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', '2019-03-22', 85000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2021-06-10', 75000, 2);

INSERT INTO employee_contacts (contact_id, employee_id, phone_number, emergency_contact_name, emergency_phone) VALUES (1, 101, '555-0101', 'John Smith', '555-0201');
INSERT INTO employee_contacts (contact_id, employee_id, phone_number, emergency_contact_name, emergency_phone) VALUES (2, 102, '555-0102', 'Jane Johnson', '555-0202');
INSERT INTO employee_contacts (contact_id, employee_id, phone_number, emergency_contact_name, emergency_phone) VALUES (3, 103, '555-0103', 'Lucy Brown', '555-0203');

INSERT INTO employee_performance (review_id, employee_id, review_date, rating, comments, reviewer_name) VALUES (1, 101, '2023-01-01', 5, 'Exceptional performance', 'Manager A');
INSERT INTO employee_performance (review_id, employee_id, review_date, rating, comments, reviewer_name) VALUES (2, 102, '2023-01-01', 4, 'Very good work', 'Manager A');
INSERT INTO employee_performance (review_id, employee_id, review_date, rating, comments, reviewer_name) VALUES (3, 103, '2023-01-01', 3, 'Satisfactory', 'Manager B');

INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, hours_allocated) VALUES (1, 101, 'Migration Alpha', '2023-02-01', '2023-08-01', 500);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, hours_allocated) VALUES (2, 102, 'Migration Alpha', '2023-02-01', '2023-08-01', 450);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, hours_allocated) VALUES (3, 103, 'Sales Revamp', '2023-03-01', '2023-09-01', 300);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(500);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment_text TEXT;
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE employee_performance ADD COLUMN bonus_awarded INTEGER;