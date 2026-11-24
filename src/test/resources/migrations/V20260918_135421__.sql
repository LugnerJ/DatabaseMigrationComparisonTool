DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority SMALLINT,
    is_internal BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id),
    complexity_score SMALLINT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100),
    joined_date DATE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, code, budget, location) VALUES ('Engineering', 'ENG', 500000, 'Building A');
INSERT INTO departments (name, code, budget, location) VALUES ('Sales', 'SAL', 200000, 'Building B');
INSERT INTO departments (name, code, budget, location) VALUES ('HR', 'HR', 100000, 'Building C');
INSERT INTO departments (name, code, budget, location) VALUES ('Marketing', 'MKT', 150000, 'Building D');
INSERT INTO departments (name, code, budget, location) VALUES ('Operations', 'OPS', 300000, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'jdoe@example.com', '2020-01-01', 80000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jsmith@example.com', '2021-05-15', 75000, 'Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Bob', 'Johnson', 'bjohnson@example.com', '2019-10-10', 60000, 'Sales Rep');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Alice', 'Williams', 'awilliams@example.com', '2022-02-20', 55000, 'HR Coordinator');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (4, 'Charlie', 'Brown', 'cbrown@example.com', '2023-01-05', 65000, 'Marketer');

INSERT INTO projects (name, description, start_date, end_date, priority, is_internal, estimated_hours) VALUES ('Cloud Migration', 'Moving servers to cloud', '2024-01-01', '2024-06-01', 1, FALSE, 500);
INSERT INTO projects (name, description, start_date, end_date, priority, is_internal, estimated_hours) VALUES ('Website Redesign', 'Updating UI', '2024-02-01', '2024-08-01', 2, FALSE, 300);
INSERT INTO projects (name, description, start_date, end_date, priority, is_internal, estimated_hours) VALUES ('Internal Portal', 'Employee portal tool', '2024-03-01', '2024-12-31', 3, TRUE, 1000);
INSERT INTO projects (name, description, start_date, end_date, priority, is_internal, estimated_hours) VALUES ('Database Audit', 'Security audit', '2024-04-01', '2024-05-01', 1, TRUE, 100);
INSERT INTO projects (name, description, start_date, end_date, priority, is_internal, estimated_hours) VALUES ('Mobile App', 'Customer mobile app', '2024-05-01', '2025-01-01', 2, FALSE, 800);

INSERT INTO tasks (project_id, title, description, status, due_date, assigned_to, complexity_score) VALUES (1, 'Setup VPC', 'Configure network', 'Done', '2024-01-15', 1, 5);
INSERT INTO tasks (project_id, title, description, status, due_date, assigned_to, complexity_score) VALUES (1, 'Migrate DB', 'Export and import', 'In Progress', '2024-02-15', 2, 8);
INSERT INTO tasks (project_id, title, description, status, due_date, assigned_to, complexity_score) VALUES (2, 'Design UI', 'Create mockups', 'Open', '2024-03-15', 1, 3);
INSERT INTO tasks (project_id, title, description, status, due_date, assigned_to, complexity_score) VALUES (3, 'Auth module', 'Implement login', 'Open', '2024-04-15', 2, 7);
INSERT INTO tasks (project_id, title, description, status, due_date, assigned_to, complexity_score) VALUES (4, 'SQL check', 'Verify roles', 'Done', '2024-04-20', 1, 2);

INSERT INTO project_assignments (employee_id, project_id, role, joined_date) VALUES (1, 1, 'Lead', '2024-01-01');
INSERT INTO project_assignments (employee_id, project_id, role, joined_date) VALUES (2, 1, 'Dev', '2024-01-01');
INSERT INTO project_assignments (employee_id, project_id, role, joined_date) VALUES (1, 3, 'Architect', '2024-03-01');
INSERT INTO project_assignments (employee_id, project_id, role, joined_date) VALUES (2, 2, 'Dev', '2024-02-01');
INSERT INTO project_assignments (employee_id, project_id, role, joined_date) VALUES (5, 5, 'Manager', '2024-05-01');

INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'VPC configured successfully');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Looks good');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (2, 2, 'Starting migration now');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (4, 1, 'Audit complete');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (5, 5, 'App development started');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'Medium';
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN estimated_duration INTERVAL;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE tasks ADD COLUMN blocked_by_id INTEGER REFERENCES tasks(id);