DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    code VARCHAR(10) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    address TEXT,
    emergency_contact VARCHAR(255),
    years_of_experience INTEGER DEFAULT 0,
    performance_rating FLOAT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(id),
    client_name VARCHAR(255),
    project_type VARCHAR(50),
    priority_level INTEGER,
    is_confidential BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    description TEXT,
    milestone_name VARCHAR(100),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_flagged BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assignment_start DATE,
    assignment_end DATE,
    allocation_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);

INSERT INTO departments (name, budget, location, code) VALUES ('Engineering', 5000000.00, 'Building A', 'ENG');
INSERT INTO departments (name, budget, location, code) VALUES ('Marketing', 2000000.00, 'Building B', 'MKT');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, 105000);

INSERT INTO projects (title, status, priority_level) VALUES ('Cloud Migration', 'IN_PROGRESS', 1);
INSERT INTO projects (title, status, priority_level) VALUES ('Market Research', 'PLANNED', 2);

INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'Setup DB Cluster', 'OPEN', 'HIGH');
INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'Deploy API', 'OPEN', 'MEDIUM');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial phase started.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Ensure high availability config.');

INSERT INTO project_assignments (project_id, employee_id, role_name, allocation_percentage) VALUES (1, 1, 'Lead Architect', 100);
INSERT INTO project_assignments (project_id, employee_id, role_name, allocation_percentage) VALUES (1, 2, 'Senior Developer', 50);