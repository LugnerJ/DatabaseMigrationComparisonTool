DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    office_location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER CHECK (years_of_experience >= 0),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    total_estimated_hours INTEGER,
    priority_level INTEGER DEFAULT 1,
    client_name VARCHAR(255),
    contract_value NUMERIC(15, 2)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    status VARCHAR(50) DEFAULT 'open',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_description TEXT,
    complexity_score INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(512)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    start_date DATE NOT NULL,
    end_date DATE,
    allocation_percentage INTEGER DEFAULT 100,
    UNIQUE(project_id, employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, code, budget, manager_name, office_location) VALUES ('Engineering', 'ENG', 500000.00, 'Alice Smith', 'Building A');
INSERT INTO departments (name, code, budget, manager_name, office_location) VALUES ('Sales', 'SLS', 200000.00, 'Bob Jones', 'Building B');
INSERT INTO departments (name, code, budget, manager_name, office_location) VALUES ('HR', 'HRD', 100000.00, 'Charlie Brown', 'Building C');
INSERT INTO departments (name, code, budget, manager_name, office_location) VALUES ('Finance', 'FIN', 300000.00, 'Diana Prince', 'Building D');
INSERT INTO departments (name, code, budget, manager_name, office_location) VALUES ('Marketing', 'MKT', 150000.00, 'Evan Wright', 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000.00, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 92000.00, 'Team Lead');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Mark', 'Wilson', 'mwilson@corp.com', '2019-07-10', 70000.00, 'Sales Rep');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Sarah', 'Connor', 'sconnor@corp.com', '2022-02-01', 65000.00, 'HR Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (4, 'Bruce', 'Wayne', 'bwayne@corp.com', '2018-11-12', 120000.00, 'Finance Director');

INSERT INTO projects (department_id, project_name, start_date, status, contract_value) VALUES (1, 'Cloud Migration', '2023-01-01', 'in-progress', 50000.00);
INSERT INTO projects (department_id, project_name, start_date, status, contract_value) VALUES (1, 'Data Security Audit', '2023-02-15', 'planned', 25000.00);
INSERT INTO projects (department_id, project_name, start_date, status, contract_value) VALUES (2, 'Quarterly Expansion', '2023-03-01', 'active', 75000.00);
INSERT INTO projects (department_id, project_name, start_date, status, contract_value) VALUES (5, 'Q4 Campaign', '2023-10-01', 'planned', 40000.00);
INSERT INTO projects (department_id, project_name, start_date, status, contract_value) VALUES (4, 'Annual Audit', '2023-11-01', 'active', 15000.00);

INSERT INTO project_tasks (project_id, task_name, assigned_to, status, estimated_hours) VALUES (1, 'Setup AWS environment', 1, 'in-progress', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, estimated_hours) VALUES (1, 'Backup old DB', 2, 'completed', 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, estimated_hours) VALUES (3, 'Lead outreach', 3, 'open', 100);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, estimated_hours) VALUES (5, 'Consolidate tax logs', 5, 'in-progress', 60);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, estimated_hours) VALUES (2, 'Scan network ports', 1, 'open', 30);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Environment is almost ready.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Migration of base tables complete.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Meeting with client scheduled.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 5, 'Need more access rights.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 1, 'Starting external scan.');

ALTER TABLE projects ADD COLUMN priority_label VARCHAR(20) DEFAULT 'normal';
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_urgency VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_role_description TEXT;
ALTER TABLE projects ADD COLUMN current_phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN foundation_date DATE;

UPDATE projects SET priority_label = 'high' WHERE priority_level > 2;
UPDATE employees SET office_building = 'Building A' WHERE department_id = 1;
UPDATE task_comments SET importance_level = 2 WHERE comment_text LIKE '%urgent%';
UPDATE departments SET foundation_date = '2010-01-01' WHERE id = 1;
UPDATE projects SET current_phase = 'Implementation' WHERE status = 'in-progress';
UPDATE project_tasks SET priority_urgency = 'P1' WHERE complexity_score > 8;
UPDATE employees SET emergency_contact_name = 'Jane Doe' WHERE first_name = 'John';
UPDATE projects SET is_confidential = TRUE WHERE project_name LIKE '%Security%';
UPDATE departments SET tax_id = 'TAX-001' WHERE code = 'ENG';
UPDATE projects SET current_phase = 'Planning' WHERE status = 'planned';

ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5) DEFAULT 'USD';
ALTER TABLE departments ADD COLUMN region VARCHAR(50) DEFAULT 'North';
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE employees ADD COLUMN last_performance_review DATE;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);