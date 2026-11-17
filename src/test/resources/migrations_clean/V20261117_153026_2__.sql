DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS profiles;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE TABLE profiles (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    bio TEXT,
    birth_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_code VARCHAR(10) NOT NULL UNIQUE,
    dept_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    profile_id INTEGER REFERENCES profiles(id),
    department_id INTEGER REFERENCES departments(id),
    full_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    start_date DATE,
    end_date DATE,
    status TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_assigned TEXT,
    joined_at DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_user_alpha;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_user_beta;

INSERT INTO profiles (username, bio, birth_date) VALUES ('jdoe', 'Senior Developer', '1990-01-01');
INSERT INTO profiles (username, bio, birth_date) VALUES ('asmith', 'Project Manager', '1985-05-15');
INSERT INTO profiles (username, bio, birth_date) VALUES ('bwayne', 'Data Analyst', '1992-08-20');
INSERT INTO profiles (username, bio, birth_date) VALUES ('ckent', 'UX Designer', '1991-03-12');
INSERT INTO profiles (username, bio, birth_date) VALUES ('dprince', 'QA Lead', '1988-11-30');

INSERT INTO departments (dept_code, dept_name, budget, location) VALUES ('ENG', 'Engineering', 500000.00, 'Floor 1');
INSERT INTO departments (dept_code, dept_name, budget, location) VALUES ('HR', 'Human Resources', 100000.00, 'Floor 2');
INSERT INTO departments (dept_code, dept_name, budget, location) VALUES ('MKT', 'Marketing', 250000.00, 'Floor 3');

INSERT INTO employees (profile_id, department_id, full_name, email, hire_date, salary, job_title) VALUES (1, 1, 'John Doe', 'jdoe@corp.com', '2020-01-01', 90000, 'Senior Developer');
INSERT INTO employees (profile_id, department_id, full_name, email, hire_date, salary, job_title) VALUES (2, 2, 'Alice Smith', 'asmith@corp.com', '2019-06-15', 85000, 'Manager');
INSERT INTO employees (profile_id, department_id, full_name, email, hire_date, salary, job_title) VALUES (3, 1, 'Bruce Wayne', 'bwayne@corp.com', '2021-02-10', 95000, 'Data Analyst');
INSERT INTO employees (profile_id, department_id, full_name, email, hire_date, salary, job_title) VALUES (4, 3, 'Clark Kent', 'ckent@corp.com', '2022-04-05', 75000, 'UX Designer');
INSERT INTO employees (profile_id, department_id, full_name, email, hire_date, salary, job_title) VALUES (5, 1, 'Diana Prince', 'dprince@corp.com', '2020-11-20', 88000, 'QA Lead');

INSERT INTO projects (project_name, department_id, start_date, end_date, status) VALUES ('Migration Alpha', 1, '2023-01-01', '2023-12-31', 'IN_PROGRESS');
INSERT INTO projects (project_name, department_id, start_date, end_date, status) VALUES ('Redesign Beta', 3, '2023-03-01', '2023-09-01', 'PLANNING');
INSERT INTO projects (project_name, department_id, start_date, end_date, status) VALUES ('Security Audit', 1, '2023-05-01', '2023-06-01', 'COMPLETED');

INSERT INTO project_members (project_id, employee_id, role_assigned, joined_at) VALUES (1, 1, 'Lead', '2023-01-05');
INSERT INTO project_members (project_id, employee_id, role_assigned, joined_at) VALUES (1, 3, 'Backend', '2023-01-05');
INSERT INTO project_members (project_id, employee_id, role_assigned, joined_at) VALUES (2, 4, 'Designer', '2023-03-10');
INSERT INTO project_members (project_id, employee_id, role_assigned, joined_at) VALUES (3, 5, 'Auditor', '2023-05-01');

INSERT INTO project_tasks (project_id, task_description, priority, completed, estimated_hours) VALUES (1, 'Schema Design', 1, TRUE, 40);
INSERT INTO project_tasks (project_id, task_description, priority, completed, estimated_hours) VALUES (1, 'Data Migration', 2, FALSE, 80);
INSERT INTO project_tasks (project_id, task_description, priority, completed, estimated_hours) VALUES (2, 'Wireframes', 1, FALSE, 20);
INSERT INTO project_tasks (project_id, task_description, priority, completed, estimated_hours) VALUES (2, 'User Testing', 3, FALSE, 30);
INSERT INTO project_tasks (project_id, task_description, priority, completed, estimated_hours) VALUES (3, 'Log Analysis', 1, TRUE, 10);
INSERT INTO project_tasks (project_id, task_description, priority, completed, estimated_hours) VALUES (3, 'Report Gen', 2, TRUE, 5);

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN internal_mail_box VARCHAR(5);
ALTER TABLE profiles ADD COLUMN last_login TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_worked INTEGER;
ALTER TABLE profiles ADD COLUMN avatar_url TEXT;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET budget_estimate = 50000.00 WHERE id = 1;
UPDATE projects SET budget_estimate = 20000.00 WHERE id = 2;
UPDATE projects SET budget_estimate = 10000.00 WHERE id = 3;

UPDATE departments SET internal_mail_box = 'M-01' WHERE dept_code = 'ENG';
UPDATE departments SET internal_mail_box = 'M-02' WHERE dept_code = 'HR';
UPDATE departments SET internal_mail_box = 'M-03' WHERE dept_code = 'MKT';

UPDATE project_tasks SET due_date = '2023-12-31' WHERE id = 2;
UPDATE project_tasks SET due_date = '2023-09-01' WHERE id = 4;

UPDATE employees SET supervisor_id = 2 WHERE id = 1;
UPDATE employees SET supervisor_id = 2 WHERE id = 3;
UPDATE employees SET supervisor_id = 2 WHERE id = 5;

UPDATE projects SET priority_level = 1 WHERE id = 1;
UPDATE projects SET priority_level = 2 WHERE id = 2;
UPDATE projects SET priority_level = 3 WHERE id = 3;

UPDATE departments SET is_remote = TRUE WHERE dept_code = 'MKT';
UPDATE project_members SET hours_worked = 120 WHERE id = 1;
UPDATE project_members SET hours_worked = 100 WHERE id = 2;

UPDATE profiles SET avatar_url = 'http://cdn.link/user1.png' WHERE id = 1;
UPDATE profiles SET avatar_url = 'http://cdn.link/user2.png' WHERE id = 2;
UPDATE profiles SET avatar_url = 'http://cdn.link/user3.png' WHERE id = 3;
UPDATE profiles SET avatar_url = 'http://cdn.link/user4.png' WHERE id = 4;
UPDATE profiles SET avatar_url = 'http://cdn.link/user5.png' WHERE id = 5;