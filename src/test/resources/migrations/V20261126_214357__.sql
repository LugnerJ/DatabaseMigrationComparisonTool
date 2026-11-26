DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS project_manager;

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT,
    description TEXT,
    department_id INT REFERENCES departments(id)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    job_title VARCHAR(100),
    salary INT,
    department_id INT REFERENCES departments(id)
);

CREATE TABLE employee_performance (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    review_date DATE,
    rating INT,
    comments TEXT,
    reviewer_name VARCHAR(255),
    objective_score FLOAT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    project_id INT REFERENCES projects(id),
    hours_allocated INT,
    role_assigned VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN status VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;

GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_admin;
GRANT SELECT ON projects TO hr_admin;

GRANT SELECT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON projects TO project_manager;
GRANT SELECT ON employees TO project_manager;

INSERT INTO departments (name, budget, location, manager_name) VALUES ('Engineering', 500000.00, 'New York', 'Alice Smith');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Marketing', 250000.00, 'San Francisco', 'Bob Jones');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Sales', 300000.00, 'Chicago', 'Charlie Brown');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Human Resources', 150000.00, 'Austin', 'Diana Prince');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Finance', 400000.00, 'Boston', 'Edward Norton');

INSERT INTO projects (title, start_date, end_date, priority, description, department_id, budget_estimate) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Move infrastructure to cloud', 1, 150000.00);
INSERT INTO projects (title, start_date, end_date, priority, description, department_id, budget_estimate) VALUES ('Brand Refresh', '2023-03-01', '2023-09-30', 2, 'Update logo and assets', 2, 50000.00);
INSERT INTO projects (title, start_date, end_date, priority, description, department_id, budget_estimate) VALUES ('Q3 Sales Drive', '2023-07-01', '2023-09-30', 1, 'Increase market share', 3, 75000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, job_title, salary, department_id, middle_name, status, phone_number) VALUES ('John', 'Doe', 'jdoe@corp.com', '2020-05-15', 'Software Engineer', 95000, 1, 'Quincy', 'Active', '555-0101');
INSERT INTO employees (first_name, last_name, email, hire_date, job_title, salary, department_id, middle_name, status, phone_number) VALUES ('Jane', 'Smith', 'jsmith@corp.com', '2019-08-22', 'Manager', 120000, 1, 'Marie', 'Active', '555-0102');
INSERT INTO employees (first_name, last_name, email, hire_date, job_title, salary, department_id, middle_name, status, phone_number) VALUES ('Sam', 'Wilson', 'swilson@corp.com', '2021-01-10', 'Marketing Lead', 85000, 2, 'Lee', 'Active', '555-0103');
INSERT INTO employees (first_name, last_name, email, hire_date, job_title, salary, department_id, middle_name, status, phone_number) VALUES ('Emily', 'Davis', 'edavis@corp.com', '2022-03-14', 'Account Executive', 70000, 3, 'Rose', 'Active', '555-0104');
INSERT INTO employees (first_name, last_name, email, hire_date, job_title, salary, department_id, middle_name, status, phone_number) VALUES ('Michael', 'Brown', 'mbrown@corp.com', '2020-11-01', 'HR Recruiter', 65000, 4, 'James', 'Active', '555-0105');

INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_name, objective_score) VALUES (1, '2023-01-15', 5, 'Exceptional coding skills', 'Jane Smith', 9.5);
INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_name, objective_score) VALUES (3, '2023-02-20', 4, 'Great campaign management', 'Bob Jones', 8.2);
INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_name, objective_score) VALUES (4, '2023-03-10', 3, 'Meeting targets consistently', 'Charlie Brown', 7.5);

INSERT INTO project_assignments (employee_id, project_id, hours_allocated, role_assigned, is_active) VALUES (1, 1, 160, 'Lead Developer', TRUE);
INSERT INTO project_assignments (employee_id, project_id, hours_allocated, role_assigned, is_active) VALUES (2, 1, 80, 'Supervisor', TRUE);
INSERT INTO project_assignments (employee_id, project_id, hours_allocated, role_assigned, is_active) VALUES (3, 2, 120, 'Campaign Manager', TRUE);
INSERT INTO project_assignments (employee_id, project_id, hours_allocated, role_assigned, is_active) VALUES (4, 3, 100, 'Sales Representative', TRUE);

ALTER TABLE employees ADD COLUMN performance_level VARCHAR(20) DEFAULT 'Standard';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_identifier UUID DEFAULT gen_random_uuid();
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN training_required BOOLEAN DEFAULT FALSE;

UPDATE employees SET status = 'Inactive' WHERE id = 5;
UPDATE projects SET is_completed = TRUE WHERE end_date < CURRENT_DATE;
UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-02' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'SLS-03' WHERE name = 'Sales';
UPDATE departments SET internal_code = 'HR-04' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'FIN-05' WHERE name = 'Finance';

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employee_performance ALTER COLUMN objective_score SET DEFAULT 0.0;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_assignment_emp ON project_assignments(employee_id);
CREATE INDEX idx_assignment_proj ON project_assignments(project_id);
CREATE INDEX idx_performance_emp ON employee_performance(employee_id);

ALTER TABLE employees ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employee_performance ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE employees RENAME TO staff;
ALTER TABLE staff RENAME TO employees;

ALTER TABLE projects ADD COLUMN visibility_level INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN head_count_limit INT DEFAULT 50;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN priority_level INT DEFAULT 2;

-- Final cleanup of placeholders
ALTER TABLE employees DROP COLUMN IF EXISTS personal_email;
ALTER TABLE projects DROP COLUMN IF EXISTS visibility_level;
ALTER TABLE departments DROP COLUMN IF EXISTS head_count_limit;
ALTER TABLE employee_performance DROP COLUMN IF EXISTS next_review_date;
ALTER TABLE project_assignments DROP COLUMN IF EXISTS priority_level;

VACUUM ANALYZE employees;
VACUUM ANALYZE projects;
VACUUM ANALYZE departments;
VACUUM ANALYZE employee_performance;
VACUUM ANALYZE project_assignments;