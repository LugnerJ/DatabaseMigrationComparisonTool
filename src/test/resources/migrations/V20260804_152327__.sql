DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    budget_limit INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;

INSERT INTO departments (department_name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (department_name, budget, location) VALUES ('Human Resources', 150000.00, 'Chicago');
INSERT INTO departments (department_name, budget, location) VALUES ('Sales', 300000.00, 'San Francisco');
INSERT INTO departments (department_name, budget, location) VALUES ('Marketing', 250000.00, 'Austin');
INSERT INTO departments (department_name, budget, location) VALUES ('Operations', 400000.00, 'Seattle');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 88000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-10', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2022-05-01', 110000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Evan', 'Wright', 'evan@company.com', 3, '2023-01-10', 92000);

INSERT INTO projects (project_name, start_date, end_date, manager_id, priority, budget_limit) VALUES ('Alpha', '2023-06-01', '2023-12-31', 1, 1, 50000);
INSERT INTO projects (project_name, start_date, end_date, manager_id, priority, budget_limit) VALUES ('Beta', '2023-07-01', '2024-06-30', 2, 2, 75000);
INSERT INTO projects (project_name, start_date, end_date, manager_id, priority, budget_limit) VALUES ('Gamma', '2023-08-01', '2023-11-15', 4, 1, 100000);

INSERT INTO tasks (project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (1, 'Design DB', 1, '2023-07-15', TRUE, 40);
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (1, 'Develop API', 2, '2023-09-01', FALSE, 120);
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (2, 'Market Research', 4, '2023-08-15', TRUE, 20);
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (3, 'Client Meeting', 5, '2023-09-10', FALSE, 10);

INSERT INTO task_comments (task_id, employee_id, content) VALUES (1, 2, 'Initial schema looks good');
INSERT INTO task_comments (task_id, employee_id, content) VALUES (2, 1, 'API progress is 50%');
INSERT INTO task_comments (task_id, employee_id, content) VALUES (3, 4, 'Market trends are positive');

INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (1, 1, 'Lead Architect', 200);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (1, 2, 'Backend Dev', 300);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (2, 4, 'Account Manager', 150);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (3, 5, 'Sales Rep', 100);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN active_project_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planning';
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN effort_variance INTEGER;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_employee_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;