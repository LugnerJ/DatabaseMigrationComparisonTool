DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    birth_date DATE,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(id),
    priority INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE(is_completed, actual_hours, notes) ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON employees TO developer_user;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_owner ON projects(owner_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id, birth_date, hire_date) 
VALUES ('John', 'Doe', 'john.doe@corp.com', 85000.00, 1, '1990-05-15', '2020-01-10');
INSERT INTO employees (first_name, last_name, email, salary, department_id, birth_date, hire_date) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000.00, 1, '1988-08-22', '2019-03-15');

INSERT INTO projects (title, description, start_date, status, owner_id, priority) 
VALUES ('Database Migration', 'Migrating legacy system', '2023-01-01', 'In Progress', 1, 1);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) 
VALUES (1, 'Schema Design', 2, '2023-12-31', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) 
VALUES (1, 'Data Import', 1, '2023-12-31', 20);

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;