DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(15, 2),
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    manager_id INT REFERENCES employees(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT DEFAULT 1,
    estimated_hours FLOAT,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

INSERT INTO departments (name, code, office_location, budget, internal_code) VALUES ('Engineering', 'ENG', 'Building A', 500000.00, 'DEPT-001');
INSERT INTO departments (name, code, office_location, budget, internal_code) VALUES ('Marketing', 'MKT', 'Building B', 250000.00, 'DEPT-002');
INSERT INTO departments (name, code, office_location, budget, internal_code) VALUES ('Human Resources', 'HR', 'Building C', 150000.00, 'DEPT-003');
INSERT INTO departments (name, code, office_location, budget, internal_code) VALUES ('Sales', 'SAL', 'Building D', 300000.00, 'DEPT-004');
INSERT INTO departments (name, code, office_location, budget, internal_code) VALUES ('Finance', 'FIN', 'Building E', 400000.00, 'DEPT-005');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title, phone_number) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000.00, 'Senior Dev', '555-0101');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title, phone_number) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 90000.00, 'Team Lead', '555-0102');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title, phone_number) VALUES (2, 'Alice', 'Johnson', 'alice.j@corp.com', 70000.00, 'Designer', '555-0103');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title, phone_number) VALUES (3, 'Bob', 'Brown', 'bob.b@corp.com', 65000.00, 'HR Specialist', '555-0104');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title, phone_number) VALUES (4, 'Charlie', 'Davis', 'charlie.d@corp.com', 75000.00, 'Sales Rep', '555-0105');
INSERT INTO projects (manager_id, name, description, start_date, end_date, status, priority_level) VALUES (2, 'Cloud Migration', 'Migrate to AWS', '2024-01-01', '2024-12-31', 'Active', 1);
INSERT INTO projects (manager_id, name, description, start_date, end_date, status, priority_level) VALUES (2, 'App Redesign', 'Frontend refresh', '2024-03-01', '2024-09-01', 'Planning', 2);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours, due_date, status) VALUES (1, 'Setup VPC', 'Configure network', 1, 40.0, '2024-02-01 17:00:00', 'In Progress');
INSERT INTO tasks (project_id, title, description, priority, estimated_hours, due_date, status) VALUES (1, 'Database Migration', 'Move schemas', 1, 80.0, '2024-03-01 17:00:00', 'Pending');
INSERT INTO task_comments (task_id, author_id, comment_text, is_flagged) VALUES (1, 1, 'VPC setup initiated', FALSE);
INSERT INTO task_comments (task_id, author_id, comment_text, is_flagged) VALUES (2, 1, 'Waiting for permissions', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (1, 1, 'Developer', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (1, 2, 'Lead Architect', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (2, 3, 'UX Designer', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (2, 1, 'Frontend Dev', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (2, 2, 'Project Manager', TRUE);