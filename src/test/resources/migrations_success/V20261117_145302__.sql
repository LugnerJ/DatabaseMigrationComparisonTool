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
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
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
    title VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    due_date TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@company.com', 2, 70000);

INSERT INTO projects (title, description, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', 'In Progress');
INSERT INTO projects (title, description, status) VALUES ('Marketing Revamp', 'Redesign website branding', 'Planning');

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Inventory Hardware', 1, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup Virtual Private Cloud', 2, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Logo Design', 1, 15);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Cloud Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Marketing Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;

INSERT INTO departments (name, budget, head_of_department, floor_number) VALUES ('Sales', 300000.00, 'Robert Salesman', 2);
INSERT INTO projects (title, description, status, priority_level) VALUES ('Global Sales Expansion', 'Enter European markets', 'Active', 1);

UPDATE employees SET phone_number = '555-0101', office_location = 'Building A' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102', office_location = 'Building A' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103', office_location = 'Building B' WHERE id = 3;

UPDATE projects SET priority_level = 2, last_updated = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE projects SET priority_level = 3, last_updated = CURRENT_TIMESTAMP WHERE id = 2;

DELETE FROM project_tasks WHERE estimated_hours < 10;
DELETE FROM departments WHERE name = 'Human Resources' AND budget < 100000;

ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';

ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_members RENAME COLUMN last_name TO surname;

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;

UPDATE staff_members SET given_name = 'Johnny' WHERE given_name = 'John';
UPDATE projects SET budget_estimate = 100000.00 WHERE id = 1;

INSERT INTO staff_members (given_name, surname, email, department_id, salary) VALUES ('Michael', 'Scott', 'm.scott@company.com', 3, 65000);

ALTER TABLE staff_members ADD COLUMN security_clearance_level INTEGER;
UPDATE staff_members SET security_clearance_level = 1 WHERE salary > 80000;
UPDATE staff_members SET security_clearance_level = 0 WHERE salary <= 80000;

ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
UPDATE projects SET internal_code = 'PROJ-001' WHERE id = 1;
UPDATE projects SET internal_code = 'PROJ-002' WHERE id = 2;

ALTER TABLE staff_members ADD COLUMN hire_year INTEGER;
UPDATE staff_members SET hire_year = 2023 WHERE hire_date IS NOT NULL;

ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_spent INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
UPDATE project_tasks SET complexity_score = 5 WHERE estimated_hours > 30;
UPDATE project_tasks SET complexity_score = 3 WHERE estimated_hours <= 30;

ALTER TABLE departments ADD COLUMN building_code VARCHAR(5);
UPDATE departments SET building_code = 'B01' WHERE id = 1;
UPDATE departments SET building_code = 'B02' WHERE id = 2;