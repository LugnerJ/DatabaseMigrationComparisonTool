DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Design', 'Building B', 200000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-01', 80000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-06-15', 85000);
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Cloud Migration', 'Migrate on-prem to cloud', '2023-01-01', '2023-12-31', 'IN_PROGRESS');
INSERT INTO tasks (project_id, title, priority, deadline, assigned_to) VALUES (1, 'Setup VPC', 1, '2023-02-01 17:00:00', 1);
INSERT INTO task_comments (task_id, comment_text, author_id, created_at) VALUES (1, 'VPC configuration started', 2, CURRENT_TIMESTAMP);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET status = 'COMPLETED' WHERE end_date < CURRENT_DATE;
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Bob', 'Builder', 'bob@corp.com', 2, '2022-01-01', 60000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Alice', 'Wonder', 'alice@corp.com', 2, '2022-02-01', 62000);
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('UI Redesign', 'Update company portal', '2023-05-01', '2023-08-01', 'PLANNING');
INSERT INTO tasks (project_id, title, priority, deadline, assigned_to) VALUES (2, 'Draft Mockups', 2, '2023-06-01 17:00:00', 3);
INSERT INTO task_comments (task_id, comment_text, author_id, created_at) VALUES (2, 'Initial review of designs', 4, CURRENT_TIMESTAMP);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Lead Designer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 4, 'UI Specialist');
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
UPDATE projects SET priority_level = 'HIGH' WHERE status = 'IN_PROGRESS';
UPDATE projects SET priority_level = 'LOW' WHERE status = 'PLANNING';
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN task_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN employee_id SET NOT NULL;
INSERT INTO tasks (project_id, title, priority, deadline, assigned_to) VALUES (1, 'Database Tuning', 3, '2023-11-01 09:00:00', 2);
INSERT INTO task_comments (task_id, comment_text, author_id, created_at) VALUES (3, 'Performance metrics looks good', 1, CURRENT_TIMESTAMP);
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(12,2);
UPDATE projects SET budget_limit = 100000.00 WHERE id = 1;
UPDATE projects SET budget_limit = 50000.00 WHERE id = 2;
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@corp.com', 1, '2023-09-01', 75000);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 5, 'Security Engineer');
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
UPDATE employees SET office_building = 'Building A' WHERE dept_id = 1;
UPDATE employees SET office_building = 'Building B' WHERE dept_id = 2;
INSERT INTO tasks (project_id, title, priority, deadline, assigned_to) VALUES (2, 'Typography Selection', 1, '2023-07-01 12:00:00', 4);
INSERT INTO task_comments (task_id, comment_text, author_id, created_at) VALUES (4, 'Sans-serif chosen', 3, CURRENT_TIMESTAMP);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
UPDATE departments SET region = 'North' WHERE id = 1;
UPDATE departments SET region = 'South' WHERE id = 2;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
UPDATE projects SET manager_id = 1 WHERE id = 1;
UPDATE projects SET manager_id = 3 WHERE id = 2;
INSERT INTO task_comments (task_id, comment_text, author_id, created_at) VALUES (3, 'Refactoring SQL queries', 2, CURRENT_TIMESTAMP);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
UPDATE employees SET linkedin_url = 'linkedin.com/in/john' WHERE id = 1;
UPDATE employees SET linkedin_url = 'linkedin.com/in/jane' WHERE id = 2;
UPDATE employees SET linkedin_url = 'linkedin.com/in/bob' WHERE id = 3;
UPDATE employees SET linkedin_url = 'linkedin.com/in/alice' WHERE id = 4;
UPDATE employees SET linkedin_url = 'linkedin.com/in/charlie' WHERE id = 5;
INSERT INTO tasks (project_id, title, priority, deadline, assigned_to) VALUES (1, 'Final Security Audit', 2, '2023-12-01 17:00:00', 5);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
UPDATE projects SET stakeholders = 'IT Board, Security Team' WHERE id = 1;
UPDATE projects SET stakeholders = 'Creative Director, Marketing' WHERE id = 2;
ALTER TABLE employees ADD COLUMN certifications TEXT;
UPDATE employees SET certifications = 'AWS Certified' WHERE id = 1;
UPDATE employees SET certifications = 'PMP, CSM' WHERE id = 2;
UPDATE employees SET certifications = 'Adobe Suite' WHERE id = 3;
UPDATE employees SET certifications = 'Figma Pro' WHERE id = 4;
UPDATE employees SET certifications = 'CompTIA Sec+' WHERE id = 5;
ALTER TABLE tasks ADD COLUMN effort_hours INTEGER;
UPDATE tasks SET effort_hours = 40 WHERE id = 1;
UPDATE tasks SET effort_hours = 20 WHERE id = 2;
UPDATE tasks SET effort_hours = 15 WHERE id = 3;
UPDATE tasks SET effort_hours = 10 WHERE id = 4;
UPDATE tasks SET effort_hours = 25 WHERE id = 5;
ALTER TABLE projects ADD COLUMN cost_code VARCHAR(10);
UPDATE projects SET cost_code = 'PROJ-001' WHERE id = 1;
UPDATE projects SET cost_code = 'PROJ-002' WHERE id = 2;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER REFERENCES employees(id);
UPDATE departments SET head_of_dept_id = 1 WHERE id = 1;
UPDATE departments SET head_of_dept_id = 3 WHERE id = 2;