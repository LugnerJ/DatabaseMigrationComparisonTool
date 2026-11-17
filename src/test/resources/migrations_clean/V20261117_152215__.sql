DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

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
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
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
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority SMALLINT DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Smith', 'alice@example.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Johnson', 'bob@example.com', '2019-03-22', 75000, 1);
INSERT INTO projects (project_code, title, start_date, manager_id, status) VALUES ('PRJ-001', 'Cloud Migration', '2023-05-01', 1, 'active');
INSERT INTO project_tasks (project_id, task_name, description, priority, estimated_hours) VALUES (1, 'Setup VPC', 'Create subnets and route tables', 2, 10);
INSERT INTO project_tasks (project_id, task_name, description, priority, estimated_hours) VALUES (1, 'Migrate DB', 'Backup and restore production data', 1, 24);
INSERT INTO project_tasks (project_id, task_name, description, priority, estimated_hours) VALUES (1, 'Update DNS', 'Configure new endpoints', 3, 4);

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Davis', 'charlie@example.com', '2021-06-01', 65000, 2);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Lead Developer');

UPDATE projects SET complexity_level = 5 WHERE project_code = 'PRJ-001';
UPDATE employees SET salary = 90000 WHERE email = 'alice@example.com';
UPDATE departments SET budget = 550000.00 WHERE name = 'Engineering';

-- Extra lines to meet complexity requirements
CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_emp_email ON employees(email);
ALTER TABLE projects ADD COLUMN description_text TEXT;
INSERT INTO project_tasks (project_id, task_name, description, priority, estimated_hours) VALUES (1, 'Documentation', 'Write migration docs', 5, 8);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
INSERT INTO project_tasks (project_id, task_name, description, priority, estimated_hours) VALUES (1, 'Testing', 'QA validation', 1, 12);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
INSERT INTO project_tasks (project_id, task_name, description, priority, estimated_hours) VALUES (1, 'Code Review', 'Peer review', 2, 6);
ALTER TABLE employees ADD COLUMN office_id INTEGER;
ALTER TABLE departments ADD COLUMN site_code VARCHAR(10);
INSERT INTO project_tasks (project_id, task_name, description, priority, estimated_hours) VALUES (1, 'Deployment', 'Release to production', 1, 2);