DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('John', 'Doe', 'john.doe@example.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1);
INSERT INTO projects (proj_name, start_date, status) VALUES ('Cloud Migration', '2023-01-01', 'in-progress');
INSERT INTO project_tasks (proj_id, title, description, assigned_to) VALUES (1, 'Setup VPC', 'Configure network infrastructure', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Initial review of the network layout.');
INSERT INTO project_assignments (proj_id, emp_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (proj_id, emp_id, role) VALUES (1, 2, 'DevOps Engineer');
INSERT INTO departments (dept_name, office_location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Finance', 'Building E', 200000.00);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Bob', 'White', 'bob.white@example.com', 3);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Charlie', 'Black', 'charlie.black@example.com', 4);
INSERT INTO projects (proj_name, start_date, status) VALUES ('Marketing Campaign', '2023-05-01', 'planned');
INSERT INTO projects (proj_name, start_date, status) VALUES ('Annual Audit', '2023-11-01', 'pending');
INSERT INTO project_tasks (proj_id, title, description, assigned_to) VALUES (2, 'Ad Creative', 'Create ad assets', 3);
INSERT INTO project_tasks (proj_id, title, description, assigned_to) VALUES (3, 'Compliance check', 'Internal audit prep', 5);
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 3, 'Drafting initial creative.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 5, 'Collecting documents.');
INSERT INTO project_assignments (proj_id, emp_id, role) VALUES (2, 3, 'Designer');
INSERT INTO project_assignments (proj_id, emp_id, role) VALUES (3, 5, 'Analyst');
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('David', 'Green', 'david.green@example.com', 5);
INSERT INTO project_tasks (proj_id, title, description, assigned_to) VALUES (1, 'Refactor Auth', 'Security updates', 1);
INSERT INTO projects (proj_name, start_date, status) VALUES ('Security Patch', '2024-01-10', 'active');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 1, 'Refactoring starting now.');
INSERT INTO project_assignments (proj_id, emp_id, role) VALUES (4, 6, 'Security Auditor');
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Operations', 'Building F', 450000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('IT Support', 'Building G', 150000.00);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Eve', 'Yellow', 'eve.yellow@example.com', 6);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Frank', 'Purple', 'frank.purple@example.com', 7);
INSERT INTO projects (proj_name, start_date, status) VALUES ('Server Maintenance', '2024-02-01', 'planned');
INSERT INTO projects (proj_name, start_date, status) VALUES ('Network Upgrade', '2024-03-01', 'planned');
INSERT INTO project_tasks (proj_id, title, description, assigned_to) VALUES (5, 'Patch OS', 'Security patching', 7);
INSERT INTO project_tasks (proj_id, title, description, assigned_to) VALUES (6, 'Upgrade Switches', 'Replace old hardware', 7);
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 7, 'Scheduled for midnight.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (6, 7, 'Hardware ordered.');
INSERT INTO project_assignments (proj_id, emp_id, role) VALUES (5, 7, 'Admin');
INSERT INTO project_assignments (proj_id, emp_id, role) VALUES (6, 7, 'Admin');
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Research', 'Building H', 600000.00);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Grace', 'Orange', 'grace.orange@example.com', 8);
INSERT INTO projects (proj_name, start_date, status) VALUES ('R&D Innovation', '2024-04-01', 'active');
INSERT INTO project_tasks (proj_id, title, description, assigned_to) VALUES (7, 'Algorithm Design', 'Advanced AI study', 8);
INSERT INTO task_comments (task_id, author_id, content) VALUES (7, 8, 'Research in progress.');
INSERT INTO project_assignments (proj_id, emp_id, role) VALUES (7, 8, 'Researcher');
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Public Relations', 'Building I', 120000.00);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Hank', 'Grey', 'hank.grey@example.com', 9);
INSERT INTO projects (proj_name, start_date, status) VALUES ('Press Release', '2024-05-01', 'planned');
INSERT INTO project_tasks (proj_id, title, description, assigned_to) VALUES (8, 'Draft Copy', 'Prepare press release', 9);
INSERT INTO task_comments (task_id, author_id, content) VALUES (8, 9, 'Reviewing facts.');
INSERT INTO project_assignments (proj_id, emp_id, role) VALUES (8, 9, 'PR Lead');
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Maintenance', 'Building J', 80000.00);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Ivy', 'Pink', 'ivy.pink@example.com', 10);
INSERT INTO projects (proj_name, start_date, status) VALUES ('Painting', '2024-06-01', 'planned');
INSERT INTO project_tasks (proj_id, title, description, assigned_to) VALUES (9, 'Paint Hall', 'Update interior', 10);
INSERT INTO task_comments (task_id, author_id, content) VALUES (9, 10, 'Paint ordered.');
INSERT INTO project_assignments (proj_id, emp_id, role) VALUES (9, 10, 'Technician')