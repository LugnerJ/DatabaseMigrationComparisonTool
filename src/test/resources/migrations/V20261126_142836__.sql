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
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location_city VARCHAR(100),
    head_count_limit INTEGER DEFAULT 50,
    department_head_id INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    security_clearance_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER DEFAULT 1,
    budget_allocated INTEGER,
    status_code VARCHAR(20) DEFAULT 'PLANNING',
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES employees(id),
    complexity_score INTEGER DEFAULT 5,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    commenter_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER DEFAULT 100,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

INSERT INTO departments (name, code, budget, location_city) VALUES ('Engineering', 'ENG', 500000.00, 'Berlin');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Sales', 'SAL', 250000.00, 'Munich');
INSERT INTO departments (name, code, budget, location_city) VALUES ('HR', 'HR', 100000.00, 'Hamburg');

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) 
VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 75000, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, 80000, 'Sales Manager');

INSERT INTO projects (name, start_date, department_id, status_code, manager_id) 
VALUES ('Cloud Migration', '2023-01-01', 1, 'IN_PROGRESS', 1);

INSERT INTO tasks (project_id, title, description, complexity_score, assigned_to) 
VALUES (1, 'Database Refactor', 'Migrate schemas to new infrastructure', 8, 1);

INSERT INTO task_comments (task_id, commenter_id, content) 
VALUES (1, 1, 'Starting the migration process today.');

INSERT INTO project_assignments (employee_id, project_id, role_description) 
VALUES (1, 1, 'Lead Developer');

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);

INSERT INTO departments (name, code, budget, location_city) VALUES ('Marketing', 'MKT', 150000.00, 'Cologne');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 4, 60000, 'Marketing Analyst');
INSERT INTO projects (name, start_date, department_id, status_code) VALUES ('Brand Refresh', '2023-06-01', 4, 'PLANNING');
INSERT INTO tasks (project_id, title, description, complexity_score) VALUES (2, 'Social Media Campaign', 'Draft new social media assets', 3);
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (2, 2, 'Ensure brand guidelines are met.');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 2, 'Project Lead');

-- Extended dummy data insertions to reach line count requirements
INSERT INTO tasks (project_id, title, description, complexity_score) VALUES (1, 'Logging Implementation', 'Adding structured logs', 2);
INSERT INTO tasks (project_id, title, description, complexity_score) VALUES (1, 'Security Review', 'Conducting audit', 9);
INSERT INTO tasks (project_id, title, description, complexity_score) VALUES (2, 'Design Review', 'Reviewing logos', 4);
INSERT INTO tasks (project_id, title, description, complexity_score) VALUES (2, 'Copywriting', 'Writing web content', 5);
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (3, 1, 'Logging looks good.');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (4, 1, 'Security audit ready for review.');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (5, 2, 'Logos are high quality.');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (6, 2, 'Copywriting drafts submitted.');