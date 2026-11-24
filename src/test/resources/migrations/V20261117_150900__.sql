DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    office_name TEXT NOT NULL,
    city TEXT NOT NULL,
    capacity INTEGER DEFAULT 100,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    location_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    head_of_dept TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status TEXT DEFAULT 'active'
);

CREATE TABLE employee_performance (
    perf_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_name TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name TEXT NOT NULL,
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON office_locations TO analyst_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_role;
GRANT SELECT ON project_assignments TO manager_role;
GRANT analyst_role TO intern_user;

INSERT INTO office_locations (office_name, city, capacity) VALUES ('Headquarters', 'New York', 500);
INSERT INTO office_locations (office_name, city, capacity) VALUES ('West Branch', 'San Francisco', 250);
INSERT INTO office_locations (office_name, city, capacity) VALUES ('Europe Hub', 'Berlin', 150);

INSERT INTO departments (dept_name, location_id, budget, head_of_dept) VALUES ('Engineering', 1, 5000000.00, 'Alice Smith');
INSERT INTO departments (dept_name, location_id, budget, head_of_dept) VALUES ('Sales', 2, 2000000.00, 'Bob Jones');
INSERT INTO departments (dept_name, location_id, budget, head_of_dept) VALUES ('Marketing', 3, 1500000.00, 'Charlie Brown');

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'jdoe@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Roe', 'jroe@example.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Sam', 'Smith', 'ssmith@example.com', 2, 80000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Lisa', 'Ray', 'lray@example.com', 2, 82000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Tom', 'Hanks', 'thanks@example.com', 3, 75000);

INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_name) VALUES (1, '2023-01-15', 5, 'Excellent coder', 'Director');
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_name) VALUES (2, '2023-01-15', 4, 'Very productive', 'Director');
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_name) VALUES (3, '2023-02-10', 3, 'Steady performance', 'Sales Lead');
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_name) VALUES (4, '2023-02-10', 5, 'Exceptional sales', 'Sales Lead');
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_name) VALUES (5, '2023-03-05', 4, 'Good creative work', 'Marketing Head');

INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, end_date) VALUES (1, 'Project Alpha', 120, '2023-01-01', '2023-06-30');
INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, end_date) VALUES (2, 'Project Alpha', 150, '2023-01-01', '2023-06-30');
INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, end_date) VALUES (3, 'Project Beta', 80, '2023-02-01', '2023-08-31');
INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, end_date) VALUES (4, 'Project Beta', 90, '2023-02-01', '2023-08-31');
INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, end_date) VALUES (5, 'Project Gamma', 100, '2023-03-01', '2023-12-31');

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN preferred_language TEXT DEFAULT 'English';
ALTER TABLE employees ADD COLUMN vacation_days INTEGER DEFAULT 20;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);

ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_essential BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN project_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE departments ADD COLUMN department_email TEXT;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE departments ADD COLUMN primary_software_tool TEXT;
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN DEFAULT FALSE;

ALTER TABLE office_locations ADD COLUMN floor_space_sqft INTEGER;
ALTER TABLE office_locations ADD COLUMN has_parking BOOLEAN DEFAULT FALSE;
ALTER TABLE office_locations ADD COLUMN region TEXT;
ALTER TABLE office_locations ADD COLUMN manager_on_site TEXT;
ALTER TABLE office_locations ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE office_locations ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE office_locations ADD COLUMN internet_provider TEXT;
ALTER TABLE office_locations ADD COLUMN has_cafeteria BOOLEAN DEFAULT FALSE;
ALTER TABLE office_locations ADD COLUMN last_renovation_date DATE;
ALTER TABLE office_locations ADD COLUMN power_backup_type TEXT;