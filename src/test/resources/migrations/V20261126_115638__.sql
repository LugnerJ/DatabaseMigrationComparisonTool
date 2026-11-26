DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS analyst_user;
DROP USER IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(emp_id),
    department_id INTEGER REFERENCES departments(dept_id),
    description TEXT,
    meta_data TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_at DATE,
    assigned_by INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level VARCHAR(20),
    commentary TEXT
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 2000000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, job_title, salary) 
VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 'Developer', 95000);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, job_title, salary) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 1, 'Manager', 120000);

INSERT INTO projects (proj_name, start_date, status, priority, owner_id, department_id) 
VALUES ('Migration Alpha', '2023-06-01', 'In-Progress', 1, 2, 1);

INSERT INTO project_members (proj_id, emp_id, role, joined_at) VALUES (1, 1, 'Lead Dev', '2023-06-05');

INSERT INTO project_tasks (proj_id, title, assigned_to, priority_level) 
VALUES (1, 'Setup DB', 1, 'High');

INSERT INTO project_tasks (proj_id, title, assigned_to, priority_level) 
VALUES (1, 'Security Audit', 2, 'Medium');

INSERT INTO project_tasks (proj_id, title, assigned_to, priority_level) 
VALUES (1, 'Documentation', 1, 'Low');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;

INSERT INTO departments (dept_name, location, budget) SELECT dept_name || '_clone', location, budget * 0.5 FROM departments;
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, job_title, salary) 
SELECT first_name || '_copy', last_name, email || '_x', hire_date, dept_id, job_title, salary FROM employees;

UPDATE employees SET salary = salary * 1.05 WHERE salary < 100000;
UPDATE projects SET status = 'Completed' WHERE status = 'Finished';
UPDATE project_tasks SET actual_hours = 10 WHERE priority_level = 'High' AND actual_hours IS NULL;

INSERT INTO projects (proj_name, status, priority) 
SELECT 'Secondary Project ' || i, 'Planning', 3 FROM generate_series(1, 5) AS i;

INSERT INTO project_tasks (proj_id, title, priority_level) 
SELECT proj_id, 'Generic Task', 'Normal' FROM projects WHERE proj_name LIKE 'Secondary Project%';

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;

INSERT INTO project_tasks (proj_id, title, priority_level) VALUES (1, 'Testing', 'High');
INSERT INTO project_tasks (proj_id, title, priority_level) VALUES (1, 'Refactoring', 'Medium');
INSERT INTO project_tasks (proj_id, title, priority_level) VALUES (1, 'Integration', 'High');
INSERT INTO project_tasks (proj_id, title, priority_level) VALUES (1, 'Deployment', 'Critical');
INSERT INTO project_tasks (proj_id, title, priority_level) VALUES (1, 'Training', 'Low');

UPDATE employees SET supervisor_id = 2 WHERE emp_id = 1;
UPDATE projects SET cost_center = 'CC-100' WHERE proj_name = 'Migration Alpha';
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_name = 'Engineering';

DELETE FROM project_tasks WHERE title = 'Generic Task' AND proj_id > 1;

INSERT INTO project_tasks (proj_id, title, priority_level) 
SELECT proj_id, 'Deep Cleaning', 'Low' FROM projects WHERE status = 'Planning';

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN completed SET DEFAULT FALSE;

SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM departments;
SELECT * FROM project_tasks;
SELECT * FROM project_members;