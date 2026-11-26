DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS reporter_user;

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    priority INTEGER DEFAULT 3,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporter_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON roles TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;

GRANT SELECT ON roles TO reporter_user;
GRANT SELECT ON departments TO reporter_user;
GRANT SELECT ON employees TO reporter_user;
GRANT SELECT ON projects TO reporter_user;
GRANT SELECT ON tasks TO reporter_user;
GRANT SELECT ON task_comments TO reporter_user;
GRANT SELECT ON project_assignments TO reporter_user;

INSERT INTO roles (role_name, access_level) VALUES ('Manager', 10), ('Developer', 5), ('Analyst', 3);
INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A'), ('Human Resources', 'Building B'), ('Finance', 'Building C');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, role_id) VALUES ('John', 'Doe', 'john@company.com', 85000.00, 1, 1), ('Jane', 'Smith', 'jane@company.com', 75000.00, 1, 2), ('Alice', 'Brown', 'alice@company.com', 65000.00, 2, 3);
INSERT INTO projects (project_name, budget, status) VALUES ('Database Migration', 50000.00, 'Active'), ('Cloud Transition', 120000.00, 'Planned');
INSERT INTO tasks (project_id, assigned_to, task_description, priority) VALUES (1, 1, 'Setup environment', 1), (1, 2, 'Create schemas', 2), (2, 2, 'Define architecture', 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initialization started'), (1, 2, 'Dependencies installed'), (2, 1, 'Schema validation in progress');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Project Lead'), (1, 2, 'Backend Dev'), (2, 2, 'Architect');

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN deadline DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INTEGER DEFAULT 100;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE roles ADD COLUMN department_restricted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10) DEFAULT 'Medium';
ALTER TABLE employees ADD COLUMN remote_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE roles ADD COLUMN session_timeout_minutes INTEGER DEFAULT 60;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours DECIMAL(5, 2);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE roles ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'Public';
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE roles ADD COLUMN default_permission_set VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);