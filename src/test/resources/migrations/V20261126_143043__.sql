DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_tags;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    client_name VARCHAR(200)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_tags (
    tag_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    tag_label VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    changed_by VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_assigned VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 2);
INSERT INTO projects (proj_name, start_date, end_date, priority) VALUES ('Alpha Project', '2023-01-01', '2023-12-31', 1);
INSERT INTO tasks (proj_id, assigned_to, title, description) VALUES (1, 1, 'Database Migration', 'Migrate production database');
INSERT INTO task_tags (task_id, tag_label) VALUES (1, 'Critical');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Started the migration process');
INSERT INTO project_assignments (emp_id, proj_id, role_assigned) VALUES (1, 1, 'Lead Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('task_tags', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('task_comments', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('project_assignments', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('departments', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('employees', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('projects', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('tasks', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('task_tags', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('task_comments', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('project_assignments', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('departments', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('employees', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('projects', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('tasks', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('task_tags', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('task_comments', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('project_assignments', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('task_tags', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('task_comments', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('project_assignments', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('departments', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('employees', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('projects', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('tasks', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('task_tags', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('task_comments', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('project_assignments', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('departments', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('employees', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('projects', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('tasks', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('task_tags', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('task_comments', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('project_assignments', 'DELETE', 'admin')