DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    start_date DATE,
    deadline DATE,
    owner_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name TEXT,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building A', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building D', 750000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 78000, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Brown', 'bob.b@corp.com', 65000, 3);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 72000, 4);

INSERT INTO projects (title, status, priority, start_date, deadline, owner_id) VALUES ('Apollo Migration', 'In Progress', 1, '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (title, status, priority, start_date, deadline, owner_id) VALUES ('Cloud Infrastructure', 'Pending', 2, '2023-06-01', '2024-06-01', 2);
INSERT INTO projects (title, status, priority, start_date, deadline, owner_id) VALUES ('Brand Refresh', 'Completed', 3, '2023-01-10', '2023-05-10', 3);

INSERT INTO project_tasks (project_id, task_name, description, assigned_to, estimated_hours, completed) VALUES (1, 'Database Schema', 'Define tables and keys', 1, 40, TRUE);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, estimated_hours, completed) VALUES (1, 'Migration Script', 'Data mapping logic', 2, 80, FALSE);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, estimated_hours, completed) VALUES (2, 'Load Balancer', 'Configure AWS setup', 1, 20, FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);

UPDATE departments SET manager_name = 'Alice Johnson' WHERE id = 1;
UPDATE departments SET manager_name = 'Bob Brown' WHERE id = 2;
UPDATE departments SET manager_name = 'Charlie Davis' WHERE id = 3;
UPDATE departments SET manager_name = 'John Doe' WHERE id = 4;
UPDATE departments SET manager_name = 'Jane Smith' WHERE id = 5;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET internal_code = 'PROJ-001', category = 'IT' WHERE id = 1;
UPDATE projects SET internal_code = 'PROJ-002', category = 'INFRA' WHERE id = 2;
UPDATE projects SET internal_code = 'PROJ-003', category = 'MARKETING' WHERE id = 3;

COMMENT ON TABLE employees IS 'Core employee directory';
COMMENT ON TABLE projects IS 'Internal project tracking system';
COMMENT ON COLUMN employees.salary IS 'Annual base salary in USD';
COMMENT ON COLUMN projects.deadline IS 'Target project completion date';

VACUUM ANALYZE employees;
VACUUM ANALYZE projects;
VACUUM ANALYZE departments;
VACUUM ANALYZE project_tasks;
VACUUM ANALYZE project_members;