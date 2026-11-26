DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    tax_id VARCHAR(50) UNIQUE,
    headquarters_address TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    dept_name VARCHAR(150) NOT NULL,
    manager_name VARCHAR(255),
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    office_floor INTEGER,
    internal_phone_extension VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    project_code VARCHAR(50) UNIQUE NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority_level INTEGER,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    actual_spend NUMERIC(15, 2),
    risk_score INTEGER,
    is_confidential BOOLEAN DEFAULT FALSE,
    owner_email VARCHAR(255),
    notes TEXT
);

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    role_type VARCHAR(50),
    last_login TIMESTAMP,
    account_enabled BOOLEAN DEFAULT TRUE,
    preferences_theme VARCHAR(20),
    language_code VARCHAR(5),
    security_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_in_project VARCHAR(100),
    hours_assigned INTEGER,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_user_id INTEGER REFERENCES users_system(user_id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    tags VARCHAR(255),
    parent_task_id INTEGER REFERENCES project_tasks(task_id),
    severity VARCHAR(50),
    milestone_id INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON companies, company_departments, projects TO analyst_user;

INSERT INTO companies (name, industry, tax_id) VALUES ('Global Tech', 'Software', 'TX-998877');
INSERT INTO company_departments (company_id, dept_name, budget) VALUES (1, 'Development', 500000.00);
INSERT INTO projects (department_id, project_code, title) VALUES (1, 'PRJ-001', 'Cloud Migration');
INSERT INTO users_system (username, email, full_name) VALUES ('jdoe', 'jdoe@example.com', 'John Doe');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 1, 'Architect');
INSERT INTO project_tasks (project_id, task_name, assigned_user_id) VALUES (1, 'Initial Setup', 1);

UPDATE projects SET status = 'IN_PROGRESS', priority_level = 1 WHERE project_code = 'PRJ-001';
UPDATE company_departments SET manager_name = 'Sarah Jenkins' WHERE dept_name = 'Development';
UPDATE users_system SET security_level = 5 WHERE username = 'jdoe';

ALTER TABLE companies ALTER COLUMN industry SET DEFAULT 'General';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;

CREATE INDEX idx_project_code ON projects(project_code);
CREATE INDEX idx_user_email ON users_system(email);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);

INSERT INTO companies (name, industry, tax_id) VALUES ('Data Stream', 'Analytics', 'TX-112233');
INSERT INTO company_departments (company_id, dept_name, budget) VALUES (2, 'Business Intelligence', 250000.00);
INSERT INTO projects (department_id, project_code, title) VALUES (2, 'PRJ-002', 'Data Warehouse');
INSERT INTO users_system (username, email, full_name) VALUES ('asmith', 'asmith@example.com', 'Alice Smith');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (2, 2, 'Analyst');
INSERT INTO project_tasks (project_id, task_name, assigned_user_id) VALUES (2, 'Requirements Gathering', 2);

UPDATE projects SET status = 'PLANNING', priority_level = 2 WHERE project_code = 'PRJ-002';
UPDATE company_departments SET manager_name = 'Bob Ross' WHERE dept_name = 'Business Intelligence';
UPDATE users_system SET security_level = 3 WHERE username = 'asmith';

ALTER TABLE project_members ALTER COLUMN hours_assigned SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN severity SET DEFAULT 'MEDIUM';

CREATE INDEX idx_task_assigned_user ON project_tasks(assigned_user_id);
CREATE INDEX idx_project_department ON projects(department_id);