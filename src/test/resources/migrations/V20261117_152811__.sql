DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority SMALLINT,
    is_active BOOLEAN
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT ON tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT developer_role TO junior_dev;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 200000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'jdoe@example.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jsmith@example.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bjohn@example.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'abrown@example.com', 3, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'cdavis@example.com', 4, 80000);

INSERT INTO projects (title, priority, is_active) VALUES ('Cloud Migration', 1, TRUE);
INSERT INTO projects (title, priority, is_active) VALUES ('Mobile App', 2, TRUE);
INSERT INTO projects (title, priority, is_active) VALUES ('Security Audit', 1, TRUE);
INSERT INTO projects (title, priority, is_active) VALUES ('Client Portal', 3, TRUE);
INSERT INTO projects (title, priority, is_active) VALUES ('Internal Wiki', 4, FALSE);

INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Setup VPC', 20);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Migrate DB', 40);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'Design UI', 30);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'API Integration', 50);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (3, 'Penetration Testing', 60);

INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Starting setup now.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Ensure security groups are locked down.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (2, 1, 'Database dump ready.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (3, 3, 'Drafts submitted.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (5, 2, 'Scheduling meeting with external audit team.');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Senior DevOps');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Marketing Coordinator');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 2, 'Lead Security');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 4, 'HR Liaison');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN status_code INTEGER;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(500);
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_allowed BOOLEAN;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;