DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    allocation_percentage INTEGER,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('HR', 'London', 1200000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 105000);
INSERT INTO projects (project_name, start_date, end_date, manager_id) VALUES ('Database Migration', '2024-01-01', '2024-12-31', 1);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Schema Design', 'IN_PROGRESS', 40);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Initial schema looks good.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Agree, proceed with implementation.');
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (1, 1, 100);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (1, 2, 80);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN tech_stack VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE team_members ADD COLUMN specialty VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;

INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2, 75000, '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Bob', 'White', 'bob.white@example.com', 2, 80000, '555-0102');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Charlie', 'Green', 'charlie.green@example.com', 1, 90000, '555-0103');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('David', 'Black', 'david.black@example.com', 1, 92000, '555-0104');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Eve', 'Yellow', 'eve.yellow@example.com', 1, 98000, '555-0105');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Frank', 'Gray', 'frank.gray@example.com', 2, 72000, '555-0106');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Grace', 'Purple', 'grace.purple@example.com', 2, 77000, '555-0107');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Hank', 'Blue', 'hank.blue@example.com', 1, 85000, '555-0108');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Ivy', 'Pink', 'ivy.pink@example.com', 1, 88000, '555-0109');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Jack', 'Gold', 'jack.gold@example.com', 1, 91000, '555-0110');
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Query Optimization', 'PENDING', 20);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Documentation', 'PENDING', 15);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Security Review', 'PENDING', 25);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Load Testing', 'PENDING', 30);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'UAT', 'PENDING', 50);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Deployment', 'PENDING', 10);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Backup Strategy', 'PENDING', 20);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Monitoring Setup', 'PENDING', 25);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'API Integration', 'PENDING', 40);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Cleanup', 'PENDING', 5);