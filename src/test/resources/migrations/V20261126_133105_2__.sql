DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS read_only_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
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
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date DATE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!';
GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON employees TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON tasks TO read_only_user;
GRANT SELECT ON task_comments TO read_only_user;
GRANT SELECT ON project_assignments TO read_only_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON tasks TO analyst_role;
GRANT SELECT ON task_comments TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 90000, 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 85000, 'Senior Developer');
INSERT INTO projects (name, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Setup VPC', 'Configure network infrastructure', 1, '2023-02-01');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Database Migration', 'Migrate data to RDS', 2, '2023-04-15');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'VPC network setup finalized', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for security approval', 2);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Project Manager');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Lead Developer');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN job_title TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN status TYPE VARCHAR(60);
ALTER TABLE departments RENAME COLUMN name TO department_name;
ALTER TABLE tasks RENAME COLUMN title TO task_name;
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ALTER COLUMN location TYPE VARCHAR(300);
ALTER TABLE employees ALTER COLUMN first_name TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE tasks ALTER COLUMN description TYPE VARCHAR(2000);
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE VARCHAR(4000);
ALTER TABLE departments DROP COLUMN internal_code;
ALTER TABLE employees DROP COLUMN phone_number;
ALTER TABLE projects DROP COLUMN priority_level;
ALTER TABLE tasks DROP COLUMN estimated_hours;
ALTER TABLE project_assignments DROP COLUMN is_active;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN importance_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ALTER COLUMN description TYPE VARCHAR(500);
ALTER TABLE employees ALTER COLUMN performance_rating SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN project_type SET DEFAULT 'Internal';
ALTER TABLE tasks ALTER COLUMN task_type SET DEFAULT 'Development';
ALTER TABLE task_comments ALTER COLUMN importance_level SET DEFAULT 'Normal';
ALTER TABLE departments RENAME COLUMN department_name TO name;
ALTER TABLE tasks RENAME COLUMN task_name TO title;
ALTER TABLE employees RENAME COLUMN contact_email TO email;
ALTER TABLE departments DROP COLUMN region_id;
ALTER TABLE projects DROP COLUMN budget_estimate;
ALTER TABLE tasks DROP COLUMN completion_percentage;
ALTER TABLE task_comments DROP COLUMN reaction_code;
ALTER TABLE project_assignments DROP COLUMN hourly_rate;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN engagement_type VARCHAR(20);
ALTER TABLE departments ALTER COLUMN cost_center_id TYPE VARCHAR(50);
ALTER TABLE employees ALTER COLUMN manager_id SET DEFAULT NULL;
ALTER TABLE projects ALTER COLUMN phase SET DEFAULT 'Planning';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Open';
ALTER TABLE task_comments ALTER COLUMN visibility SET DEFAULT 'Public';
ALTER TABLE project_assignments ALTER COLUMN engagement_type SET DEFAULT 'FullTime';
ALTER TABLE departments DROP COLUMN description;
ALTER TABLE employees DROP COLUMN performance_rating;
ALTER TABLE projects DROP COLUMN project_type;
ALTER TABLE tasks DROP COLUMN task_type;
ALTER TABLE task_comments DROP COLUMN importance_level;
ALTER TABLE project_assignments DROP COLUMN notes;
ALTER TABLE departments DROP COLUMN cost_center_id;
ALTER TABLE employees DROP COLUMN manager_id;
ALTER TABLE projects DROP COLUMN phase;
ALTER TABLE tasks DROP COLUMN status;
ALTER TABLE task_comments DROP COLUMN visibility;
ALTER TABLE project_assignments DROP COLUMN engagement_type;