DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_in_project VARCHAR(50),
    hours_allocated INTEGER
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 1, 85000, 'Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-03-22', 1, 95000, 'Architect');
INSERT INTO projects (project_name, start_date, end_date, priority_level) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_name, start_date, end_date, priority_level) VALUES ('Mobile App', '2023-06-01', '2024-06-01', 2);
INSERT INTO project_tasks (project_id, task_description, due_date) VALUES (1, 'Setup environment', '2023-02-01');
INSERT INTO project_tasks (project_id, task_description, due_date) VALUES (1, 'Data migration', '2023-05-01');
INSERT INTO project_assignments (emp_id, project_id, role_in_project, hours_allocated) VALUES (1, 1, 'Backend', 120);
INSERT INTO project_assignments (emp_id, project_id, role_in_project, hours_allocated) VALUES (2, 1, 'Lead', 150);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
UPDATE departments SET internal_code = 'ENG01' WHERE dept_name = 'Engineering';
UPDATE departments SET internal_code = 'MKT01' WHERE dept_name = 'Marketing';
INSERT INTO departments (dept_name, office_location, budget, internal_code) VALUES ('Sales', 'Building C', 300000, 'SAL01');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title, middle_name) VALUES ('Bob', 'Brown', 'bob.b@example.com', '2021-05-10', 3, 70000, 'Analyst', 'James');
INSERT INTO project_tasks (project_id, task_description, due_date, is_completed) VALUES (2, 'Design UI', '2023-07-01', TRUE);
INSERT INTO project_tasks (project_id, task_description, due_date, is_completed) VALUES (2, 'Setup API', '2023-08-01', FALSE);
INSERT INTO project_assignments (emp_id, project_id, role_in_project, hours_allocated) VALUES (3, 2, 'Data Specialist', 80);
UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Developer';
UPDATE projects SET project_status = 'active' WHERE project_name = 'Cloud Migration';
ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'Junior Staff';
INSERT INTO departments (dept_name, office_location, budget, internal_code) VALUES ('HR', 'Building D', 150000, 'HR01');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Alice', 'Green', 'alice.g@example.com', '2022-09-01', 4, 60000, 'HR Manager');
ALTER TABLE projects ADD COLUMN description TEXT;
UPDATE projects SET description = 'Moving to AWS' WHERE project_name = 'Cloud Migration';
UPDATE projects SET description = 'Building Flutter app' WHERE project_name = 'Mobile App';
INSERT INTO project_tasks (project_id, task_description, due_date) VALUES (1, 'Final Review', '2023-11-01');
INSERT INTO project_tasks (project_id, task_description, due_date) VALUES (2, 'QA Testing', '2023-09-01');
INSERT INTO project_assignments (emp_id, project_id, role_in_project, hours_allocated) VALUES (1, 2, 'Frontend', 100);
INSERT INTO project_assignments (emp_id, project_id, role_in_project, hours_allocated) VALUES (2, 2, 'Tech Lead', 200);
UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE departments SET budget = budget * 1.1 WHERE dept_name = 'Engineering';
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Charlie', 'White', 'charlie.w@example.com', '2023-01-10', 2, 65000, 'Marketing Specialist');
UPDATE projects SET project_status = 'completed' WHERE project_name = 'Cloud Migration';
ALTER TABLE employees ADD COLUMN home_address TEXT;
UPDATE employees SET home_address = '123 Main St' WHERE first_name = 'John';
UPDATE employees SET home_address = '456 Oak Ave' WHERE first_name = 'Jane';
INSERT INTO project_tasks (project_id, task_description, due_date, is_completed) VALUES (2, 'Deployment', '2024-01-01', FALSE);
INSERT INTO project_assignments (emp_id, project_id, role_in_project, hours_allocated) VALUES (4, 2, 'Coordinator', 50);
INSERT INTO departments (dept_name, office_location, budget, internal_code) VALUES ('IT', 'Building E', 400000, 'IT01');
UPDATE departments SET budget = 260000 WHERE dept_name = 'Marketing';
ALTER TABLE employees ALTER COLUMN email TYPE VARCHAR(150);
UPDATE employees SET salary = 90000 WHERE first_name = 'John' AND last_name = 'Doe';
INSERT INTO project_tasks (project_id, task_description, due_date) VALUES (2, 'Documentation', '2024-05-01');
INSERT INTO project_assignments (emp_id, project_id, role_in_project, hours_allocated) VALUES (1, 2, 'Reviewer', 20);
UPDATE projects SET priority_level = 3 WHERE project_name = 'Mobile App';
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;
INSERT INTO departments (dept_name, office_location, budget, internal_code) VALUES ('Finance', 'Building F', 200000, 'FIN01');
UPDATE projects SET end_date = '2024-07-01' WHERE project_name = 'Mobile App';
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
UPDATE employees SET emergency_contact = 'Jane Doe' WHERE first_name = 'John';
UPDATE employees SET emergency_contact = 'John Smith' WHERE first_name = 'Jane';
INSERT INTO project_tasks (project_id, task_description, due_date, is_completed) VALUES (1, 'Archive', '2024-01-15', TRUE);
UPDATE projects SET project_status = 'archived' WHERE project_name = 'Cloud Migration';
INSERT INTO project_assignments (emp_id, project_id, role_in_project, hours_allocated) VALUES (2, 2, 'Consultant', 30);
UPDATE employees SET salary = salary + 2000 WHERE dept_id = 1;
UPDATE departments SET budget = budget + 50000 WHERE dept_name = 'IT';
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Dave', 'Black', 'dave.b@example.com', '2023-08-15', 5, 75000, 'Systems Admin');
UPDATE projects SET description = 'Updated description' WHERE project_id = 2;
INSERT INTO project_tasks (project_id, task_description, due_date) VALUES (2, 'Beta Testing', '2024-03-01');
UPDATE employees SET home_address = '789 Pine Rd' WHERE first_name = 'Bob';
INSERT INTO departments (dept_name, office_location, budget, internal_code) VALUES ('Legal', 'Building G', 120000, 'LEG01');
UPDATE projects SET priority_level = 1 WHERE project_name = 'Mobile App';
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 5;
INSERT INTO project_assignments (emp_id, project_id, role_in_project, hours_allocated) VALUES (5, 2, 'Admin', 40);
UPDATE employees SET salary = 80000 WHERE emp_id = 3;
UPDATE departments SET budget = 210000 WHERE dept_name = 'Finance';
INSERT INTO project_tasks (project_id, task_description, due_date, is_completed) VALUES (2, 'Final Polish', '2024-05-15', FALSE);
UPDATE projects SET project_status = 'active' WHERE project_name = 'Mobile App';
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
UPDATE employees SET remote_work = TRUE WHERE job_title = 'Developer';
UPDATE employees SET remote_work = TRUE WHERE job_title = 'Analyst';
UPDATE departments SET office_location = 'Building H' WHERE dept_name = 'Finance';
INSERT INTO project_assignments (emp_id, project_id, role_in_project, hours_allocated) VALUES (1, 2, 'Developer', 40);
UPDATE employees SET emergency_contact = 'N/A' WHERE emp_id = 3;
UPDATE projects SET description = 'Very Important Mobile App' WHERE project_name = 'Mobile App';
UPDATE departments SET internal_code = 'HR_DEPT' WHERE dept_name = 'HR';
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Eve', 'Yellow', 'eve.y@example.com', '2023-11-01', 6, 90000, 'Counsel');
UPDATE employees SET salary = salary * 1.02 WHERE dept_id = 3;
UPDATE departments SET budget = budget + 10000 WHERE dept_name = 'Legal';
INSERT INTO project_tasks (project_id, task_description, due_date) VALUES (2, 'Security Audit', '2024-04-15');
UPDATE projects SET priority_level = 2 WHERE project_name = 'Mobile App';
UPDATE employees SET phone_number = '555-0106' WHERE emp_id = 6;
UPDATE employees SET emergency_contact = 'None' WHERE emp_id = 6;
UPDATE employees SET remote_work = FALSE WHERE job_title = 'Counsel';
INSERT INTO project_assignments (emp_id, project_id, role_in_project, hours_allocated) VALUES (6, 2, 'Legal Counsel', 20);
UPDATE employees SET salary = 92000 WHERE emp_id = 6;
UPDATE departments SET budget = 130000 WHERE dept_name = 'Legal';
UPDATE projects SET description = 'App for client' WHERE project_name = 'Mobile App';
UPDATE employees SET home_address = '101 Maple Ave' WHERE first_name = 'Alice';
UPDATE employees SET home_address = '202 Cedar St' WHERE first_name = 'Eve';
UPDATE employees SET remote_work = TRUE WHERE first_name = 'Alice';
INSERT INTO project_tasks (project_id, task_description, due_date, is_completed) VALUES (2, 'Launch', '2024-06-01', FALSE)