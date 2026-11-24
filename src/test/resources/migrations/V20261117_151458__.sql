DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN description_text TEXT;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (1, 'John', 'Doe', 'jdoe@company.com', '2020-01-01');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (2, 'Jane', 'Smith', 'jsmith@company.com', '2020-02-01');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (3, 'Bob', 'Johnson', 'bjohnson@company.com', '2020-03-01');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (1, 'Alice', 'Williams', 'awilliams@company.com', '2020-04-01');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (4, 'Charlie', 'Brown', 'cbrown@company.com', '2020-05-01');

INSERT INTO projects (owner_id, name, description, status) VALUES (1, 'Cloud Migration', 'Migrating legacy apps to cloud', 'active');
INSERT INTO projects (owner_id, name, description, status) VALUES (1, 'Database Refactor', 'Optimizing SQL schemas', 'active');
INSERT INTO projects (owner_id, name, description, status) VALUES (4, 'Mobile App', 'Developing iOS and Android versions', 'planning');

INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (1, 1, 'Architecture Review', 1, 40);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (1, 4, 'Infrastructure Setup', 2, 80);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (2, 1, 'Index Creation', 1, 10);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (3, 4, 'UI Design', 3, 120);

ALTER TABLE employees ALTER COLUMN first_name SET DEFAULT 'Unknown';
ALTER TABLE employees ALTER COLUMN last_name SET DEFAULT 'Unknown';
ALTER TABLE projects ALTER COLUMN name SET DEFAULT 'New Project';
ALTER TABLE project_tasks ALTER COLUMN title SET DEFAULT 'To Be Defined';

CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);

ALTER TABLE employees ADD COLUMN temporary_login_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(50);