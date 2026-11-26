DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_manager BOOLEAN DEFAULT FALSE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER DEFAULT 1,
    description TEXT,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Human Resources', 'Building B', 1000000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'Building C', 2000000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@example.com', '2020-01-15', 85000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Bob', 'Johnson', 'bob@example.com', '2019-03-22', 75000, 1, 'Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Charlie', 'Brown', 'charlie@example.com', '2021-06-10', 60000, 2, 'HR Specialist');

INSERT INTO projects (project_name, start_date, end_date, department_id, priority_level, description, manager_id) VALUES ('Migration Alpha', '2023-01-01', '2023-12-31', 1, 5, 'Database migration project', 1);
INSERT INTO projects (project_name, start_date, end_date, department_id, priority_level, description, manager_id) VALUES ('Cloud Infra', '2023-05-01', '2024-05-01', 1, 4, 'Cloud migration', 1);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Schema Design', 1, '2023-02-01', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Data Validation', 2, '2023-03-01', 30);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'Networking Setup', 2, '2023-06-01', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'planned';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);

UPDATE employees SET phone_number = '555-0101', office_room = '101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102', office_room = '102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103', office_room = '201' WHERE employee_id = 3;

UPDATE projects SET progress_percentage = 50, status = 'in_progress' WHERE project_id = 1;
UPDATE projects SET progress_percentage = 10, status = 'started' WHERE project_id = 2;

UPDATE project_tasks SET priority = 'High' WHERE task_id = 1;
UPDATE project_tasks SET priority = 'Medium' WHERE task_id = 2;
UPDATE project_tasks SET priority = 'Low' WHERE task_id = 3;

ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(employee_id);

UPDATE departments SET manager_id = 1 WHERE department_id = 1;
UPDATE employees SET supervisor_id = 1 WHERE employee_id = 2;
UPDATE employees SET supervisor_id = 1 WHERE employee_id = 3;

ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);

INSERT INTO departments (department_name, location, budget, internal_code) VALUES ('Research', 'Building D', 3000000.00, 'RND-001');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title, phone_number, office_room) VALUES ('Diana', 'Prince', 'diana@example.com', '2022-01-01', 90000, 4, 'Head of Research', '555-9999', '401');

UPDATE departments SET manager_id = 4 WHERE department_id = 4;
UPDATE employees SET supervisor_id = 4 WHERE employee_id = 1;

ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
UPDATE projects SET complexity_score = 10 WHERE project_id = 1;
UPDATE projects SET complexity_score = 8 WHERE project_id = 2;

ALTER TABLE employees ADD COLUMN full_name TEXT;
UPDATE employees SET full_name = first_name || ' ' || last_name;

ALTER TABLE departments ADD COLUMN region VARCHAR(50);
UPDATE departments SET region = 'North America';

ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

-- End of migration script sequence to ensure validity and structure