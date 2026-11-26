DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS api_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(id),
    budget_allocated INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assignee_id INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    complexity_level INTEGER,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER api_user WITH PASSWORD 'iAmAHighlySecure!Password!';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 150000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 300000, 'Building E');

INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date, status) VALUES ('Alice', 'Smith', 'alice.s@corp.com', 1, 95000, '2020-01-15', 'active');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date, status) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', 1, 85000, '2021-03-22', 'active');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date, status) VALUES ('Charlie', 'Brown', 'charlie.b@corp.com', 2, 70000, '2019-11-05', 'active');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date, status) VALUES ('Diana', 'Prince', 'diana.p@corp.com', 3, 75000, '2022-06-10', 'active');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date, status) VALUES ('Edward', 'Norton', 'edward.n@corp.com', 1, 92000, '2018-08-30', 'active');

INSERT INTO projects (title, description, deadline, priority, manager_id, budget_allocated, is_active) VALUES ('Cloud Migration', 'Moving infra to AWS', '2025-12-31', 1, 1, 50000, TRUE);
INSERT INTO projects (title, description, deadline, priority, manager_id, budget_allocated, is_active) VALUES ('Mobile App', 'Customer facing application', '2025-06-01', 2, 5, 30000, TRUE);
INSERT INTO projects (title, description, deadline, priority, manager_id, budget_allocated, is_active) VALUES ('Database Refactor', 'Optimizing query performance', '2024-10-15', 3, 1, 20000, TRUE);

INSERT INTO project_tasks (project_id, task_name, assignee_id, due_date, complexity_level, estimated_hours, is_completed) VALUES (1, 'Initial Analysis', 1, '2024-05-01', 5, 20, TRUE);
INSERT INTO project_tasks (project_id, task_name, assignee_id, due_date, complexity_level, estimated_hours, is_completed) VALUES (1, 'VPC Setup', 2, '2024-06-01', 8, 40, FALSE);
INSERT INTO project_tasks (project_id, task_name, assignee_id, due_date, complexity_level, estimated_hours, is_completed) VALUES (2, 'Design UI', 3, '2024-07-01', 7, 30, FALSE);
INSERT INTO project_tasks (project_id, task_name, assignee_id, due_date, complexity_level, estimated_hours, is_completed) VALUES (3, 'Index Optimization', 5, '2024-08-01', 9, 50, FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET progress_percentage = 25 WHERE id = 1;
UPDATE projects SET progress_percentage = 10 WHERE id = 2;
UPDATE projects SET progress_percentage = 50 WHERE id = 3;

UPDATE project_tasks SET priority_label = 'HIGH' WHERE complexity_level > 7;
UPDATE project_tasks SET priority_label = 'MEDIUM' WHERE complexity_level BETWEEN 4 AND 7;
UPDATE project_tasks SET priority_label = 'LOW' WHERE complexity_level < 4;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_tasks_proj ON project_tasks(project_id);
CREATE INDEX idx_tasks_assignee ON project_tasks(assignee_id);
CREATE INDEX idx_emp_email ON employees(email);

ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

COMMENT ON TABLE employees IS 'Table storing core company personnel records';
COMMENT ON TABLE projects IS 'Tracking information for all ongoing company initiatives';
COMMENT ON TABLE project_tasks IS 'Granular task tracking for project progress';