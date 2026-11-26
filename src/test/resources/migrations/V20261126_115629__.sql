DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    budget INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    deadline DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE departments ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(id);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT manager_role TO app_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 200000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 2, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Brown', 'bob.b@corp.com', 3, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 4, 85000);

INSERT INTO projects (title, start_date, department_id, budget, priority_level) VALUES ('Cloud Migration', '2023-01-01', 1, 100000, 'High');
INSERT INTO projects (title, start_date, department_id, budget, priority_level) VALUES ('Brand Refresh', '2023-02-01', 2, 50000, 'Medium');
INSERT INTO projects (title, start_date, department_id, budget, priority_level) VALUES ('HR Portal', '2023-03-01', 3, 30000, 'Low');
INSERT INTO projects (title, start_date, department_id, budget, priority_level) VALUES ('Annual Audit', '2023-04-01', 4, 20000, 'High');
INSERT INTO projects (title, start_date, department_id, budget, priority_level) VALUES ('Facility Upgrade', '2023-05-01', 5, 40000, 'Medium');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Marketing Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'HR Coordinator');
INSERT INTO project_members (project_id, employee_id, role) VALUES (4, 5, 'Financial Analyst');

INSERT INTO project_tasks (project_id, title, description, priority, status) VALUES (1, 'Setup Servers', 'Provision AWS infrastructure', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, description, priority, status) VALUES (1, 'Database Migration', 'Migrate production data', 1, 'Pending');
INSERT INTO project_tasks (project_id, title, description, priority, status) VALUES (2, 'Design Assets', 'Create new logo', 2, 'Completed');
INSERT INTO project_tasks (project_id, title, description, priority, status) VALUES (3, 'Policy Review', 'Review employee handbook', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, description, priority, status) VALUES (4, 'Tax Filing', 'Submit annual reports', 1, 'In Progress');

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE employees SET salary = salary * 1.03 WHERE department_id = 2;
UPDATE departments SET budget = budget + 5000 WHERE name = 'Operations';
UPDATE project_tasks SET status = 'Completed' WHERE id = 1;
UPDATE projects SET is_active = FALSE WHERE id = 2;

INSERT INTO project_tasks (project_id, title, description, priority, status) SELECT id, 'Initial Research', 'Background study for ' || title, 3, 'Pending' FROM projects;

COMMENT ON TABLE employees IS 'Table storing core employee information';
COMMENT ON TABLE departments IS 'Organizational structure data';
COMMENT ON TABLE projects IS 'List of active and historical projects';
COMMENT ON TABLE project_tasks IS 'Granular task tracking for projects';
COMMENT ON COLUMN employees.salary IS 'Annual gross salary in USD';
COMMENT ON COLUMN projects.budget IS 'Allocated budget for project in USD';