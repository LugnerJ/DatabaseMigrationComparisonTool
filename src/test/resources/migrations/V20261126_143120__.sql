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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    office_location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    phone_number VARCHAR(20),
    job_title VARCHAR(100),
    is_contractor BOOLEAN DEFAULT FALSE,
    years_experience INT,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INT,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT,
    status VARCHAR(50),
    estimated_cost NUMERIC(15, 2),
    client_name VARCHAR(255),
    is_confidential BOOLEAN DEFAULT FALSE,
    created_by VARCHAR(100)
);

CREATE TABLE project_members (
    project_id INT NOT NULL,
    employee_id INT NOT NULL,
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    title VARCHAR(255),
    details TEXT,
    assigned_to INT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INT,
    estimated_hours INT,
    actual_hours INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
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
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget, office_location, manager_name) VALUES ('Engineering', 500000.00, 'Building A', 'Alice Smith');
INSERT INTO departments (name, budget, office_location, manager_name) VALUES ('Marketing', 250000.00, 'Building B', 'Bob Jones');
INSERT INTO departments (name, budget, office_location, manager_name) VALUES ('Human Resources', 100000.00, 'Building C', 'Charlie Brown');
INSERT INTO departments (name, budget, office_location, manager_name) VALUES ('Finance', 300000.00, 'Building D', 'Diana Prince');
INSERT INTO departments (name, budget, office_location, manager_name) VALUES ('Sales', 400000.00, 'Building E', 'Edward Norton');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'jdoe@company.com', '2020-01-15', 85000.00, 'Software Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jsmith@company.com', '2021-03-10', 92000.00, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Mike', 'Ross', 'mross@company.com', '2019-07-22', 75000.00, 'Marketing Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Sarah', 'Connor', 'sconnor@company.com', '2022-11-05', 65000.00, 'HR Coordinator');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (4, 'Bruce', 'Wayne', 'bwayne@company.com', '2018-05-12', 120000.00, 'Financial Analyst');

INSERT INTO projects (department_id, name, status, estimated_cost, client_name) VALUES (1, 'Cloud Migration', 'In Progress', 150000.00, 'Acme Corp');
INSERT INTO projects (department_id, name, status, estimated_cost, client_name) VALUES (2, 'Q4 Campaign', 'Planning', 50000.00, 'Global Media');
INSERT INTO projects (department_id, name, status, estimated_cost, client_name) VALUES (3, 'HR Portal Update', 'Completed', 20000.00, 'Internal');

INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (1, 'Database Schema Setup', 5, 20);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (1, 'API Integration', 8, 40);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (2, 'Social Media Blast', 3, 10);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (3, 'UI Refactoring', 4, 15);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

UPDATE departments SET internal_code = 'ENG01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT01' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'HR01' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'FIN01' WHERE name = 'Finance';
UPDATE departments SET internal_code = 'SAL01' WHERE name = 'Sales';

UPDATE employees SET address = '123 Main St' WHERE id = 1;
UPDATE employees SET address = '456 Oak Ave' WHERE id = 2;
UPDATE employees SET address = '789 Pine Ln' WHERE id = 3;
UPDATE employees SET address = '101 Maple Dr' WHERE id = 4;
UPDATE employees SET address = '202 Cedar Ct' WHERE id = 5;

UPDATE projects SET version_number = 2 WHERE id = 1;
UPDATE project_tasks SET is_flagged = TRUE WHERE complexity_score > 7;

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Coordinator');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Manager');

-- Additional dummy data insertion to ensure complexity and size requirements
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (1, 'Refactor Legacy Code', 9, 100);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (1, 'Testing Phase', 6, 30);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (2, 'Ad Creative', 4, 12);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (2, 'Budget Review', 2, 5);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (3, 'Fix Login Bugs', 3, 8);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (3, 'Policy Update', 2, 4);

ALTER TABLE employees ADD COLUMN rating INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'Medium';

UPDATE departments SET region = 'North' WHERE name = 'Engineering';
UPDATE departments SET region = 'South' WHERE name = 'Marketing';
UPDATE departments SET region = 'West' WHERE name = 'Human Resources';
UPDATE departments SET region = 'East' WHERE name = 'Finance';
UPDATE departments SET region = 'North' WHERE name = 'Sales';

UPDATE employees SET rating = 5 WHERE id = 1;
UPDATE employees SET rating = 5 WHERE id = 2;
UPDATE employees SET rating = 4 WHERE id = 3;
UPDATE employees SET rating = 3 WHERE id = 4;
UPDATE employees SET rating = 5 WHERE id = 5;

UPDATE projects SET audit_trail = 'Initiated by PM' WHERE id = 1;
UPDATE projects SET audit_trail = 'Drafted by MKT' WHERE id = 2;
UPDATE projects SET audit_trail = 'Internal Review' WHERE id = 3;

UPDATE project_tasks SET priority_level = 'High' WHERE complexity_score >= 8;
UPDATE project_tasks SET priority_level = 'Low' WHERE complexity_score <= 2;

ALTER TABLE employees ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN security_level INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;

UPDATE project_tasks SET notes = 'Requires high attention' WHERE priority_level = 'High';
UPDATE project_tasks SET notes = 'Standard task' WHERE priority_level = 'Medium';
UPDATE project_tasks SET notes = 'Minor fix' WHERE priority_level = 'Low';

-- Finalizing database schema structure maintenance
ALTER TABLE employees ALTER COLUMN last_updated SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN security_level SET DEFAULT 1;
ALTER TABLE departments ALTER COLUMN is_deleted SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN priority_level SET DEFAULT 'Medium';