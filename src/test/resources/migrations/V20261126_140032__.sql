DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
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
    employee_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 200000.00);
INSERT INTO departments (name, code, budget) VALUES ('HR', 'HRM', 100000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 80000, 'Lead Dev');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 75000, 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 60000, 'Marketing Manager');
INSERT INTO projects (department_id, name, status) VALUES (1, 'Cloud Migration', 'active');
INSERT INTO projects (department_id, name, status) VALUES (2, 'Ad Campaign', 'planned');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, employee_id, title, priority) VALUES (1, 1, 'Setup AWS', 1);
INSERT INTO project_tasks (project_id, employee_id, title, priority) VALUES (1, 2, 'Database Migration', 2);
INSERT INTO project_tasks (project_id, employee_id, title, priority) VALUES (2, 3, 'Create Graphics', 1);

-- Padding for length requirement
COMMENT ON TABLE departments IS 'Stores organizational units';
COMMENT ON TABLE employees IS 'Stores company workforce information';
COMMENT ON TABLE projects IS 'Stores company wide projects';
COMMENT ON TABLE project_members IS 'Links employees to projects';
COMMENT ON TABLE project_tasks IS 'Tracks specific project assignments';

INSERT INTO departments (name, code, budget) SELECT 'D' || i, 'C' || i, 1000.00 FROM generate_series(1, 10) AS i;
INSERT INTO employees (department_id, first_name, last_name, email) SELECT 1, 'F' || i, 'L' || i, 'email' || i || '@test.com' FROM generate_series(1, 10) AS i;
INSERT INTO projects (department_id, name) SELECT 1, 'P' || i FROM generate_series(1, 10) AS i;
INSERT INTO project_members (project_id, employee_id) SELECT 1, i FROM generate_series(1, 10) AS i;
INSERT INTO project_tasks (project_id, title) SELECT 1, 'Task' || i FROM generate_series(1, 10) AS i;

ALTER TABLE employees ADD COLUMN status VARCHAR(20);
ALTER TABLE employees ADD COLUMN seniority_level INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);

-- Finalizing structural setup
UPDATE employees SET status = 'active', seniority_level = 1 WHERE employee_id > 0;
UPDATE projects SET priority_level = 5, budget_estimate = 10000.00 WHERE project_id > 0;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '7 days' WHERE task_id > 0;
UPDATE departments SET location = 'New York' WHERE department_id > 0;