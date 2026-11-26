DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 95000.00);

INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Cloud Migration', '2024-01-01', '2024-06-01', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Q1 Campaign', '2024-02-01', '2024-04-01', 2, 'Planned');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority) VALUES (1, 'Setup Servers', 1, '2024-02-15', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority) VALUES (1, 'Database Config', 2, '2024-03-01', 1);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON departments TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE projects SET description = 'Migrating local servers to cloud infrastructure' WHERE project_id = 1;
UPDATE projects SET description = 'Q1 Marketing push for new product' WHERE project_id = 2;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 60 WHERE task_id = 2;

CREATE VIEW active_tasks AS SELECT * FROM project_tasks WHERE completed = FALSE;
CREATE VIEW high_budget_departments AS SELECT * FROM departments WHERE budget > 300000;

ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;

COMMENT ON TABLE employees IS 'Table storing all employee records';
COMMENT ON TABLE projects IS 'Main tracking table for company projects';

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Database Admin');

UPDATE employees SET salary = salary * 1.05 WHERE salary < 90000;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'White', 'bob.white@example.com', 80000.00);

ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;
ALTER TABLE projects RENAME COLUMN priority_level TO importance_score;

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority) VALUES (2, 'Social Media Ads', 3, '2024-03-15', 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority) VALUES (2, 'Email Blast', 4, '2024-03-20', 2);

UPDATE projects SET importance_score = 5 WHERE project_id = 1;
UPDATE projects SET importance_score = 3 WHERE project_id = 2;

ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ALTER COLUMN difficulty_rating SET DEFAULT 1;

UPDATE project_tasks SET difficulty_rating = 2 WHERE task_id = 1;
UPDATE project_tasks SET difficulty_rating = 3 WHERE task_id = 2;

INSERT INTO departments (department_name, location, budget) VALUES ('Human Resources', 'Chicago', 150000.00);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;