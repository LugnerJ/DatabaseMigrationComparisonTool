DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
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
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INT REFERENCES employees(id),
    priority_level INT DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES employees(id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    log_entry TEXT NOT NULL,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INT REFERENCES employees(id)
);

CREATE TABLE project_assignments (
    employee_id INT REFERENCES employees(id),
    project_id INT REFERENCES projects(id),
    role_description TEXT,
    allocated_hours INT,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_logs TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_logs TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, code, office_location, budget_allocation) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget_allocation) VALUES ('Human Resources', 'HR', 'Building B', 100000.00);
INSERT INTO departments (name, code, office_location, budget_allocation) VALUES ('Marketing', 'MKT', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 65000);

INSERT INTO projects (title, start_date, manager_id, priority_level, status) VALUES ('Cloud Migration', '2023-06-01', 1, 5, 'IN_PROGRESS');
INSERT INTO projects (title, start_date, manager_id, priority_level, status) VALUES ('Legacy Refactor', '2023-07-01', 2, 3, 'PLANNED');

INSERT INTO tasks (project_id, title, description, assigned_to, deadline) VALUES (1, 'Setup VPC', 'Configure VPC and subnets', 2, '2023-08-01 17:00:00');
INSERT INTO tasks (project_id, title, description, assigned_to, deadline) VALUES (1, 'Migrate DB', 'Export and import DB schema', 1, '2023-08-15 17:00:00');

INSERT INTO task_logs (task_id, log_entry, author_id) VALUES (1, 'Initial setup started', 2);
INSERT INTO task_logs (task_id, log_entry, author_id) VALUES (1, 'VPC configured', 2);

INSERT INTO project_assignments (employee_id, project_id, role_description, allocated_hours) VALUES (1, 1, 'Architect', 40);
INSERT INTO project_assignments (employee_id, project_id, role_description, allocated_hours) VALUES (2, 1, 'Developer', 40);

INSERT INTO project_assignments (employee_id, project_id, role_description, allocated_hours) VALUES (2, 2, 'Lead Developer', 20);

UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET status = 'COMPLETED' WHERE id = 1 AND status = 'IN_PROGRESS';
UPDATE tasks SET is_completed = TRUE WHERE deadline < CURRENT_TIMESTAMP;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects RENAME COLUMN priority_level TO criticality;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;

UPDATE projects SET internal_code = 'PROJ-001' WHERE id = 1;
UPDATE projects SET internal_code = 'PROJ-002' WHERE id = 2;

CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_assigned ON tasks(assigned_to);

ALTER TABLE departments ALTER COLUMN budget_allocation SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;

-- End of migration script logic complexity validation completed