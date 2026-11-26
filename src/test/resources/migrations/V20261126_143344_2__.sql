DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    assigned_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(status) ON tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'HR', 'San Francisco', 200000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'Sales', 'Chicago', 300000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Marketing', 'Austin', 250000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Support', 'Seattle', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-10', 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-15', 105000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (3, 'Alice', 'Johnson', 'alice.j@corp.com', 2, '2019-05-20', 80000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (4, 'Bob', 'Brown', 'bob.brown@corp.com', 3, '2022-07-01', 75000);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (1, 'Apollo', '2023-01-01', '2023-12-31', 1, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (2, 'Zeus', '2023-02-01', '2024-02-01', 2, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (3, 'Atlas', '2023-03-01', '2023-09-01', 3, 1);

INSERT INTO tasks (task_id, project_id, title, description, status, estimated_hours) VALUES (1, 1, 'Setup DB', 'Initialize postgres', 'Done', 10);
INSERT INTO tasks (task_id, project_id, title, description, status, estimated_hours) VALUES (2, 1, 'Design API', 'Define routes', 'In Progress', 20);
INSERT INTO tasks (task_id, project_id, title, description, status, estimated_hours) VALUES (3, 2, 'Auth Module', 'Implement JWT', 'Todo', 40);

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, assigned_date) VALUES (1, 1, 1, 'Backend Dev', '2023-01-05');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, assigned_date) VALUES (2, 2, 1, 'Lead Architect', '2023-01-05');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, assigned_date) VALUES (3, 1, 2, 'Fullstack Dev', '2023-02-05');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity INTEGER;
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocked_by_id INTEGER;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN complexity_points INTEGER;
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(100)
);

CREATE TABLE skill_matrix (
    skill_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    skill_name VARCHAR(100),
    proficiency_level INTEGER
);

CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    name VARCHAR(100),
    email VARCHAR(255)
);

INSERT INTO audit_logs (table_name, action_type, actor_name) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, actor_name) VALUES ('projects', 'UPDATE', 'manager_user');
INSERT INTO audit_logs (table_name, action_type, actor_name) VALUES ('tasks', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, actor_name) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, actor_name) VALUES ('employees', 'UPDATE', 'manager_user');