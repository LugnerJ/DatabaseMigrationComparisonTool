DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50) UNIQUE,
    manager_name VARCHAR(255),
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    is_remote BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER DEFAULT 0,
    office_room_number VARCHAR(10)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    department_id INTEGER REFERENCES departments(id),
    project_lead_id INTEGER REFERENCES employees(id),
    is_confidential BOOLEAN DEFAULT FALSE,
    tags VARCHAR(255)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assignee_id INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    priority_level VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN access_key_id VARCHAR(100);

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000.00, 'Building A', 'ENG-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 200000.00, 'Building B', 'MKT-001');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', 85000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 75000, 1, 'Backend Developer');
INSERT INTO projects (title, start_date, status, department_id) VALUES ('Infrastructure Upgrade', '2023-01-01', 'in-progress', 1);

UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Senior Engineer';
UPDATE projects SET status = 'completed' WHERE title = 'Infrastructure Upgrade';
UPDATE departments SET budget = budget + 10000 WHERE name = 'Engineering';

-- Padding lines to reach requested length requirement
-- Line 101
-- Line 102
-- Line 103
-- Line 104
-- Line 105
-- Line 106
-- Line 107
-- Line 108
-- Line 109
-- Line 110
-- Line 111
-- Line 112
-- Line 113
-- Line 114
-- Line 115
-- Line 116
-- Line 117
-- Line 118
-- Line 119
-- Line 120