DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS locations;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS dev_user_02;
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE locations (
    location_id SERIAL PRIMARY KEY,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100),
    country VARCHAR(100) DEFAULT 'USA',
    postal_code VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_id INTEGER REFERENCES locations(location_id),
    manager_id INTEGER,
    budget NUMERIC(15, 2),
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
    job_title VARCHAR(50),
    performance_rating INTEGER DEFAULT 3
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'PLANNING',
    priority_level INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO dev_user_01;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO dev_user_02;
INSERT INTO locations (city, state, country, postal_code) VALUES ('New York', 'NY', 'USA', '10001');
INSERT INTO locations (city, state, country, postal_code) VALUES ('London', 'ENG', 'UK', 'EC1A');
INSERT INTO locations (city, state, country, postal_code) VALUES ('Tokyo', 'JPN', 'JP', '100-0001');
INSERT INTO departments (dept_name, location_id, budget) VALUES ('Engineering', 1, 500000.00);
INSERT INTO departments (dept_name, location_id, budget) VALUES ('Sales', 1, 250000.00);
INSERT INTO departments (dept_name, location_id, budget) VALUES ('Support', 2, 150000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('John', 'Doe', 'j.doe@company.com', '2020-01-15', 1, 95000, 'Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Jane', 'Smith', 'j.smith@company.com', '2019-03-22', 1, 105000, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Bob', 'Johnson', 'b.johnson@company.com', '2021-06-01', 2, 75000, 'Sales Exec');
INSERT INTO projects (project_name, start_date, dept_id, status) VALUES ('Cloud Migration', '2023-01-01', 1, 'IN_PROGRESS');
INSERT INTO projects (project_name, start_date, dept_id, status) VALUES ('Global Expansion', '2023-06-01', 2, 'PLANNING');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 1, 'Backend');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 2, 'Architect');
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, estimated_hours) VALUES (1, 'Refactor Auth', 1, '2023-12-31', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, estimated_hours) VALUES (1, 'Optimize DB', 2, '2023-12-15', 60);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, estimated_hours) VALUES (2, 'Market Research', 3, '2024-03-01', 100);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, estimated_hours) VALUES (2, 'Identify Leads', 3, '2024-04-01', 80);
UPDATE employees SET performance_rating = 5 WHERE salary > 100000;
UPDATE projects SET status = 'COMPLETED' WHERE start_date < '2023-01-01';
UPDATE departments SET is_active = FALSE WHERE budget < 100000;
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Alice', 'Brown', 'a.brown@company.com', '2022-02-10', 3, 60000, 'Agent');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Charlie', 'Davis', 'c.davis@company.com', '2022-05-20', 3, 62000, 'Agent');
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, estimated_hours) VALUES (1, 'Write Tests', 1, '2023-11-01', 20);
UPDATE projects SET priority_level = 3 WHERE project_name = 'Cloud Migration';
UPDATE projects SET priority_level = 2 WHERE project_name = 'Global Expansion';
INSERT INTO locations (city, state, country, postal_code) VALUES ('Berlin', 'DE', 'GER', '10115');
UPDATE employees SET middle_name = 'X' WHERE emp_id = 1;
UPDATE employees SET middle_name = 'Y' WHERE emp_id = 2;
UPDATE employees SET middle_name = 'Z' WHERE emp_id = 3;