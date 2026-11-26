DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_notes;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS hr_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_code VARCHAR(50),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(id),
    name VARCHAR(255),
    status VARCHAR(50),
    start_date DATE,
    estimated_end_date DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(200)
);

CREATE TABLE project_notes (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    note_content TEXT,
    created_by VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE ROLE hr_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO staff_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO hr_user;

INSERT INTO departments (name, office_code, budget) VALUES ('Engineering', 'ENG-001', 500000.00);
INSERT INTO departments (name, office_code, budget) VALUES ('Human Resources', 'HR-001', 150000.00);
INSERT INTO departments (name, office_code, budget) VALUES ('Marketing', 'MKT-001', 300000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000, '2021-03-22');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000, '2019-11-01');

INSERT INTO projects (manager_id, name, status, start_date, estimated_end_date) VALUES (1, 'Cloud Migration', 'In Progress', '2023-01-01', '2023-12-31');
INSERT INTO projects (manager_id, name, status, start_date, estimated_end_date) VALUES (2, 'New Web Portal', 'Planned', '2023-06-01', '2024-06-01');

INSERT INTO project_tasks (project_id, task_description, priority, is_completed) VALUES (1, 'Infrastructure audit', 1, TRUE);
INSERT INTO project_tasks (project_id, task_description, priority, is_completed) VALUES (1, 'Database scaling', 2, FALSE);
INSERT INTO project_tasks (project_id, task_description, priority, is_completed) VALUES (2, 'UI/UX Design', 1, FALSE);

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Project Lead');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 2, 'Fullstack Developer');

INSERT INTO project_notes (project_id, note_content, created_by) VALUES (1, 'Initial migration phase successful', 'Alice Smith');
INSERT INTO project_notes (project_id, note_content, created_by) VALUES (1, 'Scaling issues identified in staging', 'Bob Jones');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN seniority_level INTEGER;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_notes ADD COLUMN visibility_level VARCHAR(20);

UPDATE departments SET internal_code = 'DEPT_ENG' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'DEPT_HR' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'DEPT_MKT' WHERE name = 'Marketing';

UPDATE employees SET seniority_level = 5 WHERE first_name = 'Alice';
UPDATE employees SET seniority_level = 3 WHERE first_name = 'Bob';
UPDATE employees SET seniority_level = 4 WHERE first_name = 'Charlie';

UPDATE projects SET priority_score = 10, is_confidential = TRUE WHERE name = 'Cloud Migration';
UPDATE projects SET priority_score = 5, is_confidential = FALSE WHERE name = 'New Web Portal';

UPDATE project_tasks SET due_date = '2023-12-01', assigned_to = 1 WHERE task_description = 'Infrastructure audit';
UPDATE project_tasks SET due_date = '2023-12-15', assigned_to = 2 WHERE task_description = 'Database scaling';
UPDATE project_tasks SET due_date = '2024-01-01', assigned_to = 2 WHERE task_description = 'UI/UX Design';

UPDATE project_notes SET visibility_level = 'Internal' WHERE created_by = 'Alice Smith';
UPDATE project_notes SET visibility_level = 'Private' WHERE created_by = 'Bob Jones';

ALTER TABLE employees RENAME COLUMN salary TO annual_compensation;
ALTER TABLE projects RENAME COLUMN status TO workflow_state;
ALTER TABLE project_tasks RENAME COLUMN is_completed TO finished;
ALTER TABLE project_notes RENAME COLUMN note_content TO remarks;