DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    established_date DATE,
    department_head VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    office_code CHAR(5)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    performance_rating SMALLINT,
    is_manager BOOLEAN DEFAULT FALSE,
    office_room_number INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level SMALLINT,
    budget_allocated INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id),
    description TEXT,
    documentation_url VARCHAR(500),
    is_internal BOOLEAN DEFAULT TRUE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_score SMALLINT,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    allocation_percentage INTEGER,
    assignment_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    supervisor_id INTEGER REFERENCES employees(emp_id),
    notes TEXT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON employees TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN remote_allowed BOOLEAN DEFAULT FALSE;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, '2020-01-01', 'Alice Smith', TRUE, 'E001', 'ENG-01', 101);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, '2020-05-15', 'Bob Jones', TRUE, 'M001', 'MKT-01', 102);

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 95000, 1, 'Manager', '555-0101', 5, TRUE, 101, 'Jane', 'Contact 1');
INSERT INTO employees VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2021-02-15', 75000, 1, 'Developer', '555-0102', 4, FALSE, 102, 'Ray', 'Contact 2');

INSERT INTO projects VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 100000, 'In Progress', 1, 'Migrating on-prem to cloud', 'http://wiki.corp', TRUE, 'Alice', '1.0');

INSERT INTO tasks VALUES (501, 101, 'Setup VPC', 2, '2023-02-01', 40, 35, 3, FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'High', NULL);
INSERT INTO tasks VALUES (502, 101, 'Configure Security Groups', 2, '2023-02-15', 20, 0, 2, FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Medium', 501);

INSERT INTO project_assignments VALUES (1001, 101, 2, 'Lead Developer', 100, '2023-01-01', NULL, TRUE, 1, 'Full time allocation', 'Remote', TRUE);