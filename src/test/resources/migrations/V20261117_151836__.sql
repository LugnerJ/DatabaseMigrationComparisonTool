DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    budget_allocated INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    commented_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;
INSERT INTO departments (department_name, budget) VALUES ('Engineering', 500000);
INSERT INTO departments (department_name, budget) VALUES ('Human Resources', 100000);
INSERT INTO departments (department_name, budget) VALUES ('Sales', 250000);
INSERT INTO departments (department_name, budget) VALUES ('Marketing', 300000);
INSERT INTO departments (department_name, budget) VALUES ('Finance', 200000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Robert', 'Brown', 'robert.b@corp.com', 2, 65000);
INSERT INTO projects (project_name, priority, budget_allocated) VALUES ('Database Migration', 1, 50000);
INSERT INTO projects (project_name, priority, budget_allocated) VALUES ('Frontend Refactor', 2, 75000);
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Schema Design', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Query Optimization', 'in_progress');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Design System', 'pending');
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (1, 'Schema looks solid.', 1);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (2, 'Still working on indices.', 2);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'DBA');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 2, 'UI Designer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'open';
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'internal';
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
INSERT INTO departments (department_name, budget, internal_code) VALUES ('Operations', 150000, 'OPS');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Williams', 'alice.w@corp.com', 3, 72000);
INSERT INTO projects (project_name, priority, budget_allocated, status) VALUES ('Cloud Migration', 1, 120000, 'planned');
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (3, 'Infrastructure Setup', 'pending', 40);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (3, 'Needs approval from Finance.', 1);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 3, 'Project Coordinator');
COMMIT;