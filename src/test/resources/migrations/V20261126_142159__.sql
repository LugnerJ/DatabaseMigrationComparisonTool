DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS dev_team_lead;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO dev_team_lead;
GRANT SELECT ON employees TO dev_team_lead;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_team_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_team_lead;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 1000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 2500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 3000000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 88000, 'DevOps Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 75000, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('David', 'Davis', 'david@company.com', 4, 82000, 'Sales Manager');

INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Database Migration', 'Migrate to PostgreSQL 16', '2023-01-01', 1, 'in-progress');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Website Redesign', 'Revamp company portal', '2023-03-15', 2, 'planned');

INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours) VALUES (1, 'Schema Design', 3, 1, 40);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours) VALUES (1, 'Data Migration', 3, 2, 80);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours) VALUES (1, 'Performance Testing', 2, 1, 30);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours) VALUES (2, 'Frontend Mockups', 1, 2, 50);

ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50) DEFAULT 'general';
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN notes TEXT;

INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours, description) VALUES (2, 'API Integration', 2, 1, 100, 'Connect frontend to legacy backend');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours, description) VALUES (2, 'SEO Optimization', 1, 2, 20, 'Improve meta tags');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours, description) VALUES (1, 'Documentation', 1, 1, 15, 'Drafting user manuals');

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'completed' WHERE id = 1 AND end_date < CURRENT_DATE;
UPDATE project_tasks SET priority = 5 WHERE estimated_hours > 50;

DELETE FROM project_tasks WHERE project_id IN (SELECT id FROM projects WHERE status = 'archived');
DELETE FROM project_members WHERE project_id IS NULL;