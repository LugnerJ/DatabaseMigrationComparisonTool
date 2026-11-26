DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    phone_number VARCHAR(50),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50),
    birth_date DATE,
    ssn_hash VARCHAR(64)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'London', 1200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 2500000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Alice', 'Smith', 'alice.smith@example.com', '2020-01-15', 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Bob', 'Johnson', 'bob.johnson@example.com', '2021-03-22', 1, 'Junior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Charlie', 'Brown', 'charlie.brown@example.com', '2019-06-10', 2, 'HR Manager');
INSERT INTO employee_details (employee_id, city, phone_number) VALUES (1, 'New York', '555-0101');
INSERT INTO employee_details (employee_id, city, phone_number) VALUES (2, 'New York', '555-0102');
INSERT INTO employee_details (employee_id, city, phone_number) VALUES (3, 'London', '555-0999');
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Apollo', '2023-01-01', 'Active', 1);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Zeus', '2023-02-15', 'Planned', 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Database Migration', 1, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Frontend Refactoring', 2, 80);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Cloud Setup', 1, 120);
INSERT INTO project_assignments (project_id, employee_id, role, is_lead) VALUES (1, 1, 'Lead Architect', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role, is_lead) VALUES (1, 2, 'Developer', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role, is_lead) VALUES (2, 2, 'Developer', TRUE);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN cost_rate NUMERIC(10, 2) DEFAULT 0.00;
UPDATE employees SET middle_name = 'Ann' WHERE employee_id = 1;
UPDATE projects SET description = 'Main platform upgrade' WHERE project_id = 1;
UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE department_id = 2;
UPDATE departments SET internal_code = 'MKT-01' WHERE department_id = 3;
UPDATE employee_details SET blood_type = 'O+' WHERE employee_id = 1;
UPDATE project_tasks SET actual_hours = 10 WHERE task_id = 1;
UPDATE project_assignments SET cost_rate = 150.00 WHERE assignment_id = 1;
UPDATE project_assignments SET cost_rate = 100.00 WHERE assignment_id = 2;
UPDATE project_assignments SET cost_rate = 120.00 WHERE assignment_id = 3;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN email SET DATA TYPE VARCHAR(320);
ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN title SET DATA TYPE VARCHAR(300);
ALTER TABLE project_assignments ALTER COLUMN role SET DATA TYPE VARCHAR(150);
ALTER TABLE employee_details ALTER COLUMN address_line1 SET DATA TYPE VARCHAR(500);
ALTER TABLE employee_details ALTER COLUMN address_line2 SET DATA TYPE VARCHAR(500);
ALTER TABLE employee_details ALTER COLUMN city SET DATA TYPE VARCHAR(200);
ALTER TABLE employee_details ALTER COLUMN emergency_contact_name SET DATA TYPE VARCHAR(300);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(50) DEFAULT 'English';
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
UPDATE employees SET office_number = 'A101' WHERE employee_id = 1;
UPDATE employees SET office_number = 'A102' WHERE employee_id = 2;
UPDATE employees SET office_number = 'B201' WHERE employee_id = 3;
UPDATE projects SET priority_level = 2 WHERE project_id = 1;
UPDATE projects SET priority_level = 3 WHERE project_id = 2;
UPDATE departments SET is_remote = TRUE WHERE department_id = 3;
UPDATE employee_details SET preferred_language = 'Spanish' WHERE employee_id = 3;
UPDATE project_tasks SET is_blocked = FALSE WHERE task_id = 1;
UPDATE project_tasks SET is_blocked = TRUE WHERE task_id = 2;
UPDATE project_assignments SET notes = 'Primary lead' WHERE assignment_id = 1;
UPDATE project_assignments SET notes = 'Standard dev' WHERE assignment_id = 2;
UPDATE project_assignments SET notes = 'Consultant role' WHERE assignment_id = 3;
ALTER TABLE employees ALTER COLUMN middle_name SET DEFAULT 'N/A';
ALTER TABLE projects ALTER COLUMN description SET DEFAULT 'No description provided';
ALTER TABLE departments ALTER COLUMN internal_code SET DEFAULT 'TBD';
ALTER TABLE employee_details ALTER COLUMN blood_type SET DEFAULT 'Unknown';
ALTER TABLE project_tasks ALTER COLUMN actual_hours SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN cost_rate SET DEFAULT 0.00;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(18, 2) DEFAULT 0.00;
ALTER TABLE employees ADD COLUMN emergency_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN home_country VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
UPDATE project_tasks SET completion_percentage = 25 WHERE task_id = 1;
UPDATE projects SET budget_estimate = 150000.00 WHERE project_id = 1;
UPDATE employees SET emergency_contact_email = 'contact@example.com' WHERE employee_id = 1;
UPDATE departments SET manager_name = 'Sarah Jenkins' WHERE department_id = 1;
UPDATE employee_details SET home_country = 'USA' WHERE employee_id = 1;
UPDATE project_assignments SET allocation_percentage = 50 WHERE assignment_id = 1;
ALTER TABLE employees RENAME TO staff;
ALTER TABLE staff RENAME COLUMN hire_date TO joined_at;
ALTER TABLE staff RENAME COLUMN job_title TO designation;
ALTER TABLE staff RENAME TO employees;
ALTER TABLE employees RENAME COLUMN joined_at TO hire_date;
ALTER TABLE employees RENAME COLUMN designation TO job_title