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
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id),
    completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00), ('Marketing', 250000.00), ('Sales', 300000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES 
('Alice', 'Smith', 'alice@example.com', '2020-01-15', 1, 95000),
('Bob', 'Johnson', 'bob@example.com', '2019-05-20', 1, 88000),
('Charlie', 'Davis', 'charlie@example.com', '2021-03-10', 2, 75000),
('Diana', 'Miller', 'diana@example.com', '2018-11-02', 3, 82000),
('Edward', 'Wilson', 'edward@example.com', '2022-07-22', 1, 92000),
('Fiona', 'Moore', 'fiona@example.com', '2020-09-12', 2, 70000),
('George', 'Taylor', 'george@example.com', '2023-01-05', 3, 65000),
('Hannah', 'Anderson', 'hannah@example.com', '2017-04-18', 1, 105000),
('Ian', 'Thomas', 'ian@example.com', '2021-06-30', 2, 68000),
('Julia', 'Jackson', 'julia@example.com', '2022-02-14', 3, 72000);

INSERT INTO projects (title, description, start_date, manager_id, status) VALUES 
('Cloud Migration', 'Moving internal systems to AWS', '2023-01-01', 1, 'in-progress'),
('Q3 Marketing Campaign', 'Social media outreach', '2023-07-01', 3, 'planned'),
('CRM Update', 'Upgrading the Sales CRM software', '2023-03-15', 4, 'in-progress');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, notes) VALUES 
(1, 'Audit legacy DB', 5, 2, 'Focus on sensitive fields'),
(1, 'Design new Schema', 4, 5, 'Modular approach required'),
(2, 'Define target audience', 3, 6, 'Use demographic data'),
(2, 'Create ad assets', 2, 9, 'Include branding guidelines'),
(3, 'Data backup', 5, 4, 'Required before schema migration'),
(3, 'Vendor API integration', 4, 10, 'Use REST protocols'),
(1, 'Migrate User Tables', 5, 8, 'High priority data'),
(2, 'Launch FB ads', 3, 3, 'Budget allocation needed'),
(3, 'Train sales team', 2, 7, 'Document standard procedures'),
(1, 'Documentation', 1, 2, 'Maintain internal wiki');

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_id INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN verification_status BOOLEAN;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);