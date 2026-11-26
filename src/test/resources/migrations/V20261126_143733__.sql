DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS locations;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    country_code VARCHAR(2) NOT NULL,
    postal_code VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_id INTEGER REFERENCES locations(location_id),
    budget NUMERIC(15, 2),
    manager_id INTEGER,
    status_flag INTEGER DEFAULT 1
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100),
    is_contractor BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER DEFAULT 1,
    project_code VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50) DEFAULT 'TODO',
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE locations TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;

GRANT SELECT ON TABLE locations TO project_viewer;
GRANT SELECT ON TABLE departments TO project_viewer;
GRANT SELECT ON TABLE employees TO project_viewer;
GRANT SELECT ON TABLE projects TO project_viewer;
GRANT SELECT ON TABLE project_members TO project_viewer;
GRANT SELECT ON TABLE project_tasks TO project_viewer;

INSERT INTO locations VALUES (1, 'Headquarters', 'US', '10001', TRUE, CURRENT_TIMESTAMP);
INSERT INTO locations VALUES (2, 'Branch Office', 'DE', '10115', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (10, 'Development', 1, 500000.00, 101, 1);
INSERT INTO departments VALUES (20, 'Research', 2, 250000.00, 201, 1);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-01', 10, 85000, 'Manager', FALSE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-15', 10, 75000, 'Developer', FALSE);
INSERT INTO employees VALUES (201, 'Karl', 'Muller', 'kmueller@corp.com', '2019-06-20', 20, 90000, 'Researcher', FALSE);
INSERT INTO projects VALUES (1001, 'Project Alpha', '2023-01-01', '2023-12-31', 10, 1, 'PA-001');
INSERT INTO projects VALUES (1002, 'Project Beta', '2023-02-01', '2024-02-01', 20, 2, 'PB-002');
INSERT INTO project_members VALUES (1, 1001, 101, 'Lead', '2023-01-01');
INSERT INTO project_members VALUES (2, 1001, 102, 'Developer', '2023-01-05');
INSERT INTO project_tasks VALUES (5001, 1001, 'Setup DB', 'Initialize schema', 102, 'DONE', '2023-01-10 17:00:00', 10, 8, 'High');
INSERT INTO project_tasks VALUES (5002, 1001, 'Define API', 'Draft swagger specs', 102, 'IN_PROGRESS', '2023-01-20 17:00:00', 40, 20, 'Medium');
INSERT INTO project_tasks VALUES (5003, 1002, 'Literature Review', 'Survey journals', 201, 'TODO', '2023-02-15 17:00:00', 100, 0, 'Low');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE locations ADD COLUMN state_province VARCHAR(100);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN role_description SET DEFAULT 'Associate';
ALTER TABLE locations ALTER COLUMN location_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(200);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(500);
ALTER TABLE project_members ALTER COLUMN role_description TYPE VARCHAR(255);
ALTER TABLE locations ALTER COLUMN location_name TYPE VARCHAR(500);