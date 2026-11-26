DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_lead;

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
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    completion_percentage INTEGER,
    notes TEXT,
    priority_level INTEGER,
    dependency_task_id INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO project_lead;
GRANT SELECT ON employees TO project_lead;
GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_lead;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building E', 150000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'jdoe@company.com', 1, '2020-01-10', 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jsmith@company.com', 1, '2021-03-15', 88000, 'Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Brown', 'abrown@company.com', 2, '2019-11-20', 75000, 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Wilson', 'bwilson@company.com', 4, '2022-05-01', 70000, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Davis', 'cdavis@company.com', 3, '2018-07-22', 80000, 'HR Manager');

INSERT INTO projects (title, description, start_date, manager_id, status, priority, budget_allocated) VALUES ('Migration Project', 'Cloud migration', '2023-01-01', 1, 'In Progress', 1, 100000.00);
INSERT INTO projects (title, description, start_date, manager_id, status, priority, budget_allocated) VALUES ('Q3 Campaign', 'Global branding', '2023-07-01', 3, 'Planned', 2, 50000.00);
INSERT INTO projects (title, description, start_date, manager_id, status, priority, budget_allocated) VALUES ('ERP Upgrade', 'Internal tool update', '2023-09-01', 5, 'Pending', 3, 75000.00);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Manager');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, priority_level) VALUES (1, 'Schema design', 1, '2023-02-01', 100, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, priority_level) VALUES (1, 'Data migration', 2, '2023-03-01', 50, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, priority_level) VALUES (2, 'Asset creation', 3, '2023-08-01', 10, 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET region = 'North America', risk_score = 5, security_level = 'High' WHERE id = 1;
UPDATE projects SET region = 'EMEA', risk_score = 2, security_level = 'Low' WHERE id = 2;
UPDATE projects SET region = 'APAC', risk_score = 8, security_level = 'Medium' WHERE id = 3;

ANALYZE departments;
ANALYZE employees;
ANALYZE projects;
ANALYZE project_members;
ANALYZE project_tasks;

COMMENT ON TABLE departments IS 'Organizational divisions';
COMMENT ON TABLE employees IS 'All staff details';
COMMENT ON TABLE projects IS 'Active and historical projects';
COMMENT ON TABLE project_tasks IS 'Granular task items per project';

COMMIT;