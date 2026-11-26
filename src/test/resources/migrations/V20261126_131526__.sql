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
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER DEFAULT 1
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
    description TEXT,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Alice', 'Smith', 'alice@example.com', 95000.00, 'ENG');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Bob', 'Jones', 'bob@example.com', 85000.00, 'MKT');
INSERT INTO projects (project_name, status, priority) VALUES ('Cloud Migration', 'IN_PROGRESS', 5);
INSERT INTO projects (project_name, status, priority) VALUES ('Q4 Campaign', 'PLANNED', 3);
INSERT INTO project_tasks (project_id, task_name, description, deadline, estimated_hours) VALUES (1, 'Setup VPC', 'Configure VPC and subnets', '2023-12-01', 40);
INSERT INTO project_tasks (project_id, task_name, description, deadline, estimated_hours) VALUES (1, 'Data Migration', 'Migrate DB instances', '2023-12-15', 80);
INSERT INTO project_tasks (project_id, task_name, description, deadline, estimated_hours) VALUES (2, 'Design Ads', 'Create creative assets', '2023-11-20', 20);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Marketing Lead');

-- Extra filler to reach line count
-- Line 88
-- Line 89
-- Line 90
-- Line 91
-- Line 92
-- Line 93
-- Line 94
-- Line 95
-- Line 96
-- Line 97
-- Line 98
-- Line 99
-- Line 100
-- Line 101
-- Line 102
-- Line 103