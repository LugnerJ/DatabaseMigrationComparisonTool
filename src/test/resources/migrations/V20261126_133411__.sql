DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER,
    estimated_hours INTEGER,
    due_date DATE
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    joined_at DATE
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('John', 'Doe', 1, 'john.doe@example.com', 85000);
INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('Jane', 'Smith', 1, 'jane.smith@example.com', 92000);
INSERT INTO projects (title, status) VALUES ('Migration Alpha', 'Active');
INSERT INTO projects (title, status) VALUES ('Portal Beta', 'Planned');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup DB', 1, 10);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Write Schema', 1, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Design UI', 2, 40);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Implement Auth', 1, 30);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Refactor Queries', 3, 15);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Setup API', 2, 25);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Senior Dev');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 2, 'Lead');
ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('IT', 450000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 200000.00, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Research', 600000.00, 'Boston');
INSERT INTO employees (first_name, last_name, department_id, email, salary, active) VALUES ('Alice', 'Brown', 2, 'alice.b@example.com', 70000, TRUE);
INSERT INTO employees (first_name, last_name, department_id, email, salary, active) VALUES ('Bob', 'White', 3, 'bob.w@example.com', 75000, TRUE);
INSERT INTO employees (first_name, last_name, department_id, email, salary, active) VALUES ('Charlie', 'Black', 4, 'charlie.b@example.com', 65000, TRUE);
INSERT INTO projects (title, description, status, version_code, priority_level) VALUES ('Cloud Infra', 'Migration to cloud', 'In Progress', '1.0.1', 1);
INSERT INTO projects (title, description, status, version_code, priority_level) VALUES ('Security Audit', 'Review of systems', 'Planned', '0.9.0', 2);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (3, 'Analyze Traffic', 1, 50);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (3, 'Optimize DB', 2, 45);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (4, 'Patch OS', 1, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (4, 'Check Permissions', 2, 10);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Cleanup Old Logs', 4, 5);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Update Styleguide', 3, 8);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (3, 'Setup VPC', 1, 60);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (4, 'Rotate Keys', 1, 5);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, 3, 'DevOps');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (4, 4, 'Security Lead');
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER REFERENCES employees(id);
INSERT INTO employees (first_name, last_name, department_id, email, salary, active, phone_number) VALUES ('Diana', 'Green', 5, 'diana.g@example.com', 95000, TRUE, '555-0101');
INSERT INTO employees (first_name, last_name, department_id, email, salary, active, phone_number) VALUES ('Edward', 'Blue', 5, 'edward.b@example.com', 98000, TRUE, '555-0102');
INSERT INTO employees (first_name, last_name, department_id, email, salary, active, phone_number) VALUES ('Fiona', 'Gray', 2, 'fiona.g@example.com', 72000, TRUE, '555-0103');
INSERT INTO employees (first_name, last_name, department_id, email, salary, active, phone_number) VALUES ('George', 'Yellow', 3, 'george.y@example.com', 88000, TRUE, '555-0104');
INSERT INTO employees (first_name, last_name, department_id, email, salary, active, phone_number) VALUES ('Hannah', 'Pink', 4, 'hannah.p@example.com', 69000, TRUE, '555-0105');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 5, 'Consultant');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 6, 'Designer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, 7, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (4, 8, 'Auditor');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 9, 'Support');
INSERT INTO tasks (project_id, title, priority, estimated_hours, created_by_user) VALUES (1, 'Update docs', 4, 2, 'system');
INSERT INTO tasks (project_id, title, priority, estimated_hours, created_by_user) VALUES (2, 'Review mocks', 2, 4, 'manager');
INSERT INTO tasks (project_id, title, priority, estimated_hours, created_by_user) VALUES (3, 'Backup DB', 1, 12, 'admin');
INSERT INTO tasks (project_id, title, priority, estimated_hours, created_by_user) VALUES (4, 'Email team', 3, 1, 'lead');
INSERT INTO tasks (project_id, title, priority, estimated_hours, created_by_user) VALUES (1, 'Team sync', 2, 2, 'manager');
INSERT INTO tasks (project_id, title, priority, estimated_hours, created_by_user) VALUES (2, 'Frontend push', 1, 8, 'developer');
INSERT INTO tasks (project_id, title, priority, estimated_hours, created_by_user) VALUES (3, 'Cloud deploy', 1, 24, 'devops');
INSERT INTO tasks (project_id, title, priority, estimated_hours, created_by_user) VALUES (4, 'Final signoff', 1, 2, 'manager');
INSERT INTO tasks (project_id, title, priority, estimated_hours, created_by_user) VALUES (1, 'Performance tune', 2, 10, 'developer');
INSERT INTO tasks (project_id, title, priority, estimated_hours, created_by_user) VALUES (2, 'QA feedback', 3, 5, 'tester');
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(id);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER;
INSERT INTO projects (title, status, version_code, priority_level, is_confidential) VALUES ('Internal Tools', 'Planned', '0.1.0', 3, TRUE);
INSERT INTO projects (title, status, version_code, priority_level, is_confidential) VALUES ('Client SDK', 'Active', '1.2.0', 1, FALSE);
INSERT INTO tasks (project_id, title, priority, estimated_hours, created_by_user, difficulty_score) VALUES (5, 'Init repo', 3, 5, 'admin', 2);
INSERT INTO tasks (project_id, title, priority, estimated_hours, created_by_user, difficulty_score) VALUES (6, 'Test SDK', 2, 15, 'dev', 4);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (5, 5, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (6, 6, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (5, 7, 'Support');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (6, 8, 'QA');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (5, 9, 'DevOps');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (6, 1, 'Designer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 3, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, 4, 'Engineer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (4, 5, 'Manager');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 6, 'Consultant');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 7, 'Designer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, 8, 'Architect');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (4, 9, 'Intern')