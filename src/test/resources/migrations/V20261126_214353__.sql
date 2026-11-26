DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    description TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(5, 2),
    is_urgent BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT NOT NULL,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Human Resources', 'Building C', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Finance', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Sales', 'Building E', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 95000, 1, 'Lead Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 88000, 1, 'Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', 75000, 2, 'Coordinator');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (104, 'Bob', 'White', 'bwhite@corp.com', 60000, 3, 'HR Specialist');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (105, 'Charlie', 'Green', 'cgreen@corp.com', 92000, 4, 'Analyst');
INSERT INTO projects (project_id, project_name, status, manager_id, priority) VALUES (1, 'Cloud Migration', 'Active', 101, 1);
INSERT INTO projects (project_id, project_name, status, manager_id, priority) VALUES (2, 'Web Portal', 'Pending', 102, 2);
INSERT INTO tasks (task_id, project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 101, 'Setup DB Cluster', 12.5);
INSERT INTO tasks (task_id, project_id, assigned_to, title, estimated_hours) VALUES (2, 1, 102, 'Write API docs', 5.0);
INSERT INTO tasks (task_id, project_id, assigned_to, title, estimated_hours) VALUES (3, 2, 102, 'Frontend Wireframes', 20.0);
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (1, 1, 101, 'Started migration prep.');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (2, 3, 102, 'Wireframes are ready for review.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (1, 1, 101, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (2, 1, 102, 'Contributor');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (3, 2, 102, 'Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (4, 2, 103, 'Planner');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (5, 2, 105, 'Financial Oversight');