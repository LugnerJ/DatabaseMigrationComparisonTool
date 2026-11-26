DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_level INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE,
    project_name VARCHAR(255),
    start_date DATE,
    estimated_end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;
GRANT SELECT ON task_comments TO intern_user;
GRANT SELECT ON project_assignments TO intern_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000, TRUE, CURRENT_TIMESTAMP, 'ENG-001');
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 1000000, TRUE, CURRENT_TIMESTAMP, 'HR-001');

INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 5, 1, 'Senior Developer', '555-0101');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', '2021-03-22', 4, 1, 'DevOps Engineer', '555-0102');

INSERT INTO projects VALUES (1, 'PRJ-2024-A', 'Cloud Migration', '2024-01-01', '2024-12-31', 1, 1, 101);
INSERT INTO projects VALUES (2, 'PRJ-2024-B', 'HR Portal', '2024-02-01', '2024-06-30', 2, 2, 101);

INSERT INTO project_tasks VALUES (5001, 1, 'Database Schema Design', 101, '2024-02-15 17:00:00', 'In Progress', 10);
INSERT INTO project_tasks VALUES (5002, 1, 'API Integration', 102, '2024-03-01 17:00:00', 'Pending', 8);

INSERT INTO task_comments VALUES (9001, 5001, 'Need to review foreign keys', 101, CURRENT_TIMESTAMP, TRUE);
INSERT INTO task_comments VALUES (9002, 5002, 'Waiting for API docs', 102, CURRENT_TIMESTAMP, TRUE);

INSERT INTO project_assignments VALUES (7001, 1, 101, 'Lead Architect', 160, '2024-01-01');
INSERT INTO project_assignments VALUES (7002, 1, 102, 'Systems Engineer', 120, '2024-01-01');

INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 2000000, TRUE, CURRENT_TIMESTAMP, 'MKT-001');
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 3000000, TRUE, CURRENT_TIMESTAMP, 'SLS-001');
INSERT INTO departments VALUES (5, 'Legal', 'Building E', 500000, TRUE, CURRENT_TIMESTAMP, 'LGL-001');
INSERT INTO departments VALUES (6, 'Operations', 'Building F', 4000000, TRUE, CURRENT_TIMESTAMP, 'OPS-001');
INSERT INTO departments VALUES (7, 'Research', 'Building G', 6000000, TRUE, CURRENT_TIMESTAMP, 'RSH-001');
INSERT INTO departments VALUES (8, 'Support', 'Building H', 750000, TRUE, CURRENT_TIMESTAMP, 'SUP-001');
INSERT INTO departments VALUES (9, 'Finance', 'Building I', 1500000, TRUE, CURRENT_TIMESTAMP, 'FIN-001');
INSERT INTO departments VALUES (10, 'Security', 'Building J', 2500000, TRUE, CURRENT_TIMESTAMP, 'SEC-001');

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);

ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN address_line_1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_line_2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN employment_status VARCHAR(50);