DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS service_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    established_date DATE,
    department_head_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    linkedin_url VARCHAR(500),
    years_experience INTEGER
);

CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_type VARCHAR(50),
    quantity INTEGER,
    purchase_date DATE,
    is_deprecated BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_title VARCHAR(255),
    priority_level INTEGER,
    due_date DATE,
    completion_status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT ON employee_tasks TO developer_role;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO service_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, '2020-01-01', 101);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, '2021-06-15', 201);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 100000.00, '2019-03-10', 301);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, '2022-02-20', 401);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-05', 95000.00, TRUE, 1);
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob@company.com', '2020-02-10', 85000.00, TRUE, 1);
INSERT INTO employees VALUES (201, 'Charlie', 'Brown', 'charlie@company.com', '2021-07-01', 75000.00, TRUE, 2);
INSERT INTO employees VALUES (301, 'Diana', 'Prince', 'diana@company.com', '2019-04-15', 90000.00, TRUE, 3);
INSERT INTO employees VALUES (401, 'Edward', 'Norton', 'edward@company.com', '2022-03-01', 80000.00, TRUE, 4);

INSERT INTO employee_profiles VALUES (1, 101, 'Senior Software Engineer', ARRAY['Java', 'SQL', 'Python'], 'http://linkedin.com/alice', 10);
INSERT INTO employee_profiles VALUES (2, 102, 'Backend Developer', ARRAY['Go', 'Rust', 'Docker'], 'http://linkedin.com/bob', 5);
INSERT INTO employee_profiles VALUES (3, 201, 'Marketing Lead', ARRAY['SEO', 'Analytics'], 'http://linkedin.com/charlie', 7);

INSERT INTO department_resources VALUES (1, 1, 'Server', 10, '2020-05-01', FALSE);
INSERT INTO department_resources VALUES (2, 1, 'Workstation', 50, '2020-06-01', FALSE);
INSERT INTO department_resources VALUES (3, 2, 'Printer', 5, '2021-08-01', FALSE);

INSERT INTO employee_tasks VALUES (1, 101, 'Database Optimization', 1, '2023-12-31', 'In Progress');
INSERT INTO employee_tasks VALUES (2, 102, 'API Integration', 2, '2023-12-15', 'Pending');
INSERT INTO employee_tasks VALUES (3, 201, 'Q4 Campaign Strategy', 1, '2023-11-30', 'Completed');

INSERT INTO project_assignments VALUES (1, 101, 'Cloud Migration', '2023-01-01', '2024-01-01', 2000);
INSERT INTO project_assignments VALUES (2, 102, 'Data Pipeline', '2023-02-01', '2024-02-01', 1500);
INSERT INTO project_assignments VALUES (3, 301, 'Employee Onboarding', '2023-03-01', '2023-12-01', 500);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE department_resources ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE employee_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE employee_tasks ALTER COLUMN task_title SET NOT NULL;
ALTER TABLE employee_profiles ALTER COLUMN bio SET DEFAULT 'No bio provided';
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE employee_tasks ALTER COLUMN due_date SET NOT NULL;
ALTER TABLE project_assignments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id_encrypted TEXT;
ALTER TABLE employee_profiles ADD COLUMN internal_rating INTEGER;
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN assigned_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ALTER COLUMN hire_date SET NOT NULL;
ALTER TABLE departments ALTER COLUMN budget_allocation SET DEFAULT 0.00;
ALTER TABLE employee_profiles ALTER COLUMN years_experience SET DEFAULT 0;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN dependencies_list TEXT;