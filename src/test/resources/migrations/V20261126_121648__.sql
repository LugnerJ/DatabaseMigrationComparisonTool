DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INTEGER,
    office_phone TEXT,
    emergency_contact TEXT,
    notes TEXT
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    total_budget NUMERIC(15, 2),
    project_type TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name TEXT NOT NULL,
    due_date DATE,
    priority TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_description TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE(actual_hours) ON project_tasks TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Operations', 'Building E', 400000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, '2019-03-22', 92000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Bob', 'Brown', 'bbrown@corp.com', 2, '2021-06-10', 65000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Alice', 'White', 'awhite@corp.com', 2, '2022-09-05', 70000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Charlie', 'Black', 'cblack@corp.com', 3, '2018-11-30', 55000.00);

INSERT INTO projects (proj_name, start_date, status, priority, manager_id, total_budget) VALUES ('Apollo', '2023-01-01', 'Active', 1, 1, 100000.00);
INSERT INTO projects (proj_name, start_date, status, priority, manager_id, total_budget) VALUES ('Zeus', '2023-02-01', 'Active', 2, 2, 80000.00);
INSERT INTO projects (proj_name, start_date, status, priority, manager_id, total_budget) VALUES ('Poseidon', '2023-03-01', 'Planning', 3, 1, 120000.00);
INSERT INTO projects (proj_name, start_date, status, priority, manager_id, total_budget) VALUES ('Hermes', '2023-04-01', 'Planning', 4, 3, 50000.00);
INSERT INTO projects (proj_name, start_date, status, priority, manager_id, total_budget) VALUES ('Ares', '2023-05-01', 'Completed', 5, 2, 90000.00);

INSERT INTO project_tasks (proj_id, task_name, due_date, priority, assigned_to, estimated_hours) VALUES (1, 'Design DB', '2023-01-15', 'High', 1, 40);
INSERT INTO project_tasks (proj_id, task_name, due_date, priority, assigned_to, estimated_hours) VALUES (1, 'Implement API', '2023-01-30', 'High', 2, 60);
INSERT INTO project_tasks (proj_id, task_name, due_date, priority, assigned_to, estimated_hours) VALUES (2, 'Campaign Plan', '2023-02-15', 'Medium', 3, 20);
INSERT INTO project_tasks (proj_id, task_name, due_date, priority, assigned_to, estimated_hours) VALUES (2, 'Social Media Setup', '2023-02-28', 'Low', 4, 15);
INSERT INTO project_tasks (proj_id, task_name, due_date, priority, assigned_to, estimated_hours) VALUES (3, 'Security Audit', '2023-03-15', 'High', 1, 30);

INSERT INTO project_assignments (proj_id, emp_id, role_description, is_lead) VALUES (1, 1, 'Tech Lead', TRUE);
INSERT INTO project_assignments (proj_id, emp_id, role_description, is_lead) VALUES (1, 2, 'Backend Dev', FALSE);
INSERT INTO project_assignments (proj_id, emp_id, role_description, is_lead) VALUES (2, 3, 'Campaign Manager', TRUE);
INSERT INTO project_assignments (proj_id, emp_id, role_description, is_lead) VALUES (2, 4, 'Content Specialist', FALSE);
INSERT INTO project_assignments (proj_id, emp_id, role_description, is_lead) VALUES (3, 1, 'Architect', TRUE);

ALTER TABLE employees ADD COLUMN seniority_level TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN status TEXT;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;

UPDATE employees SET seniority_level = 'Senior' WHERE salary > 80000;
UPDATE employees SET seniority_level = 'Mid' WHERE salary <= 80000 AND salary > 60000;
UPDATE employees SET seniority_level = 'Junior' WHERE salary <= 60000;

UPDATE projects SET progress_percentage = 0 WHERE status = 'Planning';
UPDATE projects SET progress_percentage = 50 WHERE status = 'Active';
UPDATE projects SET progress_percentage = 100 WHERE status = 'Completed';

UPDATE project_tasks SET status = 'Pending' WHERE status IS NULL;
UPDATE project_tasks SET status = 'In Progress' WHERE due_date < '2023-04-01';
UPDATE project_tasks SET status = 'Completed' WHERE due_date < '2023-02-01';

UPDATE project_assignments SET efficiency_rating = 5 WHERE emp_id = 1;
UPDATE project_assignments SET efficiency_rating = 4 WHERE emp_id = 2;
UPDATE project_assignments SET efficiency_rating = 3 WHERE emp_id = 3;
UPDATE project_assignments SET efficiency_rating = 5 WHERE emp_id = 4;
UPDATE project_assignments SET efficiency_rating = 4 WHERE emp_id = 5;

ALTER TABLE employees ALTER COLUMN notes SET DEFAULT 'No notes available';
ALTER TABLE projects ALTER COLUMN project_type SET DEFAULT 'Internal';
ALTER TABLE project_tasks ALTER COLUMN task_description SET DEFAULT 'No description';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Office';
ALTER TABLE project_assignments ALTER COLUMN is_lead SET DEFAULT FALSE;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(proj_id);
CREATE INDEX idx_task_emp ON project_tasks(assigned_to);
CREATE INDEX idx_assign_emp ON project_assignments(emp_id);

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_proj_name ON projects(proj_name);
CREATE INDEX idx_task_name ON project_tasks(task_name);
CREATE INDEX idx_assign_proj ON project_assignments(proj_id);

ALTER TABLE employees ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN proj_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_date SET DEFAULT CURRENT_DATE;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT USAGE ON SCHEMA public TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO developer_role;