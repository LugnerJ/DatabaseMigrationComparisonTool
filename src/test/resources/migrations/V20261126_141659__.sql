DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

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
    salary INTEGER,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Chicago', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Austin', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Seattle', 400000.00);

INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', 85000, '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 92000, '2019-05-22', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Bob', 'Johnson', 'bob.johnson@example.com', 60000, '2021-03-10', 2);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Alice', 'Williams', 'alice.williams@example.com', 75000, '2018-11-01', 3);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Charlie', 'Brown', 'charlie.brown@example.com', 55000, '2022-07-19', 4);

INSERT INTO projects (project_name, start_date, end_date, priority, status, department_id) VALUES ('Alpha', '2023-01-01', '2023-12-31', 1, 'In Progress', 1);
INSERT INTO projects (project_name, start_date, end_date, priority, status, department_id) VALUES ('Beta', '2023-02-01', '2024-01-31', 2, 'Planning', 2);
INSERT INTO projects (project_name, start_date, end_date, priority, status, department_id) VALUES ('Gamma', '2023-03-01', '2023-09-30', 3, 'In Progress', 3);
INSERT INTO projects (project_name, start_date, end_date, priority, status, department_id) VALUES ('Delta', '2023-04-01', '2024-03-31', 1, 'Initiated', 1);
INSERT INTO projects (project_name, start_date, end_date, priority, status, department_id) VALUES ('Epsilon', '2023-05-01', '2023-11-30', 2, 'Planning', 4);

INSERT INTO tasks (title, description, due_date, project_id, assigned_to, estimated_hours) VALUES ('DB Schema', 'Design database', '2023-02-15', 1, 1, 40);
INSERT INTO tasks (title, description, due_date, project_id, assigned_to, estimated_hours) VALUES ('API Dev', 'Implement REST API', '2023-03-20', 1, 2, 80);
INSERT INTO tasks (title, description, due_date, project_id, assigned_to, estimated_hours) VALUES ('Market Research', 'Analyze trends', '2023-04-10', 2, 3, 20);
INSERT INTO tasks (title, description, due_date, project_id, assigned_to, estimated_hours) VALUES ('Sales Call', 'Client outreach', '2023-05-05', 3, 4, 10);
INSERT INTO tasks (title, description, due_date, project_id, assigned_to, estimated_hours) VALUES ('Policy Update', 'Review employee manual', '2023-06-01', 5, 5, 15);

INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (1, 1, 'Architect', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (1, 2, 'Developer', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (2, 3, 'Analyst', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (3, 4, 'Representative', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (5, 5, 'HR Specialist', TRUE);