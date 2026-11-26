DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    department VARCHAR(50),
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20),
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority VARCHAR(10),
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_members TO project_viewer;
GRANT SELECT ON tasks TO project_viewer;
GRANT SELECT ON task_comments TO project_viewer;
GRANT SELECT ON project_assignments TO project_viewer;

INSERT INTO users (username, email, full_name, department) VALUES ('admin_user', 'admin@corp.com', 'System Admin', 'IT');
INSERT INTO projects (project_name, status, budget) VALUES ('Alpha Migration', 'Active', 50000.00);
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('Initial Setup', 'High', 10);
INSERT INTO users (username, email, full_name, department) VALUES ('dev_user', 'dev@corp.com', 'Dev User', 'Engineering');
INSERT INTO projects (project_name, status, budget) VALUES ('Beta Build', 'Planning', 25000.00);
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('Data Scrubbing', 'Medium', 20);
INSERT INTO users (username, email, full_name, department) VALUES ('hr_user', 'hr@corp.com', 'HR Staff', 'HR');
INSERT INTO projects (project_name, status, budget) VALUES ('Gamma Payroll', 'Active', 75000.00);
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('Review Policies', 'Low', 5);
INSERT INTO users (username, email, full_name, department) VALUES ('ops_user', 'ops@corp.com', 'Ops Lead', 'Operations');
INSERT INTO projects (project_name, status, budget) VALUES ('Delta Infrastructure', 'Completed', 100000.00);
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('Cloud Config', 'High', 40);
INSERT INTO users (username, email, full_name, department) VALUES ('sales_user', 'sales@corp.com', 'Sales Rep', 'Sales');
INSERT INTO projects (project_name, status, budget) VALUES ('Epsilon Leads', 'Active', 30000.00);
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('Update CRM', 'Medium', 15);
INSERT INTO users (username, email, full_name, department) VALUES ('mkt_user', 'mkt@corp.com', 'Marketing Lead', 'Marketing');
INSERT INTO projects (project_name, status, budget) VALUES ('Zeta Campaign', 'Planning', 45000.00);
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('Social Media Plan', 'High', 12);
INSERT INTO users (username, email, full_name, department) VALUES ('fin_user', 'fin@corp.com', 'Financial Analyst', 'Finance');
INSERT INTO projects (project_name, status, budget) VALUES ('Eta Audit', 'Active', 20000.00);
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('Balance Sheets', 'High', 30);
INSERT INTO users (username, email, full_name, department) VALUES ('legal_user', 'legal@corp.com', 'Legal Counsel', 'Legal');
INSERT INTO projects (project_name, status, budget) VALUES ('Theta Contracts', 'Planning', 60000.00);
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('Review NDAs', 'High', 25);
INSERT INTO users (username, email, full_name, department) VALUES ('support_user', 'support@corp.com', 'Support Lead', 'Support');
INSERT INTO projects (project_name, status, budget) VALUES ('Iota Tickets', 'Active', 15000.00);
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('Resolve Backlog', 'Medium', 50);
INSERT INTO users (username, email, full_name, department) VALUES ('sec_user', 'sec@corp.com', 'Security Analyst', 'Security');
INSERT INTO projects (project_name, status, budget) VALUES ('Kappa Firewall', 'Active', 90000.00);
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('Pen Test', 'High', 60);