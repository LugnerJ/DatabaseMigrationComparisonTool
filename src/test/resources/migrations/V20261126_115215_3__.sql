DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS dev_user;

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user;

GRANT SELECT ON employees TO report_user;
GRANT SELECT ON departments TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON project_tasks TO report_user;

INSERT INTO departments (dept_name, location_city) VALUES ('Engineering', 'Berlin');
INSERT INTO departments (dept_name, location_city) VALUES ('HR', 'Munich');
INSERT INTO departments (dept_name, location_city) VALUES ('Sales', 'Hamburg');

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Smith', 'alice.s@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'Jones', 'bob.j@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Charlie', 'Brown', 'charlie.b@corp.com', 2);

INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Migration', 500000.00, 'In Progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Mobile App', 250000.00, 'Planning');

INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Setup Database', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Configure Networking', 2);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial setup complete', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for hardware', 2);

INSERT INTO project_assignments (task_id, employee_id) VALUES (1, 1);
INSERT INTO project_assignments (task_id, employee_id) VALUES (2, 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5,1);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Diana', 'Prince', 'diana.p@corp.com', 3);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Evan', 'Wright', 'evan.w@corp.com', 3);
INSERT INTO projects (project_name, budget, status) VALUES ('New Market Entry', 150000.00, 'Active');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (3, 'Conduct Survey', 3);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Survey initiated', 3);
INSERT INTO project_assignments (task_id, employee_id) VALUES (3, 3);