DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS task_dependencies;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary NUMERIC(15, 2),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    deadline TIMESTAMP
);

CREATE TABLE task_dependencies (
    task_id INTEGER REFERENCES tasks(id),
    depends_on_task_id INTEGER REFERENCES tasks(id),
    PRIMARY KEY (task_id, depends_on_task_id)
);

CREATE TABLE task_assignments (
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role VARCHAR(100),
    PRIMARY KEY (task_id, employee_id)
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    log_entry TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(status) ON tasks TO developer_user;
GRANT SELECT ON task_assignments TO developer_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000);
INSERT INTO projects (title, budget, start_date, department_id) VALUES ('Cloud Migration', 500000.00, '2023-01-01', 1);
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Setup VPC', 1, 'In Progress');
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Configure Load Balancers', 2, 'Pending');
INSERT INTO task_assignments (task_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_logs (project_id, log_entry) VALUES (1, 'Project initiated by Management');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(15, 2);

INSERT INTO departments (name, code, budget_cap) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget_cap) VALUES ('Finance', 'FIN', 200000.00);
INSERT INTO departments (name, code, budget_cap) VALUES ('Research', 'RND', 500000.00);
INSERT INTO departments (name, code, budget_cap) VALUES ('Sales', 'SLS', 150000.00);
INSERT INTO departments (name, code, budget_cap) VALUES ('Legal', 'LEG', 80000.00);
INSERT INTO departments (name, code, budget_cap) VALUES ('Support', 'SUP', 120000.00);
INSERT INTO departments (name, code, budget_cap) VALUES ('Operations', 'OPS', 300000.00);
INSERT INTO departments (name, code, budget_cap) VALUES ('IT', 'IT', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 2, 70000, '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Bob', 'White', 'bob.w@corp.com', 3, 75000, '555-0102');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Charlie', 'Black', 'charlie.b@corp.com', 1, 95000, '555-0103');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('David', 'Green', 'david.g@corp.com', 4, 65000, '555-0104');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Eve', 'Yellow', 'eve.y@corp.com', 2, 80000, '555-0105');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Frank', 'Blue', 'frank.b@corp.com', 5, 85000, '555-0106');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Grace', 'Purple', 'grace.p@corp.com', 6, 72000, '555-0107');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Hank', 'Orange', 'hank.o@corp.com', 7, 78000, '555-0108');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Ivy', 'Cyan', 'ivy.c@corp.com', 8, 98000, '555-0109');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Jack', 'Magenta', 'jack.m@corp.com', 1, 91000, '555-0110');

INSERT INTO projects (title, budget, start_date, department_id, progress_percentage) VALUES ('Security Audit', 50000, '2023-02-01', 8, 10);
INSERT INTO projects (title, budget, start_date, department_id, progress_percentage) VALUES ('Market Expansion', 150000, '2023-03-01', 2, 5);
INSERT INTO projects (title, budget, start_date, department_id, progress_percentage) VALUES ('Product Research', 300000, '2023-04-01', 3, 0);
INSERT INTO projects (title, budget, start_date, department_id, progress_percentage) VALUES ('Sales Automation', 80000, '2023-05-01', 4, 0);
INSERT INTO projects (title, budget, start_date, department_id, progress_percentage) VALUES ('Legal Review', 40000, '2023-06-01', 5, 0);
INSERT INTO projects (title, budget, start_date, department_id, progress_percentage) VALUES ('Support Portal', 60000, '2023-07-01', 6, 0);
INSERT INTO projects (title, budget, start_date, department_id, progress_percentage) VALUES ('Infrastructure Update', 250000, '2023-08-01', 7, 0);
INSERT INTO projects (title, budget, start_date, department_id, progress_percentage) VALUES ('Web Redesign', 120000, '2023-09-01', 2, 0);
INSERT INTO projects (title, budget, start_date, department_id, progress_percentage) VALUES ('Internal Wiki', 20000, '2023-10-01', 8, 0);
INSERT INTO projects (title, budget, start_date, department_id, progress_percentage) VALUES ('API Migration', 180000, '2023-11-01', 1, 0);

UPDATE tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE tasks SET estimated_hours = 80 WHERE id = 2;
INSERT INTO tasks (project_id, title, priority, status, estimated_hours) VALUES (2, 'Initial Assessment', 1, 'Planned', 20);
INSERT INTO tasks (project_id, title, priority, status, estimated_hours) VALUES (2, 'Report Writing', 2, 'Planned', 30);
INSERT INTO tasks (project_id, title, priority, status, estimated_hours) VALUES (3, 'Data Gathering', 1, 'Planned', 100);
INSERT INTO tasks (project_id, title, priority, status, estimated_hours) VALUES (3, 'Analysis', 2, 'Planned', 150);
INSERT INTO tasks (project_id, title, priority, status, estimated_hours) VALUES (4, 'Select Tooling', 1, 'Planned', 40);
INSERT INTO tasks (project_id, title, priority, status, estimated_hours) VALUES (4, 'Implement Pipeline', 2, 'Planned', 120);
INSERT INTO tasks (project_id, title, priority, status, estimated_hours) VALUES (5, 'Document Review', 1, 'Planned', 60);
INSERT INTO tasks (project_id, title, priority, status, estimated_hours) VALUES (5, 'Risk Assessment', 2, 'Planned', 40);

INSERT INTO task_assignments (task_id, employee_id, role) VALUES (2, 2, 'Developer');
INSERT INTO task_assignments (task_id, employee_id, role) VALUES (3, 3, 'Analyst');
INSERT INTO task_assignments (task_id, employee_id, role) VALUES (4, 4, 'Consultant');
INSERT INTO task_assignments (task_id, employee_id, role) VALUES (5, 5, 'Manager');
INSERT INTO task_assignments (task_id, employee_id, role) VALUES (6, 6, 'Lawyer');
INSERT INTO task_assignments (task_id, employee_id, role) VALUES (7, 7, 'Support Lead');
INSERT INTO task_assignments (task_id, employee_id, role) VALUES (8, 8, 'Ops Engineer');
INSERT INTO task_assignments (task_id, employee_id, role) VALUES (9, 9, 'IT Lead');
INSERT INTO task_assignments (task_id, employee_id, role) VALUES (10, 10, 'Developer');