DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    salary INTEGER,
    rating NUMERIC(3, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;

INSERT INTO departments VALUES (1, 'Engineering', 'ENG', CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'MKT', CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Human Resources', 'HR', CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'SLS', CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Finance', 'FIN', CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15');
INSERT INTO employees VALUES (2, 'Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22');
INSERT INTO employees VALUES (3, 'Charlie', 'Davis', 'charlie@company.com', 2, '2019-11-05');
INSERT INTO employees VALUES (4, 'Diana', 'Evans', 'diana@company.com', 3, '2022-07-12');
INSERT INTO employees VALUES (5, 'Edward', 'Foster', 'edward@company.com', 2, '2023-01-09');

INSERT INTO employee_profiles VALUES (1, 1, 'Senior Backend Dev', ARRAY['Java', 'SQL', 'Python'], 120000, 4.8);
INSERT INTO employee_profiles VALUES (2, 2, 'Frontend Specialist', ARRAY['JS', 'React', 'CSS'], 110000, 4.5);
INSERT INTO employee_profiles VALUES (3, 3, 'Content Strategist', ARRAY['Copywriting', 'SEO'], 95000, 4.2);
INSERT INTO employee_profiles VALUES (4, 4, 'Recruitment Specialist', ARRAY['Interviewing', 'HR Law'], 85000, 4.9);
INSERT INTO employee_profiles VALUES (5, 5, 'Marketing Analyst', ARRAY['Data Analysis', 'Tableau'], 92000, 4.3);

INSERT INTO projects VALUES (1, 'Cloud Migration', 500000.00, '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects VALUES (2, 'Global Launch', 250000.00, '2023-06-01', '2024-06-01', 'Planning');
INSERT INTO projects VALUES (3, 'HR Portal Update', 75000.00, '2023-08-01', '2023-11-01', 'Active');

INSERT INTO project_members VALUES (1, 1, 1, 'Lead Architect');
INSERT INTO project_members VALUES (2, 1, 2, 'Senior Developer');
INSERT INTO project_members VALUES (3, 2, 3, 'Manager');
INSERT INTO project_members VALUES (4, 3, 4, 'Coordinator');
INSERT INTO project_members VALUES (5, 2, 5, 'Analyst');

INSERT INTO project_tasks VALUES (1, 1, 1, 'Database Schema Refactoring', 1, '2023-09-01 17:00:00');
INSERT INTO project_tasks VALUES (2, 1, 2, 'Frontend Component Refactoring', 2, '2023-09-15 17:00:00');
INSERT INTO project_tasks VALUES (3, 2, 3, 'Market Research Presentation', 1, '2023-10-01 17:00:00');
INSERT INTO project_tasks VALUES (4, 3, 4, 'Drafting Job Postings', 3, '2023-09-20 17:00:00');
INSERT INTO project_tasks VALUES (5, 2, 5, 'Data Pipeline Optimization', 2, '2023-10-15 17:00:00');
INSERT INTO project_tasks VALUES (6, 1, 1, 'Cloud Infrastructure setup', 1, '2023-11-01 17:00:00');
INSERT INTO project_tasks VALUES (7, 1, 2, 'Security Audit', 2, '2023-11-15 17:00:00');
INSERT INTO project_tasks VALUES (8, 2, 3, 'Vendor Selection', 3, '2023-12-01 17:00:00');
INSERT INTO project_tasks VALUES (9, 3, 4, 'Employee Survey', 2, '2023-10-05 17:00:00');
INSERT INTO project_tasks VALUES (10, 2, 5, 'Budget Review', 1, '2023-11-20 17:00:00');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_profiles ADD COLUMN office_location VARCHAR(100);

UPDATE employees SET active = TRUE WHERE emp_id > 0;
UPDATE projects SET priority_level = 1 WHERE status = 'Active';
UPDATE departments SET budget_limit = 1000000.00 WHERE dept_id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id <= 10;
UPDATE employee_profiles SET office_location = 'New York' WHERE profile_id > 0;

ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(60);
ALTER TABLE projects ALTER COLUMN title SET DATA TYPE VARCHAR(250);
ALTER TABLE project_members ALTER COLUMN role SET DATA TYPE VARCHAR(60);
ALTER TABLE project_tasks ALTER COLUMN description SET DATA TYPE VARCHAR(500);
ALTER TABLE employee_profiles ALTER COLUMN office_location SET DATA TYPE VARCHAR(150);