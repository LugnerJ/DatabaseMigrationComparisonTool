DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS read_only_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 105000);
INSERT INTO projects (title, start_date, manager_id) VALUES ('Migration Alpha', '2023-01-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Schema Setup', 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Data Validation', 2, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'User Migration', 3, 15);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Security Audit', 1, 5);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(id);

INSERT INTO departments (name, location, budget, internal_code) VALUES ('Sales', 'Building C', 200000.00, 'SAL01');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Marketing', 'Building A', 180000.00, 'MAR01');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2, 75000, '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Bob', 'White', 'bob.white@example.com', 3, 82000, '555-0102');
INSERT INTO projects (title, start_date, manager_id, status, priority_level) VALUES ('Q4 Marketing', '2023-10-01', 2, 'active', 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to) VALUES (2, 'Campaign Setup', 1, 40, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to) VALUES (2, 'Ad Spend Analysis', 2, 20, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to) VALUES (2, 'Social Media Blast', 3, 10, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to) VALUES (2, 'Influencer Outreach', 1, 30, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to) VALUES (2, 'Report Generation', 2, 5, 2);

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-0000';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Analyst');

ALTER TABLE employees RENAME COLUMN office_room TO building_floor;
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE company_departments RENAME TO departments;

CREATE TABLE logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT
);

INSERT INTO logs (event_type, description) VALUES ('INFO', 'Migration sequence initialized');
INSERT INTO logs (event_type, description) VALUES ('INFO', 'Tables created successfully');
INSERT INTO logs (event_type, description) VALUES ('INFO', 'Users permissions applied');
INSERT INTO logs (event_type, description) VALUES ('INFO', 'Sample data populated');
INSERT INTO logs (event_type, description) VALUES ('SUCCESS', 'Migration finished');

CREATE TABLE audit_trail (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action VARCHAR(20),
    user_name VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_trail (table_name, action) VALUES ('departments', 'CREATE');
INSERT INTO audit_trail (table_name, action) VALUES ('employees', 'CREATE');
INSERT INTO audit_trail (table_name, action) VALUES ('projects', 'CREATE');
INSERT INTO audit_trail (table_name, action) VALUES ('project_tasks', 'CREATE');
INSERT INTO audit_trail (table_name, action) VALUES ('logs', 'CREATE');