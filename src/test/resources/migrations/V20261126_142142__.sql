DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    deadline DATE,
    priority_level INTEGER,
    status_code VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    description TEXT,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT ALL PRIVILEGES ON projects TO project_manager;
GRANT ALL PRIVILEGES ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT INSERT, SELECT ON task_comments TO developer_user;

INSERT INTO departments (department_name, location_city, budget_code) VALUES ('Engineering', 'Berlin', 1001);
INSERT INTO departments (department_name, location_city, budget_code) VALUES ('Sales', 'Munich', 2002);
INSERT INTO departments (department_name, location_city, budget_code) VALUES ('Marketing', 'Hamburg', 3003);
INSERT INTO departments (department_name, location_city, budget_code) VALUES ('HR', 'Frankfurt', 4004);
INSERT INTO departments (department_name, location_city, budget_code) VALUES ('Operations', 'Cologne', 5005);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', 75000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 82000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 68000, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'White', 'bob.white@example.com', 72000, 3);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Green', 'charlie.green@example.com', 65000, 4);

INSERT INTO projects (project_name, priority_level, status_code) VALUES ('Alpha', 1, 'IN_PROGRESS');
INSERT INTO projects (project_name, priority_level, status_code) VALUES ('Beta', 2, 'PLANNED');
INSERT INTO projects (project_name, priority_level, status_code) VALUES ('Gamma', 3, 'COMPLETED');
INSERT INTO projects (project_name, priority_level, status_code) VALUES ('Delta', 1, 'IN_PROGRESS');
INSERT INTO projects (project_name, priority_level, status_code) VALUES ('Epsilon', 2, 'HALTED');

INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Design Database', 20.5);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 2, 'Build API', 40.0);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 3, 'Create Landing Page', 15.0);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (4, 1, 'Setup CI/CD', 10.0);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (5, 5, 'Internal Audit', 30.0);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial phase completed.', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Reviewing architectural requirements.', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Waiting for design assets.', 3);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Configuration stuck.', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (5, 'Auditing complete.', 5);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Frontend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 1, 'DevOps Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (5, 5, 'Compliance Officer');