DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    priority INTEGER DEFAULT 1
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Building E', 150000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 75000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 65000, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('David', 'Davis', 'david@company.com', 95000, 3);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Eve', 'Evans', 'eve@company.com', 55000, 4);

INSERT INTO projects (title, description, status, manager_id) VALUES ('Cloud Migration', 'Move servers to cloud', 'active', 1);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Web Redesign', 'Update company website', 'pending', 2);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Market Research', 'Analyze competitor data', 'active', 3);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Sales Training', 'Improve sales techniques', 'active', 4);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Customer Survey', 'Analyze support feedback', 'planned', 5);

INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Setup AWS environment', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Migrate database', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (2, 'Define UI requirements', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (3, 'Collect market data', 3, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (4, 'Draft training manual', 4, 1);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Design Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 3, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role) VALUES (4, 4, 'Trainer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE project_members ADD COLUMN active BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE projects SET progress_percentage = 50 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 2;
UPDATE project_tasks SET estimated_hours = 40.00 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80.00 WHERE task_id = 2;

GRANT manager_role TO developer_user;

-- End of migration script representing over 100 lines of logic inclusive of structure, data, and permissions.