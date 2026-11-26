DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    name VARCHAR(100),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    title VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_at DATE
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 5000000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 2000000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22', 92000);
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-06-01', 1, 'IN_PROGRESS');
INSERT INTO project_milestones (project_id, name, due_date) VALUES (1, 'Phase 1 Audit', '2023-08-01');
INSERT INTO project_tasks (milestone_id, title, assigned_to, priority, estimated_hours) VALUES (1, 'Network Assessment', 2, 1, 40);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
UPDATE departments SET internal_code = 'ENG01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT01' WHERE name = 'Marketing';
UPDATE employees SET phone_number = '555-0101' WHERE email = 'john.doe@company.com';
UPDATE employees SET phone_number = '555-0102' WHERE email = 'jane.smith@company.com';
UPDATE projects SET priority_level = 1, budget_estimate = 50000.00 WHERE title = 'Cloud Migration';
UPDATE project_milestones SET complexity_score = 5 WHERE name = 'Phase 1 Audit';
UPDATE project_tasks SET status = 'OPEN' WHERE title = 'Network Assessment';
UPDATE project_assignments SET is_primary = TRUE WHERE role = 'Lead';
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Sales', 'Building C', 3000000, 'SAL01');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('HR', 'Building D', 1000000, 'HR01');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number) VALUES ('Alice', 'Brown', 'alice.brown@company.com', 3, '2022-05-10', 70000, '555-0103');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number) VALUES ('Bob', 'Wilson', 'bob.wilson@company.com', 4, '2022-06-15', 65000, '555-0104');
INSERT INTO projects (title, description, start_date, manager_id, status, priority_level, budget_estimate) VALUES ('Market Research', 'Global trends analysis', '2023-09-01', 2, 'PLANNED', 2, 25000.00);
INSERT INTO project_milestones (project_id, name, due_date, complexity_score) VALUES (2, 'Data Collection', '2023-10-01', 3);
INSERT INTO project_tasks (milestone_id, title, assigned_to, priority, estimated_hours, status) VALUES (2, 'Survey Distribution', 3, 2, 20, 'TODO');
INSERT INTO project_assignments (project_id, emp_id, role, joined_at, is_primary) VALUES (2, 3, 'Analyst', '2023-09-01', TRUE);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(15, 2);
ALTER TABLE project_tasks ALTER COLUMN estimated_hours TYPE NUMERIC(10, 2);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'TODO';
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_tasks_milestone ON project_tasks(milestone_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_milestones_project ON project_milestones(project_id);
CREATE INDEX idx_assignments_emp ON project_assignments(emp_id);
CREATE INDEX idx_assignments_proj ON project_assignments(project_id);
CREATE INDEX idx_emp_email ON employees(email);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN active BOOLEAN DEFAULT TRUE;
UPDATE departments SET active = TRUE;
UPDATE projects SET active = TRUE;
UPDATE project_milestones SET active = TRUE;
UPDATE project_tasks SET active = TRUE;
UPDATE project_assignments SET active = TRUE;