DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user_alpha;
DROP USER IF EXISTS dev_user_beta;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER dev_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user_alpha;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO dev_user_beta;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, 70000, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Diana', 'Evans', 'diana@company.com', 3, 75000, 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Edward', 'Miller', 'edward@company.com', 4, 90000, 'Financial Analyst');

INSERT INTO projects (title, description, budget, status) VALUES ('Cloud Migration', 'Migrating services to AWS', 50000.00, 'in_progress');
INSERT INTO projects (title, description, budget, status) VALUES ('Web Redesign', 'Updating corporate portal', 25000.00, 'planned');
INSERT INTO projects (title, description, budget, status) VALUES ('Mobile App', 'Launch new IOS application', 75000.00, 'in_progress');

INSERT INTO tasks (project_id, assignee_id, title, priority, estimated_hours) VALUES (1, 1, 'Setup VPC', 1, 20);
INSERT INTO tasks (project_id, assignee_id, title, priority, estimated_hours) VALUES (1, 2, 'Database migration', 1, 40);
INSERT INTO tasks (project_id, assignee_id, title, priority, estimated_hours) VALUES (2, 2, 'Design CSS', 2, 15);
INSERT INTO tasks (project_id, assignee_id, title, priority, estimated_hours) VALUES (3, 1, 'API Auth', 1, 30);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Started working on networking.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Let me know if you need help.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Schema looks complex.');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 2, 'Fullstack Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN testing_required BOOLEAN;
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN skill_level INTEGER;
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN effort_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;