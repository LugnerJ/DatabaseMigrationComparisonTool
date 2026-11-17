DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE companies (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    registration_number VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(id),
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'planned',
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON companies TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

INSERT INTO companies (name, registration_number) VALUES ('Global Tech Solutions', 'REG-1001');
INSERT INTO departments (company_id, name, budget, location) VALUES (1, 'Engineering', 500000, 'Building A');
INSERT INTO departments (company_id, name, budget, location) VALUES (1, 'Marketing', 200000, 'Building B');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@tech.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@tech.com', 92000);
INSERT INTO projects (department_id, title, status) VALUES (1, 'Cloud Migration', 'active');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Architecture Design', 1);

INSERT INTO companies (name, registration_number) VALUES ('Innovate Corp', 'REG-2002');
INSERT INTO departments (company_id, name, budget, location) VALUES (2, 'Sales', 150000, 'Building C');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Alice', 'Johnson', 'alice.j@innovate.com', 75000);
INSERT INTO projects (department_id, title, status) VALUES (2, 'Q3 Strategy', 'active');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (2, 3, 'Client Outreach', 2);

INSERT INTO companies (name, registration_number) VALUES ('Data Analytics Inc', 'REG-3003');
INSERT INTO departments (company_id, name, budget, location) VALUES (3, 'Data Science', 400000, 'Building D');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Bob', 'Brown', 'bob.b@data.com', 95000);
INSERT INTO projects (department_id, title, status) VALUES (3, 'Neural Network R&D', 'active');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (3, 4, 'Data Cleaning', 1);

INSERT INTO companies (name, registration_number) VALUES ('Creative Studio', 'REG-4004');
INSERT INTO departments (company_id, name, budget, location) VALUES (4, 'Design', 120000, 'Building E');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Charlie', 'Davis', 'charlie.d@studio.com', 65000);
INSERT INTO projects (department_id, title, status) VALUES (4, 'Rebranding', 'active');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (4, 5, 'Logo Sketching', 3);

INSERT INTO companies (name, registration_number) VALUES ('Logistic Corp', 'REG-5005');
INSERT INTO departments (company_id, name, budget, location) VALUES (5, 'Logistics', 300000, 'Building F');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (5, 'Eve', 'White', 'eve.w@logistic.com', 70000);
INSERT INTO projects (department_id, title, status) VALUES (5, 'Supply Chain Opt', 'active');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (5, 6, 'Vendor Audit', 1);

INSERT INTO companies (name, registration_number) VALUES ('Finance Solutions', 'REG-6006');
INSERT INTO departments (company_id, name, budget, location) VALUES (6, 'Accounts', 250000, 'Building G');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (6, 'Frank', 'Black', 'frank.b@finance.com', 88000);
INSERT INTO projects (department_id, title, status) VALUES (6, 'Tax Automation', 'active');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (6, 7, 'Internal Report', 2);

INSERT INTO companies (name, registration_number) VALUES ('Health Systems', 'REG-7007');
INSERT INTO departments (company_id, name, budget, location) VALUES (7, 'Clinical', 600000, 'Building H');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (7, 'Grace', 'Green', 'grace.g@health.com', 98000);
INSERT INTO projects (department_id, title, status) VALUES (7, 'Patient Portal', 'active');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (7, 8, 'Backend Integration', 1);

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE companies ADD COLUMN website VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_members ADD COLUMN assigned_hours INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE companies ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id)