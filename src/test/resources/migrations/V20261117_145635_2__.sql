DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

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
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date DATE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, tasks, task_comments TO manager_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Database Migration', 'Migrate legacy data', '2023-01-01', 1, 'IN_PROGRESS');
INSERT INTO tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'Design Schema', 1, 40);
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Ensure compatibility with PostgreSQL 16');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(20);

INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Charlie', 'Davis', 'charlie@company.com', 3, '2022-05-10');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Marketing Campaign', 'Social media launch', '2023-06-01', 2, 'PLANNED');
INSERT INTO tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (2, 3, 'Content Creation', 2, 20);
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (2, 3, 'Reviewing copy');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Content Strategist');

ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);

INSERT INTO departments (name, office_location, budget, department_code) VALUES ('Finance', 'Building D', 750000.00, 'FIN01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Diana', 'Prince', 'diana@company.com', 4, '2019-11-01');
INSERT INTO tasks (project_id, assigned_to, task_name, priority, estimated_hours, complexity_level) VALUES (1, 3, 'Documentation', 3, 10, 'LOW');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Documenting all constraints');

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;

INSERT INTO departments (name, office_location, budget, department_code) VALUES ('Sales', 'Building E', 300000.00, 'SAL01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Evan', 'Wright', 'evan@company.com', 5, '2023-02-20');
INSERT INTO tasks (project_id, assigned_to, task_name, priority, estimated_hours, complexity_level) VALUES (2, 1, 'Final Review', 1, 5, 'HIGH');

ALTER TABLE projects ADD COLUMN approved_by INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;

INSERT INTO projects (title, description, start_date, manager_id, status, version_number, priority_score, objective, cost_center, risk_level, completion_percentage) 
VALUES ('Research', 'Market analysis', '2023-09-01', 3, 'OPEN', 1, 5, 'Find new trends', 'RSCH-001', 'LOW', 0);
INSERT INTO tasks (project_id, assigned_to, task_name, priority, estimated_hours, complexity_level, created_at, updated_at) 
VALUES (3, 3, 'Data Gathering', 2, 60, 'MEDIUM', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO task_comments (task_id, employee_id, comment_text, is_flagged) VALUES (3, 1, 'Looking good', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_remote) VALUES (3, 3, 'Research Lead', TRUE);

ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, birth_date) 
VALUES ('Frank', 'Castle', 'frank@company.com', 1, '2021-09-09', '1990-05-05');
INSERT INTO tasks (project_id, assigned_to, task_name, priority, estimated_hours, complexity_level, created_at, updated_at) 
VALUES (1, 4, 'Testing', 1, 30, 'HIGH', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO task_comments (task_id, employee_id, comment_text, is_flagged) VALUES (1, 4, 'Passed all tests', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_remote) VALUES (1, 4, 'QA Engineer', FALSE);

ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);

INSERT INTO departments (name, office_location, budget, department_code, active_status, region) 
VALUES ('Legal', 'Building F', 400000.00, 'LEG01', TRUE, 'North');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, birth_date) 
VALUES ('Grace', 'Hopper', 'grace@company.com', 6, '2018-07-07', '1985-12-12');
INSERT INTO tasks (project_id, assigned_to, task_name, priority, estimated_hours, complexity_level, created_at, updated_at, tags) 
VALUES (3, 5, 'Legal Review', 1, 15, 'HIGH', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'urgent,legal');
INSERT INTO task_comments (task_id, employee_id, comment_text, is_flagged) VALUES (3, 5, 'Approval granted', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_remote) VALUES (3, 5, 'Compliance Officer', TRUE);

ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;

INSERT INTO projects (title, description, start_date, manager_id, status, version_number, priority_score, objective, cost_center, risk_level, completion_percentage, category) 
VALUES ('System Update', 'OS upgrades', '2023-11-01', 1, 'OPEN', 1, 8, 'Maintain stability', 'IT-001', 'MEDIUM', 10, 'Infrastructure');
INSERT INTO tasks (project_id, assigned_to, task_name, priority, estimated_hours, complexity_level, created_at, updated_at, tags, review_required) 
VALUES (4, 1, 'Patching', 1, 20, 'HIGH', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'infrastructure', TRUE);
INSERT INTO task_comments (task_id, employee_id, comment_text, is_flagged) VALUES (4, 1, 'Starting update', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_remote) VALUES (4, 1, 'Lead Architect', FALSE)