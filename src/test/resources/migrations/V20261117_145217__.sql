DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS report_viewer;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(200),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (full_name, email, salary, dept_id) VALUES ('Alice Smith', 'alice@company.com', 85000, 1);
INSERT INTO employees (full_name, email, salary, dept_id) VALUES ('Bob Jones', 'bob@company.com', 75000, 1);
INSERT INTO employees (full_name, email, salary, dept_id) VALUES ('Charlie Day', 'charlie@company.com', 60000, 2);
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Database Migration', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Marketing Campaign', '2023-02-01', 3, 'Planned');
INSERT INTO project_tasks (project_id, task_description, priority, due_date) VALUES (1, 'Setup Schema', 1, '2023-05-01 10:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, due_date) VALUES (1, 'Migrate Data', 2, '2023-06-01 10:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, due_date) VALUES (2, 'Design Assets', 1, '2023-07-01 12:00:00');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (2, 3, 'Marketing Lead');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(emp_id);

INSERT INTO departments (dept_name, office_location, budget, internal_code) VALUES ('Human Resources', 'Building C', 100000.00, 'HR-001');
INSERT INTO departments (dept_name, office_location, budget, internal_code) VALUES ('Sales', 'Building D', 300000.00, 'SL-001');
INSERT INTO departments (dept_name, office_location, budget, internal_code) VALUES ('Product', 'Building A', 400000.00, 'PD-001');
INSERT INTO employees (full_name, email, salary, dept_id, phone_number) VALUES ('Diana Prince', 'diana@company.com', 90000, 3, '555-0101');
INSERT INTO employees (full_name, email, salary, dept_id, phone_number) VALUES ('Evan Wright', 'evan@company.com', 70000, 4, '555-0102');
INSERT INTO employees (full_name, email, salary, dept_id, phone_number) VALUES ('Fiona Gallagher', 'fiona@company.com', 80000, 5, '555-0103');

UPDATE projects SET priority_level = 5 WHERE project_name = 'Database Migration';
UPDATE projects SET priority_level = 3 WHERE project_name = 'Marketing Campaign';
UPDATE project_tasks SET assigned_to = 1 WHERE task_id = 1;
UPDATE project_tasks SET assigned_to = 2 WHERE task_id = 2;
UPDATE project_tasks SET assigned_to = 3 WHERE task_id = 3;

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;

UPDATE project_tasks SET estimated_hours = 40, actual_hours = 35 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80, actual_hours = 90 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 20, actual_hours = 15 WHERE task_id = 3;

UPDATE employees SET job_title = 'Senior Developer' WHERE emp_id = 1;
UPDATE employees SET job_title = 'Junior Developer' WHERE emp_id = 2;
UPDATE employees SET job_title = 'Marketing Specialist' WHERE emp_id = 3;
UPDATE employees SET job_title = 'HR Manager' WHERE emp_id = 4;
UPDATE employees SET job_title = 'Sales Associate' WHERE emp_id = 5;
UPDATE employees SET job_title = 'Product Manager' WHERE emp_id = 6;

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
UPDATE projects SET budget_estimate = 50000.00, risk_score = 2 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 20000.00, risk_score = 1 WHERE project_id = 2;

ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
UPDATE project_members SET hours_allocated = 100 WHERE member_id = 1;
UPDATE project_members SET hours_allocated = 80 WHERE member_id = 2;
UPDATE project_members SET hours_allocated = 60 WHERE member_id = 3;

ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);

UPDATE employees SET manager_id = 1 WHERE emp_id = 2;
UPDATE employees SET manager_id = 6 WHERE emp_id = 3;
UPDATE employees SET manager_id = 1 WHERE emp_id = 4;
UPDATE employees SET manager_id = 6 WHERE emp_id = 5;

ALTER TABLE projects ADD COLUMN complexity_factor REAL;
UPDATE projects SET complexity_factor = 2.5 WHERE project_id = 1;
UPDATE projects SET complexity_factor = 1.2 WHERE project_id = 2;

ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
UPDATE project_tasks SET milestone_name = 'Alpha' WHERE task_id = 1;
UPDATE project_tasks SET milestone_name = 'Beta' WHERE task_id = 2;
UPDATE project_tasks SET milestone_name = 'Launch' WHERE task_id = 3;