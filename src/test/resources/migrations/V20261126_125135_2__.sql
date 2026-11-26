DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT DEFAULT 1,
    description TEXT,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    comment_text TEXT NOT NULL,
    author_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'London');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Berlin');

INSERT INTO employees (department_id, first_name, last_name, email, job_title, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 'Senior Developer', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, job_title, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 'DevOps Engineer', 105000);
INSERT INTO employees (department_id, first_name, last_name, email, job_title, salary) VALUES (2, 'Alice', 'Brown', 'alice.brown@corp.com', 'Marketing Lead', 85000);

INSERT INTO projects (name, start_date, end_date, priority, status) VALUES ('Migration Alpha', '2023-01-01', '2023-12-31', 5, 'in-progress');
INSERT INTO projects (name, start_date, end_date, priority, status) VALUES ('Cloud Shift', '2024-02-01', '2024-06-30', 4, 'planned');

INSERT INTO tasks (project_id, assigned_to, title, description, deadline) VALUES (1, 1, 'Database Schema Update', 'Upgrade tables to v2', '2023-05-20 17:00:00');
INSERT INTO tasks (project_id, assigned_to, title, description, deadline) VALUES (1, 2, 'API Refactoring', 'Clean up endpoints', '2023-06-15 17:00:00');

INSERT INTO task_comments (task_id, comment_text, author_name) VALUES (1, 'Started working on migrations', 'John Doe');
INSERT INTO task_comments (task_id, comment_text, author_name) VALUES (1, 'Please review PR #101', 'John Doe');
INSERT INTO task_comments (task_id, comment_text, author_name) VALUES (2, 'Blocked by authentication service', 'Jane Smith');

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Systems Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 3, 'Project Coordinator');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN manager_id INT REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN head_of_department INT REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE task_comments ADD COLUMN likes_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_floor INT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN hours_spent INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN complexity_score INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachments_url TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level INT DEFAULT 1;
ALTER TABLE employees ADD COLUMN office_desk_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_id INT;
ALTER TABLE tasks ADD COLUMN blockers_list TEXT;
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE project_assignments ADD COLUMN notification_pref BOOLEAN DEFAULT TRUE;