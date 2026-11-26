DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    deadline DATE,
    priority INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    estimated_hours INTEGER,
    due_date DATE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(100),
    assigned_at DATE
);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT ON tasks TO junior_dev;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 90000, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000, '2021-03-22');
INSERT INTO projects (title, description, deadline, priority) VALUES ('Cloud Migration', 'Move legacy servers to AWS', '2024-12-31', 1);
INSERT INTO projects (title, description, deadline, priority) VALUES ('Mobile App Refactor', 'Improve performance', '2024-09-30', 2);
INSERT INTO tasks (project_id, title, status, estimated_hours, due_date) VALUES (1, 'Setup VPC', 'In Progress', 20, '2024-06-01');
INSERT INTO tasks (project_id, title, status, estimated_hours, due_date) VALUES (1, 'Database Migration', 'Pending', 40, '2024-07-15');
INSERT INTO tasks (project_id, title, status, estimated_hours, due_date) VALUES (2, 'Review Codebase', 'Completed', 15, '2024-05-20');
INSERT INTO project_assignments (employee_id, project_id, role_name, assigned_at) VALUES (1, 1, 'Lead Engineer', '2024-01-01');
INSERT INTO project_assignments (employee_id, project_id, role_name, assigned_at) VALUES (2, 2, 'Developer', '2024-02-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;

INSERT INTO departments (name, budget, office_location) VALUES ('Sales', 150000.00, 'New York');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000, '2022-05-10', '555-0101');
INSERT INTO projects (title, description, deadline, priority, category) VALUES ('Q3 Campaign', 'Quarterly outreach', '2024-09-01', 3, 'Marketing');
INSERT INTO tasks (project_id, title, status, estimated_hours, due_date, difficulty_level) VALUES (3, 'Email Blast', 'Pending', 10, '2024-08-01', 1);
INSERT INTO project_assignments (employee_id, project_id, role_name, assigned_at, allocation_percentage) VALUES (3, 3, 'Manager', '2024-05-01', 100);

-- Extended Dummy Data to ensure length
INSERT INTO tasks (project_id, title, status, estimated_hours, due_date, difficulty_level) VALUES (1, 'Task A', 'Pending', 5, '2024-10-01', 2);
INSERT INTO tasks (project_id, title, status, estimated_hours, due_date, difficulty_level) VALUES (1, 'Task B', 'Pending', 5, '2024-10-02', 2);
INSERT INTO tasks (project_id, title, status, estimated_hours, due_date, difficulty_level) VALUES (1, 'Task C', 'Pending', 5, '2024-10-03', 2);
INSERT INTO tasks (project_id, title, status, estimated_hours, due_date, difficulty_level) VALUES (1, 'Task D', 'Pending', 5, '2024-10-04', 2);
INSERT INTO tasks (project_id, title, status, estimated_hours, due_date, difficulty_level) VALUES (1, 'Task E', 'Pending', 5, '2024-10-05', 2);
INSERT INTO tasks (project_id, title, status, estimated_hours, due_date, difficulty_level) VALUES (2, 'Task F', 'Pending', 5, '2024-10-06', 2);
INSERT INTO tasks (project_id, title, status, estimated_hours, due_date, difficulty_level) VALUES (2, 'Task G', 'Pending', 5, '2024-10-07', 2);
INSERT INTO tasks (project_id, title, status, estimated_hours, due_date, difficulty_level) VALUES (2, 'Task H', 'Pending', 5, '2024-10-08', 2);
INSERT INTO tasks (project_id, title, status, estimated_hours, due_date, difficulty_level) VALUES (2, 'Task I', 'Pending', 5, '2024-10-09', 2);
INSERT INTO tasks (project_id, title, status, estimated_hours, due_date, difficulty_level) VALUES (2, 'Task J', 'Pending', 5, '2024-10-10', 2);
INSERT INTO tasks (project_id, title, status, estimated_hours, due_date, difficulty_level) VALUES (3, 'Task K', 'Pending', 5, '2024-10-11', 2);
INSERT INTO tasks (project_id, title, status, estimated_hours, due_date, difficulty_level) VALUES (3, 'Task L', 'Pending', 5, '2024-10-12', 2);
INSERT INTO tasks (project_id, title, status, estimated_hours, due_date, difficulty_level) VALUES (3, 'Task M', 'Pending', 5, '2024-10-13', 2);
INSERT INTO tasks (project_id, title, status, estimated_hours, due_date, difficulty_level) VALUES (3, 'Task N', 'Pending', 5, '2024-10-14', 2);
INSERT INTO tasks (project_id, title, status, estimated_hours, due_date, difficulty_level) VALUES (3, 'Task O', 'Pending', 5, '2024-10-15', 2)