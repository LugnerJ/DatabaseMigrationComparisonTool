DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS auditor_role;
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) DEFAULT 'HQ',
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'ACTIVE',
    performance_rating SMALLINT,
    manager_id INTEGER REFERENCES employees(emp_id),
    address_line_1 TEXT,
    city VARCHAR(50),
    zip_code VARCHAR(20)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    project_category VARCHAR(50)
);
GRANT SELECT ON departments TO auditor_role;
GRANT SELECT ON employees TO auditor_role;
GRANT SELECT ON project_assignments TO auditor_role;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO hr_manager;
INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (2, 'Human Resources', 150000.00);
INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (3, 'Finance', 300000.00);
INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (4, 'Marketing', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 92000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Alice', 'Brown', 'alice.brown@company.com', '2019-11-05', 75000, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (104, 'Bob', 'Wilson', 'bob.wilson@company.com', '2022-07-10', 68000, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (105, 'Charlie', 'Davis', 'charlie.davis@company.com', '2023-01-08', 72000, 4);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, estimated_hours) VALUES (1, 101, 'Cloud Migration', 120);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, estimated_hours) VALUES (2, 101, 'Security Patching', 40);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, estimated_hours) VALUES (3, 102, 'API Refactoring', 200);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, estimated_hours) VALUES (4, 103, 'Recruitment Drive', 80);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, estimated_hours) VALUES (5, 104, 'Q3 Audit', 160);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20) DEFAULT 'EN';
ALTER TABLE employees ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN physical_access_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN supports_remote BOOLEAN DEFAULT TRUE;
INSERT INTO departments (dept_id, dept_name, budget_limit, regional_office, department_head) VALUES (5, 'Operations', 400000.00, 'North', 'Sarah Miller');
INSERT INTO departments (dept_id, dept_name, budget_limit, regional_office, department_head) VALUES (6, 'Sales', 250000.00, 'West', 'Mike Ross');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, middle_name) VALUES (106, 'David', 'Miller', 'david.miller@company.com', '2023-05-12', 95000, 5, 'James');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, middle_name) VALUES (107, 'Emma', 'Wilson', 'emma.wilson@company.com', '2023-06-01', 88000, 6, 'Grace');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, estimated_hours, project_category) VALUES (6, 106, 'Network Upgrade', 300, 'Infrastructure');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, estimated_hours, project_category) VALUES (7, 107, 'Client Retention', 150, 'Sales Strategy');
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'ONBOARDING';
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE project_assignments ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN project_category SET DEFAULT 'General';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN location_code SET DEFAULT 'HQ';
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN eye_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN shoe_size INTEGER;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN square_footage INTEGER;
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE departments ADD COLUMN noise_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN last_renovation_date DATE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, blood_type, eye_color) VALUES (108, 'Frank', 'Castle', 'frank.castle@company.com', '2023-09-01', 100000, 1, 'O+', 'Brown');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, blood_type, eye_color) VALUES (109, 'Gina', 'Linetti', 'gina.l@company.com', '2023-09-15', 70000, 4, 'AB-', 'Blue');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, estimated_hours, project_category) VALUES (8, 108, 'DevOps Pipeline', 50, 'IT');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, estimated_hours, project_category) VALUES (9, 109, 'Marketing Campaign', 40, 'Publicity');
ALTER TABLE employees DROP COLUMN IF EXISTS shoe_size;
ALTER TABLE departments DROP COLUMN IF EXISTS noise_level;
ALTER TABLE employees RENAME COLUMN email TO work_email;
ALTER TABLE departments RENAME COLUMN dept_name TO department_label;
ALTER TABLE employees ALTER COLUMN internal_rank SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN remote_work_eligible SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN physical_access_level SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN supports_remote SET DEFAULT FALSE;
INSERT INTO employees (emp_id, first_name, last_name, work_email, hire_date, salary, dept_id) VALUES (110, 'Hank', 'Hill', 'hank.h@company.com', '2023-10-01', 60000, 5);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, estimated_hours) VALUES (10, 110, 'Propane Optimization', 100);