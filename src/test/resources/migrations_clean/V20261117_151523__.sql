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
    name TEXT NOT NULL,
    budget NUMERIC(15,2),
    location TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    internal_code TEXT,
    head_of_department INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    phone_number TEXT,
    address TEXT,
    emergency_contact TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planning',
    manager_id INTEGER REFERENCES employees(id),
    category TEXT,
    budget_limit NUMERIC(15,2)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    status TEXT DEFAULT 'open',
    description TEXT,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(id),
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(status) ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000.00, 'Building A', 'ENG01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 250000.00, 'Building B', 'MKT01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('HR', 100000.00, 'Building C', 'HR001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 300000.00, 'Building D', 'SAL01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Legal', 150000.00, 'Building E', 'LEG01');

INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('John', 'Doe', 'jdoe@example.com', 1, 85000, '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Jane', 'Smith', 'jsmith@example.com', 1, 92000, '555-0102');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Alice', 'Brown', 'abrown@example.com', 2, 75000, '555-0103');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Bob', 'White', 'bwhite@example.com', 3, 65000, '555-0104');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Charlie', 'Black', 'cblack@example.com', 4, 70000, '555-0105');

INSERT INTO projects (title, description, start_date, status, category) VALUES ('Cloud Migration', 'Moving infra to AWS', '2023-01-01', 'active', 'IT');
INSERT INTO projects (title, description, start_date, status, category) VALUES ('Mobile App', 'Customer facing iOS app', '2023-03-15', 'active', 'Development');
INSERT INTO projects (title, description, start_date, status, category) VALUES ('Data Analytics', 'Reporting dashboard', '2023-06-01', 'planned', 'Data');

INSERT INTO tasks (project_id, title, priority, assigned_to, due_date, status, description, estimated_hours) VALUES (1, 'Setup VPC', 1, 1, '2023-02-01', 'in-progress', 'Setup virtual network', 10);
INSERT INTO tasks (project_id, title, priority, assigned_to, due_date, status, description, estimated_hours) VALUES (1, 'Config DB', 2, 2, '2023-02-15', 'open', 'Database instance configuration', 20);
INSERT INTO tasks (project_id, title, priority, assigned_to, due_date, status, description, estimated_hours) VALUES (2, 'Design UI', 1, 3, '2023-04-01', 'open', 'Create wireframes', 40);

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'VPC initialized', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'DB connection strings ready', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (3, 'Initial wireframes done', 3);

INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Architect');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'DBA');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (3, 2, 'UI Designer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (4, 3, 'Analyst');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (5, 3, 'Consultant');

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT true;
ALTER TABLE projects ALTER COLUMN budget_limit SET DEFAULT 0.00;
ALTER TABLE task_comments ALTER COLUMN created_on SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;