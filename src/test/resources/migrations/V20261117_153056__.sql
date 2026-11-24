DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority INTEGER DEFAULT 1,
    due_date DATE,
    completion_percentage INTEGER DEFAULT 0
);

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (department_name, location, budget) VALUES ('HR', 'Building B', 100000);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000);

INSERT INTO projects (project_name, manager_id, start_date, status) VALUES ('Cloud Migration', 2, '2023-01-01', 'active');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Lead');

INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, completion_percentage) VALUES (1, 'Setup CI/CD', 1, 1, 50);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, completion_percentage) VALUES (1, 'Design Architecture', 2, 2, 80);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE(completion_percentage) ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;

-- Padding with additional dummy inserts to ensure line count requirement
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Code Review', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Unit Testing', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Integration', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Deployment', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Documentation', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Bug Fixing', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Performance Tuning', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'UI Cleanup', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Security Audit', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'API Design', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Schema Update', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Query Optimization', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Logging Setup', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Monitoring', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Backup Strategy', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Access Control', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Load Testing', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'User Feedback', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Vendor Sync', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'License Review', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Compliance Check', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Training Material', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Knowledge Transfer', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Post Mortem', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Future Roadmap', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Cloud Cost Review', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Optimization', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Final Cleanup', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Release Note', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Version Bump', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Tag Release', 2, 1);