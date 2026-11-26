DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_by VARCHAR(100),
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON audit_logs TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('HR', 'Building B', 1000000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Finance', 'Building C', 2000000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'Building D', 1500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Sales', 'Building E', 3000000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Operations', 'Building F', 4000000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Legal', 'Building G', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('IT Support', 'Building H', 800000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Research', 'Building I', 6000000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('QA', 'Building J', 900000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 2, 75000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Johnson', 'alice.j@company.com', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Brown', 'bob.b@company.com', 3, 65000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie.d@company.com', 4, 70000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('David', 'Wilson', 'david.w@company.com', 5, 80000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Miller', 'eve.m@company.com', 6, 82000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Frank', 'Moore', 'frank.m@company.com', 7, 90000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Grace', 'Taylor', 'grace.t@company.com', 8, 60000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Hank', 'Anderson', 'hank.a@company.com', 9, 110000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Ivy', 'Thomas', 'ivy.t@company.com', 10, 72000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jack', 'Jackson', 'jack.j@company.com', 1, 88000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Kelly', 'White', 'kelly.w@company.com', 2, 73000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Liam', 'Harris', 'liam.h@company.com', 3, 67000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Mia', 'Martin', 'mia.m@company.com', 4, 71000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Noah', 'Thompson', 'noah.t@company.com', 5, 79000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Olivia', 'Garcia', 'olivia.g@company.com', 6, 81000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Paul', 'Martinez', 'paul.m@company.com', 7, 89000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Quinn', 'Robinson', 'quinn.r@company.com', 8, 59000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Riley', 'Clark', 'riley.c@company.com', 9, 105000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Sam', 'Rodriguez', 'sam.r@company.com', 10, 70000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Tina', 'Lewis', 'tina.l@company.com', 1, 86000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Ursula', 'Lee', 'ursula.l@company.com', 2, 74000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Victor', 'Walker', 'victor.w@company.com', 3, 66000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Wendy', 'Hall', 'wendy.h@company.com', 4, 72000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Xavier', 'Allen', 'xavier.a@company.com', 5, 80000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Yara', 'Young', 'yara.y@company.com', 6, 83000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Zane', 'King', 'zane.k@company.com', 7, 91000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Adam', 'Wright', 'adam.w@company.com', 8, 61000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bella', 'Scott', 'bella.s@company.com', 9, 102000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Caleb', 'Green', 'caleb.g@company.com', 10, 71000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Daisy', 'Baker', 'daisy.b@company.com', 1, 87000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Ethan', 'Adams', 'ethan.a@company.com', 2, 76000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Fiona', 'Nelson', 'fiona.n@company.com', 3, 68000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('George', 'Hill', 'george.h@company.com', 4, 73000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Hannah', 'Ramirez', 'hannah.r@company.com', 5, 78000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Ian', 'Campbell', 'ian.c@company.com', 6, 84000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Julia', 'Mitchell', 'julia.m@company.com', 7, 92000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Kyle', 'Roberts', 'kyle.r@company.com', 8, 62000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Luna', 'Carter', 'luna.c@company.com', 9, 99000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Max', 'Phillips', 'max.p@company.com', 10, 73000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Nina', 'Evans', 'nina.e@company.com', 1, 89000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Oscar', 'Turner', 'oscar.t@company.com', 2, 77000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Piper', 'Diaz', 'piper.d@company.com', 3, 69000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Quincy', 'Parker', 'quincy.p@company.com', 4, 74000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Rose', 'Cook', 'rose.c@company.com', 5, 81000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Seth', 'Rogers', 'seth.r@company.com', 6, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Tessa', 'Reed', 'tessa.r@company.com', 7, 93000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Ulysses', 'Cook', 'ulysses.c@company.com', 8, 63000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Vera', 'Morgan', 'vera.m@company.com', 9, 97000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Will', 'Bell', 'will.b@company.com', 10, 74000.00);

INSERT INTO projects (project_name, start_date, status) VALUES ('Alpha Project', '2023-01-01', 'in-progress');
INSERT INTO projects (project_name, start_date, status) VALUES ('Beta Initiative', '2023-02-15', 'completed');
INSERT INTO projects (project_name, start_date, status) VALUES ('Gamma Expansion', '2023-03-20', 'in-progress');
INSERT INTO projects (project_name, start_date, status) VALUES ('Delta Research', '2023-04-10', 'planned');
INSERT INTO projects (project_name, start_date, status) VALUES ('Epsilon Cloud', '2023-05-05', 'in-progress');
INSERT INTO projects (project_name, start_date, status) VALUES ('Zeta Security', '2023-06-01', 'planned');
INSERT INTO projects (project_name, start_date, status) VALUES ('Eta Marketing', '2023-07-12', 'in-progress');
INSERT INTO projects (project_name, start_date, status) VALUES ('Theta Finance', '2023-08-20', 'completed');
INSERT INTO projects (project_name, start_date, status) VALUES ('Iota Logistics', '2023-09-15', 'in-progress');
INSERT INTO projects (project_name, start_date, status) VALUES ('Kappa Talent', '2023-10-01', 'planned');

INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Architect System', 1, 1);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Database Design', 2, 3);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (2, 'Legacy Migration', 1, 4);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (3, 'Global Reach', 3, 5);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (4, 'Market Analysis', 2, 6);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (5, 'Cloud Scaling', 1, 7);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (6, 'Intrusion Detection', 1, 8);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (7, 'Campaign Design', 3, 9);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (8, 'Audit Report', 2, 10);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (9, 'Supply Chain Sync', 1, 11);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial phase started', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Schema finalized', 3);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Backup completed', 4);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Expanding to EMEA', 5);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (5, 'Market survey pending', 6);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (6, 'Latency is low', 7);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (7, 'Firewall updated', 8);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (8, 'Ads live', 9);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (9, 'Budget check passed', 10);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (10, 'Tracking active', 11);

INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('tasks', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('task_comments', 'INSERT', 'user');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('employees', 'UPDATE', 'hr_manager');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('projects', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('departments', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('task_comments', 'DELETE', 'admin');

INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (3, 1, 'Developer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (4, 2, 'Consultant');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (5, 3, 'Marketing Lead');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (6, 4, 'Analyst');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (7, 5, 'Cloud Engineer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (8, 6, 'Security Expert');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (9, 7, 'Designer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (10, 8, 'Auditor');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (11, 9, 'Logistics Lead');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50)