DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_generator;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills VARCHAR(200),
    years_experience INTEGER
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_generator;

INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'Sales', 250000.00, 'Building B');
INSERT INTO departments (dept_id, name, budget, location) VALUES (3, 'HR', 150000.00, 'Building C');
INSERT INTO departments (dept_id, name, budget, location) VALUES (4, 'Marketing', 200000.00, 'Building D');
INSERT INTO departments (dept_id, name, budget, location) VALUES (5, 'Operations', 300000.00, 'Building E');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@example.com', '2021-03-22', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', '2019-11-10', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (104, 'Diana', 'Prince', 'diana@example.com', '2022-05-05', 3);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (105, 'Edward', 'Norton', 'ed@example.com', '2023-01-20', 4);

INSERT INTO employee_profiles (profile_id, emp_id, bio, skills, years_experience) VALUES (1, 101, 'Senior Dev', 'Java, SQL, Python', 10);
INSERT INTO employee_profiles (profile_id, emp_id, bio, skills, years_experience) VALUES (2, 102, 'Junior Dev', 'JavaScript, HTML', 2);
INSERT INTO employee_profiles (profile_id, emp_id, bio, skills, years_experience) VALUES (3, 103, 'Sales Lead', 'CRM, Negotiation', 8);
INSERT INTO employee_profiles (profile_id, emp_id, bio, skills, years_experience) VALUES (4, 104, 'HR Specialist', 'Recruiting', 5);
INSERT INTO employee_profiles (profile_id, emp_id, bio, skills, years_experience) VALUES (5, 105, 'Marketing Analyst', 'SEO, SEM', 4);

INSERT INTO projects (proj_id, project_name, start_date, end_date, status, manager_id) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 101);
INSERT INTO projects (proj_id, project_name, start_date, end_date, status, manager_id) VALUES (2, 'New Website', '2023-06-01', '2023-11-30', 'Planning', 102);

INSERT INTO project_tasks (task_id, proj_id, description, assigned_to, due_date, priority, completed) VALUES (1, 1, 'Setup DB', 101, '2023-02-01', 1, TRUE);
INSERT INTO project_tasks (task_id, proj_id, description, assigned_to, due_date, priority, completed) VALUES (2, 1, 'API Dev', 102, '2023-03-01', 2, FALSE);
INSERT INTO project_tasks (task_id, proj_id, description, assigned_to, due_date, priority, completed) VALUES (3, 2, 'UI Mockups', 102, '2023-07-01', 1, FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE departments SET internal_code = 'ENG01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'SAL02' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR03' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'MKT04' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'OPS05' WHERE dept_id = 5;

UPDATE projects SET priority_level = 1 WHERE proj_id = 1;
UPDATE projects SET priority_level = 2 WHERE proj_id = 2;

UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 3;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;

UPDATE employee_profiles SET emergency_contact = 'Jane Smith' WHERE profile_id = 1;
UPDATE employee_profiles SET emergency_contact = 'Mary Jones' WHERE profile_id = 2;
UPDATE employee_profiles SET emergency_contact = 'Tom Brown' WHERE profile_id = 3;
UPDATE employee_profiles SET emergency_contact = 'Steve Prince' WHERE profile_id = 4;
UPDATE employee_profiles SET emergency_contact = 'Alice Norton' WHERE profile_id = 5;