DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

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
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority INTEGER,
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
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments, employees, projects, project_members, project_tasks TO data_analyst;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@example.com', 1, 85000);
INSERT INTO projects (title, description, status, department_id) VALUES ('Alpha Phase', 'Core system migration', 'In Progress', 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Database schema design', 'Completed', 40);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'API integration', 'Pending', 120);

INSERT INTO departments (name, budget, location) VALUES ('Sales', 150000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Building D');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@example.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Prince', 'diana@example.com', 3, 75000);
INSERT INTO projects (title, description, status, department_id) VALUES ('Web Redesign', 'Update company site', 'Planning', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (2, 'Design mockups', 'Pending', 60);

INSERT INTO departments (name, budget, location) VALUES ('IT', 300000.00, 'Building E');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 250000.00, 'Building F');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Adams', 'eve@example.com', 5, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Frank', 'Castle', 'frank@example.com', 6, 80000);
INSERT INTO projects (title, description, status, department_id) VALUES ('Security Audit', 'Review server logs', 'Active', 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (3, 'Log analysis', 'In Progress', 30);

INSERT INTO departments (name, budget, location) VALUES ('Legal', 400000.00, 'Building G');
INSERT INTO departments (name, budget, location) VALUES ('R&D', 600000.00, 'Building H');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Grace', 'Hopper', 'grace@example.com', 8, 120000);
INSERT INTO projects (title, description, status, department_id) VALUES ('Quantum Research', 'Future tech study', 'Pending', 8);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percent INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);

INSERT INTO departments (name, budget, location) VALUES ('Finance', 200000.00, 'Building I');
INSERT INTO departments (name, budget, location) VALUES ('Logistics', 150000.00, 'Building J');
INSERT INTO departments (name, budget, location) VALUES ('Training', 50000.00, 'Building K');
INSERT INTO departments (name, budget, location) VALUES ('Support', 120000.00, 'Building L');
INSERT INTO departments (name, budget, location) VALUES ('Creative', 180000.00, 'Building M');
INSERT INTO departments (name, budget, location) VALUES ('Product', 450000.00, 'Building N');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Hank', 'Pym', 'hank@example.com', 8, 110000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Ivy', 'Pepper', 'ivy@example.com', 9, 65000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jack', 'Frost', 'jack@example.com', 10, 55000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Kelly', 'Clark', 'kelly@example.com', 11, 60000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Leo', 'Lion', 'leo@example.com', 12, 72000);

INSERT INTO projects (title, description, status, department_id) VALUES ('Budgeting', 'Review annual costs', 'Active', 9);
INSERT INTO projects (title, description, status, department_id) VALUES ('Supply Chain', 'Optimize routes', 'Pending', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (4, 'Forecasting', 'Active', 50);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (5, 'Map verification', 'Pending', 20);

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Not Started';