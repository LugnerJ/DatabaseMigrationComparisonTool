DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(20) DEFAULT 'todo'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commented_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_user;

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('HR', 'Chicago', 150000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Sales', 'Austin', 300000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Finance', 'Boston', 200000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000.00, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2019-03-22', 75000.00, 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 1, '2021-06-10', 92000.00, 'DevOps Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) VALUES ('Bob', 'Brown', 'bob.b@corp.com', 3, '2022-09-01', 60000.00, 'HR Coordinator');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 4, '2023-01-12', 55000.00, 'Sales Representative');

INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Cloud Migration', '2023-10-01', 'in-progress', 5);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Q4 Marketing Campaign', '2023-11-01', 'planning', 3);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Internal Portal Revamp', '2023-12-01', 'not-started', 2);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Salary Audit', '2024-01-01', 'not-started', 4);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Client Outreach', '2024-02-01', 'not-started', 3);

INSERT INTO tasks (project_id, task_name, assigned_to, status, estimated_hours) VALUES (1, 'Database Schema Design', 1, 'completed', 40);
INSERT INTO tasks (project_id, task_name, assigned_to, status, estimated_hours) VALUES (1, 'Load Balancer Configuration', 3, 'in-progress', 20);
INSERT INTO tasks (project_id, task_name, assigned_to, status, estimated_hours) VALUES (2, 'Design Social Media Ads', 2, 'todo', 15);
INSERT INTO tasks (project_id, task_name, assigned_to, status, estimated_hours) VALUES (3, 'Frontend UI Wireframes', 1, 'todo', 30);
INSERT INTO tasks (project_id, task_name, assigned_to, status, estimated_hours) VALUES (5, 'Prepare Cold Call Script', 5, 'todo', 10);

INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (1, 'Schema looks solid.', 3);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (2, 'Waiting on networking team.', 1);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (3, 'Need brand assets first.', 2);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (4, 'Focus on accessibility.', 1);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (5, 'Keep it concise.', 5);

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Tech Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 3, 'DevOps');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 2, 'Manager');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 1, 'Fullstack Dev');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (5, 5, 'Sales Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN department_head INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(10) DEFAULT 'low';
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE projects ADD COLUMN external_client_id INTEGER;
ALTER TABLE tasks ADD COLUMN last_reviewed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;