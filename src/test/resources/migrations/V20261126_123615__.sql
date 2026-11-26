DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_salaries;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    location TEXT DEFAULT 'Headquarters',
    budget NUMERIC(15, 2) DEFAULT 0.00
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE employee_salaries (
    salary_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    base_salary NUMERIC(15, 2) NOT NULL,
    bonus NUMERIC(15, 2) DEFAULT 0.00,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'pending'
);
CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role TEXT
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    milestone_name TEXT NOT NULL,
    due_date DATE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(proj_id),
    details TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2);
INSERT INTO projects (project_name, start_date, status) VALUES ('Cloud Migration', '2023-01-01', 'active');
INSERT INTO projects (project_name, start_date, status) VALUES ('Brand Refresh', '2023-02-01', 'planned');
INSERT INTO project_milestones (proj_id, milestone_name, due_date) VALUES (1, 'Phase 1 Complete', '2023-06-01');
INSERT INTO project_milestones (proj_id, milestone_name, due_date) VALUES (1, 'Phase 2 Complete', '2023-12-01');
INSERT INTO project_members (emp_id, proj_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (emp_id, proj_id, role) VALUES (2, 2, 'Content Strategist');
INSERT INTO employee_salaries (emp_id, base_salary, bonus) VALUES (1, 95000.00, 5000.00);
INSERT INTO employee_salaries (emp_id, base_salary, bonus) VALUES (2, 75000.00, 2000.00);
INSERT INTO project_assignments (project_id, details) VALUES (1, 'Initial resource allocation for cloud transition.');
INSERT INTO project_assignments (project_id, details) VALUES (2, 'Design new visual identity for summer campaign.');
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN priority INTEGER;
ALTER TABLE employee_salaries ADD COLUMN currency TEXT DEFAULT 'USD';
ALTER TABLE project_milestones ADD COLUMN completed BOOLEAN DEFAULT FALSE;
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('HR', 'Building C', 100000.00, 'HR-001');
INSERT INTO employees (first_name, last_name, email, dept_id, phone_number) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 1, '555-0101');
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Internal Audit', '2023-05-01', 'active', 1);
INSERT INTO employee_salaries (emp_id, base_salary, bonus, currency) VALUES (3, 60000.00, 1000.00, 'USD');
INSERT INTO project_milestones (proj_id, milestone_name, due_date, completed) VALUES (3, 'Data Gathering', '2023-07-01', TRUE);
INSERT INTO project_assignments (project_id, details) VALUES (3, 'Conduct Q2 internal audit.');
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Office';
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE employee_salaries ALTER COLUMN last_updated SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_milestones ALTER COLUMN completed SET DEFAULT FALSE;
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Sales', 'Building D', 300000.00, 'SAL-001');
INSERT INTO employees (first_name, last_name, email, dept_id, phone_number) VALUES ('Bob', 'White', 'bob.w@corp.com', 4, '555-0202');
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('CRM Integration', '2023-08-01', 'new', 2);
INSERT INTO employee_salaries (emp_id, base_salary, bonus, currency) VALUES (4, 85000.00, 3000.00, 'USD');
INSERT INTO project_milestones (proj_id, milestone_name, due_date, completed) VALUES (4, 'Vendor Selection', '2023-09-01', FALSE);
INSERT INTO project_assignments (project_id, details) VALUES (4, 'Evaluate CRM software vendors.');
UPDATE departments SET budget = budget * 1.05 WHERE dept_name = 'Engineering';
UPDATE employees SET phone_number = '555-9999' WHERE first_name = 'John';
UPDATE projects SET status = 'completed' WHERE project_name = 'Cloud Migration';
UPDATE employee_salaries SET bonus = bonus + 500 WHERE base_salary > 80000;
UPDATE project_milestones SET completed = TRUE WHERE milestone_name = 'Phase 1 Complete';
UPDATE project_assignments SET details = 'Archived' WHERE id = 1;
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Support', 'Building E', 150000.00, 'SUP-001');
INSERT INTO employees (first_name, last_name, email, dept_id, phone_number) VALUES ('Charlie', 'Green', 'charlie.g@corp.com', 5, '555-0303');
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Help Desk Training', '2023-10-01', 'new', 3);
INSERT INTO employee_salaries (emp_id, base_salary, bonus, currency) VALUES (5, 55000.00, 500.00, 'USD');
INSERT INTO project_milestones (proj_id, milestone_name, due_date, completed) VALUES (5, 'Training Modules', '2023-11-01', FALSE);
INSERT INTO project_assignments (project_id, details) VALUES (5, 'Create standard operating procedures.');
UPDATE departments SET budget = 160000.00 WHERE dept_name = 'Support';
UPDATE employees SET phone_number = '555-8888' WHERE first_name = 'Jane';
UPDATE projects SET status = 'active' WHERE project_name = 'Brand Refresh';
UPDATE employee_salaries SET currency = 'EUR' WHERE emp_id = 2;
UPDATE project_milestones SET due_date = '2023-12-31' WHERE milestone_name = 'Phase 2 Complete';
UPDATE project_assignments SET details = 'Active training phase.' WHERE id = 5;