DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_allocated NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(50),
    salary_level INTEGER,
    access_level INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    status VARCHAR(20),
    priority_rank INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    description TEXT,
    estimated_hours INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    tags TEXT[],
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    sentiment_score FLOAT,
    is_pinned BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE,
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN internal_priority VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN metadata_info TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_requirement VARCHAR(50);

INSERT INTO departments (department_name, location_code, budget_allocated) VALUES ('Engineering', 'NYC-01', 500000.00);
INSERT INTO departments (department_name, location_code, budget_allocated) VALUES ('Human Resources', 'NYC-02', 150000.00);
INSERT INTO departments (department_name, location_code, budget_allocated) VALUES ('Marketing', 'LAX-01', 300000.00);
INSERT INTO departments (department_name, location_code, budget_allocated) VALUES ('Sales', 'CHI-01', 450000.00);
INSERT INTO departments (department_name, location_code, budget_allocated) VALUES ('Finance', 'NYC-03', 200000.00);

INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('John', 'Doe', 'j.doe@company.com', 1, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Jane', 'Smith', 'j.smith@company.com', 1, 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Johnson', 'a.j@company.com', 2, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Bob', 'Brown', 'b.b@company.com', 3, 'Marketing Head');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Charlie', 'Davis', 'c.d@company.com', 4, 'Sales Lead');

INSERT INTO projects (project_name, status, priority_rank, manager_id) VALUES ('Alpha Phase', 'In Progress', 1, 1);
INSERT INTO projects (project_name, status, priority_rank, manager_id) VALUES ('Beta Rollout', 'Planning', 2, 2);
INSERT INTO projects (project_name, status, priority_rank, manager_id) VALUES ('Client Portal', 'Completed', 1, 1);
INSERT INTO projects (project_name, status, priority_rank, manager_id) VALUES ('Legacy Migration', 'On Hold', 3, 2);
INSERT INTO projects (project_name, status, priority_rank, manager_id) VALUES ('Cloud Infra', 'Active', 1, 1);

INSERT INTO tasks (project_id, task_name, assigned_to, completion_percentage, complexity_score) VALUES (1, 'Setup Repo', 1, 100, 2);
INSERT INTO tasks (project_id, task_name, assigned_to, completion_percentage, complexity_score) VALUES (1, 'CI/CD Pipeline', 2, 80, 5);
INSERT INTO tasks (project_id, task_name, assigned_to, completion_percentage, complexity_score) VALUES (2, 'Design Mockups', 2, 50, 3);
INSERT INTO tasks (project_id, task_name, assigned_to, completion_percentage, complexity_score) VALUES (3, 'Auth Implementation', 1, 100, 8);
INSERT INTO tasks (project_id, task_name, assigned_to, completion_percentage, complexity_score) VALUES (5, 'Provision Servers', 1, 20, 7);

INSERT INTO task_comments (task_id, author_id, comment_text, sentiment_score) VALUES (1, 1, 'Repo is ready.', 0.9);
INSERT INTO task_comments (task_id, author_id, comment_text, sentiment_score) VALUES (2, 2, 'Waiting on tokens.', -0.1);
INSERT INTO task_comments (task_id, author_id, comment_text, sentiment_score) VALUES (3, 2, 'Design looks great!', 1.0);
INSERT INTO task_comments (task_id, author_id, comment_text, sentiment_score) VALUES (4, 1, 'Auth secured.', 0.95);
INSERT INTO task_comments (task_id, author_id, comment_text, sentiment_score) VALUES (5, 1, 'Cloud provider latency issues.', -0.5);

INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (1, 1, 'Backend Lead', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (1, 2, 'DevOps Engineer', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (2, 2, 'Frontend Lead', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (3, 1, 'Backend Engineer', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (5, 1, 'Lead Architect', TRUE);

ALTER TABLE employees ADD COLUMN department_history TEXT[];
ALTER TABLE projects ADD COLUMN metadata_blob TEXT;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE departments ADD COLUMN region_name VARCHAR(50);