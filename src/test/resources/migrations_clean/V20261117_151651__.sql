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
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Design', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000);
INSERT INTO projects (title, description, status) VALUES ('Database Migration', 'Migrate to Postgres 16', 'in-progress');
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Setup Schema', 20);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started migration planning.');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_set VARCHAR(500);

-- Repeated for vertical expansion
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building D', 300000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building E', 400000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Legal', 'Building F', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Research', 'Building G', 750000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Support', 'Building H', 200000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Logistics', 'Building I', 350000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Finance', 'Building J', 600000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('IT', 'Building K', 550000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Security', 'Building L', 450000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'a.brown@corp.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'b.white@corp.com', 3, 65000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Green', 'c.green@corp.com', 4, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('David', 'Black', 'd.black@corp.com', 5, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Blue', 'e.blue@corp.com', 6, 72000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Frank', 'Gray', 'f.gray@corp.com', 7, 68000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Grace', 'Yellow', 'g.yellow@corp.com', 8, 88000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Hank', 'Red', 'h.red@corp.com', 9, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Ivy', 'Purple', 'i.purple@corp.com', 10, 82000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jack', 'Orange', 'j.orange@corp.com', 1, 91000);

INSERT INTO projects (title, description, status) VALUES ('UI Refresh', 'Update CSS and Assets', 'planning');
INSERT INTO projects (title, description, status) VALUES ('API Security', 'Implement OAuth2', 'in-progress');
INSERT INTO projects (title, description, status) VALUES ('Cloud Infra', 'Move to AWS', 'completed');
INSERT INTO projects (title, description, status) VALUES ('Data Warehouse', 'Snowflake sync', 'in-progress');
INSERT INTO projects (title, description, status) VALUES ('Mobile App', 'Native iOS/Android', 'planning');
INSERT INTO projects (title, description, status) VALUES ('AI Assistant', 'LLM integration', 'testing');
INSERT INTO projects (title, description, status) VALUES ('Internal Portal', 'Wiki migration', 'completed');
INSERT INTO projects (title, description, status) VALUES ('Batch Processor', 'Cleanup scripts', 'testing');
INSERT INTO projects (title, description, status) VALUES ('Reporting Tool', 'BI Dashboard', 'planning');
INSERT INTO projects (title, description, status) VALUES ('Auth Service', 'Login refactor', 'completed');

INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 2, 'Fix CSS grid', 5);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (3, 3, 'JWT validation', 12);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (4, 4, 'VPC peering', 8);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (5, 5, 'ETL pipeline', 25);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (6, 6, 'Swift ViewModels', 15);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (7, 7, 'Prompt engineering', 40);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (8, 8, 'Docs sync', 10);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (9, 9, 'Python CRON', 6);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (10, 10, 'Chart styling', 18);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 1, 'SSO Callback', 14);

INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Blocked by design');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Works on staging');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 4, 'Network latency issue');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 5, 'Mapping completed');
INSERT INTO task_comments (task_id, author_id, content) VALUES (6, 6, 'Animations need work');
INSERT INTO task_comments (task_id, author_id, content) VALUES (7, 7, 'Tokens cost too high');
INSERT INTO task_comments (task_id, author_id, content) VALUES (8, 8, 'Fixed broken links');
INSERT INTO task_comments (task_id, author_id, content) VALUES (9, 9, 'Memory leaks resolved');
INSERT INTO task_comments (task_id, author_id, content) VALUES (10, 10, 'UI colors are final');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Merging PR');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Frontend Dev');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 3, 'Backend Dev');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 4, 'SysAdmin');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (5, 5, 'Data Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (6, 6, 'iOS Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (7, 7, 'AI Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (8, 8, 'Technical Writer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (9, 9, 'Backend Dev');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (10, 10, 'Frontend Dev');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 1, 'Lead Dev');