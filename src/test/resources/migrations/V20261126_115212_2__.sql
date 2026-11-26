DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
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
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 200000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 2, '2019-11-05', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Brown', 'bob.b@corp.com', 2, '2022-06-10', 68000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 3, '2018-02-20', 70000);

INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', 'Migrate servers to cloud', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Brand Refresh', 'New logo and identity', '2023-05-01', '2023-09-01', 3, 'In Progress');
INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Q4 Sales Drive', 'Increase regional revenue', '2023-10-01', '2023-12-31', 4, 'Planned');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (1, 'Setup VPC', 1, 1, '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (1, 'Data Migration', 2, 2, '2023-06-01');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (2, 'Design Concepts', 1, 3, '2023-05-15');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (2, 'Feedback Loop', 2, 4, '2023-06-15');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (3, 'Lead Generation', 1, 5, '2023-10-15');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN description_notes TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET priority_level = 5 WHERE id = 1;
UPDATE projects SET priority_level = 3 WHERE id = 2;
UPDATE projects SET priority_level = 2 WHERE id = 3;

UPDATE departments SET manager_email = 'head1@corp.com' WHERE id = 1;
UPDATE departments SET manager_email = 'head2@corp.com' WHERE id = 2;
UPDATE departments SET manager_email = 'head3@corp.com' WHERE id = 3;
UPDATE departments SET manager_email = 'head4@corp.com' WHERE id = 4;
UPDATE departments SET manager_email = 'head5@corp.com' WHERE id = 5;

UPDATE project_tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 120 WHERE id = 2;
UPDATE project_tasks SET estimated_hours = 60 WHERE id = 3;
UPDATE project_tasks SET estimated_hours = 30 WHERE id = 4;
UPDATE project_tasks SET estimated_hours = 200 WHERE id = 5;

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Systems Admin');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Designer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Creative Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 5, 'Sales Exec');

COMMIT;