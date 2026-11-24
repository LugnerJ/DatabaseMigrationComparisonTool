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
    office_location VARCHAR(255),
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
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    joined_date DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    status VARCHAR(50),
    complexity_score INTEGER,
    completion_percentage INTEGER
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

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building C', 100000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Robert', 'Brown', 'robert.brown@corp.com', 2, 70000);

INSERT INTO projects (title, description, manager_id, priority_level) VALUES ('Alpha System Upgrade', 'Refactoring legacy code', 1, 1);
INSERT INTO projects (title, description, manager_id, priority_level) VALUES ('Market Research', 'Analyzing competitor data', 3, 2);

INSERT INTO project_tasks (project_id, task_name, assigned_to, status, complexity_score, completion_percentage) VALUES (1, 'Database Migration', 2, 'In Progress', 8, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, complexity_score, completion_percentage) VALUES (1, 'API Documentation', 1, 'Pending', 3, 0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, complexity_score, completion_percentage) VALUES (2, 'Survey Collection', 3, 'Completed', 5, 100);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_track VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);

INSERT INTO employees (first_name, last_name, email, department_id, salary, middle_name) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 3, 65000, 'Marie');
INSERT INTO employees (first_name, last_name, email, department_id, salary, middle_name) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 2, 72000, 'Lee');

UPDATE projects SET progress_track = 'ON_TRACK' WHERE title = 'Alpha System Upgrade';
UPDATE projects SET progress_track = 'DELAYED' WHERE title = 'Market Research';

UPDATE project_tasks SET priority_rank = 1 WHERE complexity_score > 7;
UPDATE project_tasks SET priority_rank = 2 WHERE complexity_score <= 7;

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 3, 'Marketing Lead');

ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);

UPDATE departments SET head_of_department = 1 WHERE name = 'Engineering';
UPDATE departments SET head_of_department = 3 WHERE name = 'Marketing';

UPDATE projects SET budget_allocated = 150000.00 WHERE title = 'Alpha System Upgrade';
UPDATE projects SET budget_allocated = 50000.00 WHERE title = 'Market Research';

UPDATE project_tasks SET estimated_hours = 120 WHERE task_name = 'Database Migration';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'API Documentation';
UPDATE project_tasks SET estimated_hours = 60 WHERE task_name = 'Survey Collection';

INSERT INTO employees (first_name, last_name, email, department_id, salary, middle_name) VALUES ('Eve', 'Williams', 'eve.w@corp.com', 1, 88000, 'Ann');
INSERT INTO employees (first_name, last_name, email, department_id, salary, middle_name) VALUES ('Frank', 'Miller', 'frank.m@corp.com', 2, 75000, 'James');

ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);

UPDATE employees SET security_clearance_level = 5 WHERE salary > 90000;
UPDATE employees SET security_clearance_level = 3 WHERE salary <= 90000;

UPDATE departments SET cost_center_code = 'ENG-001' WHERE name = 'Engineering';
UPDATE departments SET cost_center_code = 'MKT-001' WHERE name = 'Marketing';

UPDATE projects SET internal_code = 'PRJ-2023-001' WHERE title = 'Alpha System Upgrade';
UPDATE projects SET internal_code = 'PRJ-2023-002' WHERE title = 'Market Research';