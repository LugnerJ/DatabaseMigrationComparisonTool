DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_read_user;
DROP ROLE IF EXISTS app_write_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned'
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role TEXT
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE app_read_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_write_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_write_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_write_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00), ('Marketing', 250000.00), ('Human Resources', 100000.00), ('Sales', 300000.00), ('Finance', 200000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000.00), (1, 'Bob', 'Jones', 'bob@company.com', 90000.00), (2, 'Charlie', 'Brown', 'charlie@company.com', 60000.00), (3, 'David', 'Davis', 'david@company.com', 55000.00), (4, 'Eve', 'Evans', 'eve@company.com', 70000.00);
INSERT INTO projects (name, start_date, end_date, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'active'), ('Mobile App Launch', '2023-06-01', '2024-06-01', 'active'), ('AI Research', '2023-09-01', '2025-09-01', 'planned');
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup DB', 'Initialize PostgreSQL clusters', 1, 1), (1, 'Migrate Data', 'Move production data', 2, 2), (2, 'Design UI', 'Create wireframes', 1, 3), (3, 'Train Model', 'Setup training data', 3, 1);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead'), (2, 1, 'Developer'), (3, 2, 'Designer'), (1, 3, 'Lead');
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial setup started'), (1, 'DB instance configured'), (2, 'Pending credentials'), (3, 'Waiting for assets');
INSERT INTO departments (name, budget) VALUES ('Ops', 150000.00), ('QA', 120000.00), ('Legal', 80000.00), ('Research', 400000.00), ('Support', 90000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (5, 'Frank', 'Frankenstein', 'frank@company.com', 65000.00), (6, 'Grace', 'Hopper', 'grace@company.com', 95000.00), (7, 'Hank', 'Hill', 'hank@company.com', 50000.00), (8, 'Ivy', 'Irving', 'ivy@company.com', 75000.00), (9, 'Jack', 'Jackson', 'jack@company.com', 45000.00);
INSERT INTO projects (name, start_date, end_date, status) VALUES ('Legacy Cleanup', '2023-02-01', '2023-08-01', 'completed'), ('Security Audit', '2023-05-01', '2023-11-01', 'active'), ('Hardware Upgrade', '2023-10-01', '2024-01-01', 'active'), ('Office Relocation', '2024-02-01', '2024-04-01', 'planned'), ('Public Relations', '2023-01-01', '2023-12-31', 'active');
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (4, 'Purge old logs', 'Clean up DB storage', 2, 6), (5, 'Update Firewall', 'Patch ingress rules', 1, 6), (6, 'Server Rack', 'Install new hardware', 1, 7), (7, 'Floor Plan', 'Allocate desk space', 2, 8), (8, 'Press Release', 'Draft new announcement', 3, 9);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (6, 4, 'Analyst'), (6, 5, 'Security Engineer'), (7, 6, 'SysAdmin'), (8, 7, 'Coordinator'), (9, 8, 'Manager');
INSERT INTO task_comments (task_id, comment_text) VALUES (5, 'Disk usage dropped'), (6, 'Firewall updated'), (7, 'New racks arrived'), (8, 'Floor plan draft done'), (9, 'Draft is pending review');
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN location TEXT;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
INSERT INTO departments (name, budget, location) VALUES ('DevOps', 250000.00, 'NYC'), ('Analytics', 300000.00, 'SF'), ('CustomerSuccess', 150000.00, 'Austin'), ('Product', 450000.00, 'Seattle'), ('MarketingOps', 180000.00, 'Chicago');
INSERT INTO employees (department_id, first_name, last_name, email, salary, phone_number) VALUES (10, 'Kevin', 'Koe', 'kevin@company.com', 95000.00, '555-0101'), (11, 'Linda', 'Lovelace', 'linda@company.com', 105000.00, '555-0102'), (12, 'Mike', 'Myers', 'mike@company.com', 55000.00, '555-0103'), (13, 'Nina', 'Nunez', 'nina@company.com', 85000.00, '555-0104'), (14, 'Oscar', 'Olsen', 'oscar@company.com', 70000.00, '555-0105');
INSERT INTO projects (name, start_date, end_date, status, manager_id) VALUES ('Automation', '2024-01-01', '2024-12-31', 'active', 10), ('User Data', '2024-02-01', '2024-08-01', 'active', 11), ('Training', '2024-03-01', '2024-06-01', 'active', 12), ('New Features', '2024-04-01', '2025-04-01', 'active', 13), ('Social Outreach', '2024-05-01', '2024-12-31', 'active', 14);
INSERT INTO tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (9, 'Terraform', 'Write scripts', 1, 10, '2024-05-01'), (10, 'BigQuery', 'Aggregate data', 2, 11, '2024-06-01'), (11, 'Documentation', 'Draft docs', 3, 12, '2024-07-01'), (12, 'UX Refactor', 'Improve flow', 1, 13, '2024-08-01'), (13, 'Ads Campaign', 'Launch social ads', 2, 14, '2024-09-01');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (10, 'Infrastructure ready', 10), (11, 'Schema defined', 11), (12, 'Review pending', 12), (13, 'Prototype sent', 13), (14, 'Target audience set', 14);