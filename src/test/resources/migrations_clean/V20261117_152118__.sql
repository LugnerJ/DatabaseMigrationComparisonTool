DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS hr_admin;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(250) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT,
    client_name VARCHAR(100),
    department_id INTEGER
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(50),
    assigned_date DATE,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT ON projects TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO project_manager;

INSERT INTO departments (dept_name, location, budget, manager_name) VALUES ('Engineering', 'Building A', 500000.00, 'Alice');
INSERT INTO departments (dept_name, location, budget, manager_name) VALUES ('Human Resources', 'Building B', 100000.00, 'Bob');
INSERT INTO departments (dept_name, location, budget, manager_name) VALUES ('Marketing', 'Building C', 250000.00, 'Charlie');
INSERT INTO departments (dept_name, location, budget, manager_name) VALUES ('Sales', 'Building D', 300000.00, 'David');
INSERT INTO departments (dept_name, location, budget, manager_name) VALUES ('Research', 'Building E', 750000.00, 'Eve');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-10', 80000, 'Developer', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-15', 95000, 'Architect', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, dept_id) VALUES ('Sam', 'Brown', 'sam.brown@corp.com', '2021-03-22', 60000, 'Analyst', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, dept_id) VALUES ('Lucy', 'White', 'lucy.white@corp.com', '2022-07-01', 70000, 'Recruiter', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, dept_id) VALUES ('Mark', 'Green', 'mark.green@corp.com', '2020-11-12', 85000, 'Researcher', 5);

INSERT INTO projects (project_name, start_date, end_date, status, priority, department_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, status, priority, department_id) VALUES ('Market Research', '2023-02-01', '2023-06-01', 'On Hold', 2, 3);
INSERT INTO projects (project_name, start_date, end_date, status, priority, department_id) VALUES ('New HQ Setup', '2023-04-01', '2024-04-01', 'Planning', 3, 2);

INSERT INTO project_assignments (emp_id, project_id, role_assigned, assigned_date, hours_allocated, is_lead) VALUES (1, 1, 'Lead Dev', '2023-01-05', 1000, TRUE);
INSERT INTO project_assignments (emp_id, project_id, role_assigned, assigned_date, hours_allocated, is_lead) VALUES (2, 1, 'Consultant', '2023-01-05', 500, FALSE);
INSERT INTO project_assignments (emp_id, project_id, role_assigned, assigned_date, hours_allocated, is_lead) VALUES (3, 2, 'Research Lead', '2023-02-10', 300, TRUE);
INSERT INTO project_assignments (emp_id, project_id, role_assigned, assigned_date, hours_allocated, is_lead) VALUES (5, 2, 'Data Analyst', '2023-02-10', 200, FALSE);

ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN phone_ext VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_budget NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN website VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN client_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN task_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE departments ADD COLUMN mail_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN completion_status VARCHAR(20);

UPDATE projects SET progress_pct = 50 WHERE status = 'Active';
UPDATE employees SET address = '123 Maple St' WHERE job_title = 'Developer';
UPDATE departments SET foundation_year = 1990 WHERE dept_name = 'Engineering';
UPDATE project_assignments SET cost_code = 'A100' WHERE role_assigned = 'Lead Dev';
UPDATE projects SET estimated_budget = 100000.00 WHERE project_name = 'Cloud Migration';
UPDATE employees SET supervisor_id = 2 WHERE job_title = 'Developer';
UPDATE departments SET website = 'www.eng.corp.com' WHERE dept_name = 'Engineering';
UPDATE project_assignments SET notes = 'High priority task' WHERE is_lead = TRUE;
UPDATE projects SET client_email = 'client@example.com' WHERE project_name = 'Cloud Migration';
UPDATE employees SET birth_date = '1990-05-20' WHERE first_name = 'John';
UPDATE departments SET region = 'North' WHERE dept_name = 'Engineering';
UPDATE project_assignments SET is_billable = TRUE WHERE is_billable IS NULL;
UPDATE projects SET internal_code = 'PRJ-001' WHERE project_name = 'Cloud Migration';
UPDATE employees SET blood_type = 'O+' WHERE first_name = 'John';
UPDATE departments SET mail_code = 'ENG-01' WHERE dept_name = 'Engineering';
UPDATE project_assignments SET completion_status = 'Pending' WHERE completion_status IS NULL;
UPDATE projects SET sponsor_name = 'Jane Doe' WHERE project_name = 'Cloud Migration';
UPDATE employees SET emergency_contact = 'Mary Doe' WHERE first_name = 'John';
UPDATE departments SET phone_ext = '5555' WHERE dept_name = 'Engineering';
UPDATE project_assignments SET task_count = 10 WHERE role_assigned = 'Lead Dev';