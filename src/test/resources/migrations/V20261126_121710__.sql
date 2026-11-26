DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INT REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INT REFERENCES departments(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INT,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Alice', 'Smith', 'alice@example.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Bob', 'Jones', 'bob@example.com', '2021-03-22', 2);
INSERT INTO projects (title, start_date, end_date, status, department_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'active', 1);
INSERT INTO projects (title, start_date, end_date, status, department_id) VALUES ('Q3 Campaign', '2023-07-01', '2023-09-30', 'planned', 2);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Strategist');
INSERT INTO project_tasks (project_id, task_name, priority, completed) VALUES (1, 'Setup AWS', 1, TRUE);
INSERT INTO project_tasks (project_id, task_name, priority, completed) VALUES (1, 'Database Migration', 1, FALSE);
INSERT INTO project_tasks (project_id, task_name, priority, completed) VALUES (2, 'Social Media Blast', 2, FALSE);

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_members ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_members ADD COLUMN availability_percentage INT;

INSERT INTO departments (name, budget, office_location, head_of_department) VALUES ('Human Resources', 100000.00, 'Floor 2', 'Sarah Connor');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, active_status, job_title) VALUES ('Charlie', 'Brown', 'charlie@example.com', '2022-05-10', 3, TRUE, 'Recruiter');
INSERT INTO projects (title, start_date, end_date, status, department_id, priority_level, project_description) VALUES ('Internal Training', '2024-01-01', '2024-06-01', 'pending', 3, 3, 'Training for all new hires');
INSERT INTO project_tasks (project_id, task_name, priority, completed, estimated_hours, due_date) VALUES (3, 'Review Curriculum', 2, FALSE, 40, '2024-02-01');
INSERT INTO project_tasks (project_id, task_name, priority, completed, estimated_hours, due_date) VALUES (3, 'Book Venue', 3, FALSE, 10, '2024-01-15');

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN priority SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN budget SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN employee_id SET NOT NULL;

INSERT INTO project_members (project_id, employee_id, role, availability_percentage) VALUES (3, 3, 'Trainer', 100);

UPDATE employees SET job_title = 'Senior Developer' WHERE first_name = 'Alice';
UPDATE employees SET job_title = 'Marketing Specialist' WHERE first_name = 'Bob';
UPDATE departments SET office_location = 'Floor 1' WHERE name = 'Engineering';
UPDATE departments SET office_location = 'Floor 3' WHERE name = 'Marketing';
UPDATE projects SET project_description = 'Migration to Kubernetes' WHERE title = 'Cloud Migration';
UPDATE projects SET project_description = 'Summer branding campaign' WHERE title = 'Q3 Campaign';
UPDATE project_tasks SET estimated_hours = 120 WHERE task_name = 'Database Migration';
UPDATE project_tasks SET estimated_hours = 50 WHERE task_name = 'Setup AWS';
UPDATE project_tasks SET estimated_hours = 80 WHERE task_name = 'Social Media Blast';