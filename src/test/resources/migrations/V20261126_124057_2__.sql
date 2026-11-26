DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50)
);

CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(20),
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    employee_id INTEGER REFERENCES employees(employee_id),
    start_date DATE,
    end_date DATE,
    role_description VARCHAR(255),
    allocation_percentage INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON employee_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'HR', 'Building B', 150000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'Finance', 'Building C', 200000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id, job_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 85000, 1, 'Senior Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 92000, 1, 'Tech Lead');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id, job_title) VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', 65000, 2, 'HR Specialist');

INSERT INTO employee_tasks (task_id, employee_id, task_name, description, priority, status) VALUES (1, 101, 'Refactor Auth', 'Rewrite authentication module', 1, 'In Progress');
INSERT INTO employee_tasks (task_id, employee_id, task_name, description, priority, status) VALUES (2, 102, 'Database Migration', 'Migrate to v16', 1, 'Pending');
INSERT INTO employee_tasks (task_id, employee_id, task_name, description, priority, status) VALUES (3, 103, 'Policy Update', 'Update employee handbook', 2, 'Completed');

INSERT INTO project_assignments (assignment_id, project_name, employee_id, start_date, role_description, allocation_percentage) VALUES (1, 'Cloud Migration', 101, '2023-01-01', 'Backend Lead', 50);
INSERT INTO project_assignments (assignment_id, project_name, employee_id, start_date, role_description, allocation_percentage) VALUES (2, 'Legacy Shutdown', 102, '2023-02-01', 'Architect', 30);
INSERT INTO project_assignments (assignment_id, project_name, employee_id, start_date, role_description, allocation_percentage) VALUES (3, 'Audit 2024', 103, '2023-03-01', 'Coordination', 100);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE employee_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE employee_tasks ADD COLUMN notes TEXT;
ALTER TABLE employee_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN budget_code VARCHAR(20);

COMMENT ON TABLE employees IS 'Table storing all company personnel data';
COMMENT ON COLUMN employees.salary IS 'Annual salary in USD';
COMMENT ON TABLE departments IS 'Organizational structure table';
COMMENT ON TABLE project_assignments IS 'Mapping of employees to specific project initiatives';

UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 101;
UPDATE employees SET middle_name = 'Marie' WHERE employee_id = 102;
UPDATE employees SET middle_name = 'Jane' WHERE employee_id = 103;

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'TBD';

INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Marketing', 'Building E', 250000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (6, 'IT', 'Building F', 400000.00);

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;

UPDATE employees SET nationality = 'USA' WHERE employee_id = 101;
UPDATE employees SET nationality = 'Canada' WHERE employee_id = 102;
UPDATE employees SET nationality = 'UK' WHERE employee_id = 103;

INSERT INTO employee_tasks (task_id, employee_id, task_name, description, priority, status) VALUES (4, 101, 'API Documentation', 'Write swagger specs', 3, 'Pending');
INSERT INTO employee_tasks (task_id, employee_id, task_name, description, priority, status) VALUES (5, 102, 'UI Polish', 'Fix css bugs', 2, 'In Progress');

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE department_id = 2;
UPDATE departments SET internal_code = 'FIN-01' WHERE department_id = 3;

UPDATE project_assignments SET project_lead = 'Smith' WHERE assignment_id = 1;
UPDATE project_assignments SET project_lead = 'Doe' WHERE assignment_id = 2;
UPDATE project_assignments SET project_lead = 'Brown' WHERE assignment_id = 3;

UPDATE project_assignments SET phase = 'Alpha' WHERE assignment_id = 1;
UPDATE project_assignments SET phase = 'Beta' WHERE assignment_id = 2;
UPDATE project_assignments SET phase = 'Gamma' WHERE assignment_id = 3;

ALTER TABLE employee_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;