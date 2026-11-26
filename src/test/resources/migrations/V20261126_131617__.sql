DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS qa_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    manager_id INT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INT REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    description TEXT,
    priority INT,
    due_date TIMESTAMP
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE task_assignments (
    task_id INT REFERENCES tasks(id),
    employee_id INT REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (task_id, employee_id)
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER qa_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO dev_user;

GRANT SELECT ON departments TO qa_user;
GRANT SELECT ON employees TO qa_user;
GRANT SELECT ON projects TO qa_user;
GRANT SELECT ON tasks TO qa_user;
GRANT SELECT ON project_members TO qa_user;
GRANT SELECT ON task_assignments TO qa_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 1000000);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 500000);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 750000);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', 2, 80000);

INSERT INTO projects (title, status, owner_id) VALUES ('Migration Alpha', 'Active', 1);
INSERT INTO projects (title, status, owner_id) VALUES ('Campaign Beta', 'Pending', 2);

INSERT INTO tasks (project_id, description, priority) VALUES (1, 'Schema Design', 1);
INSERT INTO tasks (project_id, description, priority) VALUES (1, 'Data Migration', 2);
INSERT INTO tasks (project_id, description, priority) VALUES (2, 'Email Blast', 3);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Coordinator');

INSERT INTO task_assignments (task_id, employee_id) VALUES (1, 1);
INSERT INTO task_assignments (task_id, employee_id) VALUES (2, 2);
INSERT INTO task_assignments (task_id, employee_id) VALUES (3, 3);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
ALTER TABLE departments ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE task_assignments ADD COLUMN hours_spent NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN tag_list TEXT;
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE departments ADD COLUMN primary_contact_id INT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_members ADD COLUMN access_level INT;
ALTER TABLE task_assignments ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operating_region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN effort_estimate_hours INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN vacation_days_left INT;
ALTER TABLE project_members ADD COLUMN feedback TEXT;
ALTER TABLE task_assignments ADD COLUMN peer_reviewed_by INT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_code_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255)