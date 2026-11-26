DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    floor_number INTEGER
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    date_of_birth DATE,
    emergency_contact VARCHAR(100),
    job_title VARCHAR(100)
);

CREATE TABLE work_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    log_date DATE NOT NULL,
    hours_worked NUMERIC(4, 2),
    task_description TEXT,
    project_code VARCHAR(20),
    status VARCHAR(50),
    approved_by VARCHAR(100),
    comments TEXT,
    location_remote BOOLEAN DEFAULT FALSE,
    system_entry_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER,
    role_assigned VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_by VARCHAR(100),
    notes TEXT,
    is_billable BOOLEAN DEFAULT TRUE,
    hourly_rate NUMERIC(10, 2)
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON work_logs TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT ALL PRIVILEGES ON departments TO manager_user;
GRANT ALL PRIVILEGES ON employees TO manager_user;
GRANT ALL PRIVILEGES ON work_logs TO manager_user;
GRANT ALL PRIVILEGES ON project_assignments TO manager_user;

INSERT INTO departments (name, location, budget, floor_number) VALUES ('Engineering', 'Building A', 500000.00, 1);
INSERT INTO departments (name, location, budget, floor_number) VALUES ('Human Resources', 'Building B', 150000.00, 2);
INSERT INTO departments (name, location, budget, floor_number) VALUES ('Marketing', 'Building C', 250000.00, 3);
INSERT INTO departments (name, location, budget, floor_number) VALUES ('Sales', 'Building A', 300000.00, 4);
INSERT INTO departments (name, location, budget, floor_number) VALUES ('Finance', 'Building B', 400000.00, 5);

INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, 1, 'Tech Lead');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 75000, 2, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Bob', 'Brown', 'bob.b@corp.com', 60000, 3, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 95000, 4, 'Sales Director');

INSERT INTO work_logs (emp_id, log_date, hours_worked, task_description, project_code, status) VALUES (1, '2023-10-01', 8.0, 'Feature implementation', 'P001', 'Complete');
INSERT INTO work_logs (emp_id, log_date, hours_worked, task_description, project_code, status) VALUES (1, '2023-10-02', 7.5, 'Bug fixing', 'P001', 'In Progress');
INSERT INTO work_logs (emp_id, log_date, hours_worked, task_description, project_code, status) VALUES (2, '2023-10-01', 8.0, 'Code Review', 'P002', 'Complete');
INSERT INTO work_logs (emp_id, log_date, hours_worked, task_description, project_code, status) VALUES (3, '2023-10-01', 4.0, 'Recruitment', 'P005', 'Complete');
INSERT INTO work_logs (emp_id, log_date, hours_worked, task_description, project_code, status) VALUES (4, '2023-10-01', 6.5, 'Social media campaign', 'P003', 'In Progress');

INSERT INTO project_assignments (emp_id, project_id, role_assigned, start_date, priority_level, hourly_rate) VALUES (1, 101, 'Backend Dev', '2023-01-01', 1, 60.00);
INSERT INTO project_assignments (emp_id, project_id, role_assigned, start_date, priority_level, hourly_rate) VALUES (2, 101, 'Architect', '2023-01-01', 1, 80.00);
INSERT INTO project_assignments (emp_id, project_id, role_assigned, start_date, priority_level, hourly_rate) VALUES (3, 105, 'Lead', '2023-02-01', 2, 50.00);
INSERT INTO project_assignments (emp_id, project_id, role_assigned, start_date, priority_level, hourly_rate) VALUES (4, 103, 'Content Creator', '2023-03-01', 3, 40.00);
INSERT INTO project_assignments (emp_id, project_id, role_assigned, start_date, priority_level, hourly_rate) VALUES (5, 104, 'Manager', '2023-04-01', 1, 90.00);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number INTEGER;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);