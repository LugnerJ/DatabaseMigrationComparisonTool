DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, tasks, task_comments, project_assignments TO manager_role;
GRANT SELECT ON departments, employees, projects, tasks, task_comments, project_assignments TO employee_role;
GRANT manager_role TO alice_user;
GRANT employee_role TO bob_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'London');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2023-01-15', 95000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2023-02-20', 80000, 'Manager');
INSERT INTO projects (name, start_date, end_date, department_id, status) VALUES ('Migration Alpha', '2024-01-01', '2024-12-31', 1, 'In Progress');
INSERT INTO projects (name, start_date, end_date, department_id, status) VALUES ('Campaign X', '2024-03-01', '2024-09-01', 2, 'Planning');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Schema Design', 'Create the initial database schema', 1, '2024-04-01 12:00:00');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Data Import', 'Perform bulk data import', 2, '2024-05-01 12:00:00');
INSERT INTO task_comments (task_id, employee_id, content) VALUES (1, 1, 'Initial schema looks good');
INSERT INTO task_comments (task_id, employee_id, content) VALUES (1, 1, 'Need to add indexes');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 2, 'Coordinator');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
INSERT INTO departments (name, budget, location, internal_code) VALUES ('HR', 100000, 'New York', 'HR-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 300000, 'Chicago', 'SL-01');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, middle_name) VALUES (1, 'Alice', 'Wonder', 'alice@example.com', '2022-05-10', 92000, 'Lead Dev', 'May');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, middle_name) VALUES (2, 'Bob', 'Builder', 'bob@example.com', '2022-06-15', 78000, 'Marketing Lead', 'James');
UPDATE projects SET budget_limit = 100000 WHERE project_id = 1;
UPDATE projects SET budget_limit = 50000 WHERE project_id = 2;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 2;
INSERT INTO projects (name, start_date, end_date, department_id, status, budget_limit) VALUES ('Internal Portal', '2024-06-01', '2024-12-01', 1, 'Planning', 200000);
INSERT INTO tasks (project_id, title, description, priority, due_date, estimated_hours) VALUES (3, 'Setup Repo', 'Initialize git repository', 3, '2024-06-15 09:00:00', 5);
INSERT INTO project_assignments (project_id, employee_id, role_name, active_status) VALUES (3, 3, 'Developer', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_name, active_status) VALUES (3, 4, 'Consultant', TRUE);
INSERT INTO task_comments (task_id, employee_id, content, is_flagged) VALUES (3, 3, 'Repository created successfully', FALSE);
INSERT INTO task_comments (task_id, employee_id, content, is_flagged) VALUES (3, 4, 'Ready to push code', FALSE);
ALTER TABLE employees RENAME COLUMN middle_name TO legal_name;
ALTER TABLE tasks RENAME COLUMN estimated_hours TO time_budget;
ALTER TABLE departments RENAME TO company_units;
ALTER TABLE company_units RENAME COLUMN name TO unit_name;
ALTER TABLE project_assignments ADD COLUMN workload_percent INTEGER;
ALTER TABLE company_units ALTER COLUMN unit_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET DEFAULT nextval('project_assignments_assignment_id_seq');