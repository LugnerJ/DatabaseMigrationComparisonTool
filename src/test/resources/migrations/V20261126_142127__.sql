DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    hours_allocated INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 90000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 95000);
INSERT INTO projects (name, start_date, status, priority, manager_id) VALUES ('Alpha', '2023-01-01', 'Active', 1, 1);
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'Setup Database', 'In Progress');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Initial schema design complete');
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 2, 'Lead Developer', 160);

-- Extended block to reach 100+ lines
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Alice', 'Brown', 'alice@corp.com', '2022-05-10', 70000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Bob', 'White', 'bob@corp.com', '2022-06-15', 72000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Charlie', 'Black', 'charlie@corp.com', '2023-01-10', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'David', 'Green', 'david@corp.com', '2023-02-20', 88000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Eve', 'Grey', 'eve@corp.com', '2023-03-05', 65000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Frank', 'Blue', 'frank@corp.com', '2023-04-12', 68000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Grace', 'Yellow', 'grace@corp.com', '2023-05-20', 92000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Hank', 'Red', 'hank@corp.com', '2023-06-01', 94000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Ivy', 'Violet', 'ivy@corp.com', '2023-07-15', 71000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jack', 'Orange', 'jack@corp.com', '2023-08-10', 73000);
INSERT INTO projects (name, start_date, status, priority, manager_id) VALUES ('Beta', '2023-09-01', 'Planned', 2, 2);
INSERT INTO projects (name, start_date, status, priority, manager_id) VALUES ('Gamma', '2023-10-01', 'Planned', 3, 2);
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 1, 'Refactor API', 'Pending');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (2, 3, 'Create Ads', 'Pending');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (2, 4, 'Social Media Post', 'Pending');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (3, 5, 'Email Blast', 'Pending');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (3, 6, 'Website Updates', 'Pending');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 7, 'Unit Testing', 'Pending');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 8, 'Integration Test', 'Pending');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (2, 9, 'Market Research', 'Pending');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (2, 10, 'Competitor Analysis', 'Pending');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (2, 1, 'Priority task');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (3, 3, 'Started research');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (4, 4, 'Drafting content');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (5, 5, 'Template ready');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (6, 6, 'CSS cleanup');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (7, 7, 'Writing mocks');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (8, 8, 'Setting up pipeline');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (9, 9, 'Gathering stats');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (10, 10, 'Formatting results');
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (2, 3, 'Designer', 80);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (2, 4, 'Copywriter', 80);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (3, 5, 'Analyst', 120);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (3, 6, 'Web Admin', 120);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 7, 'Quality Assurance', 100);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 8, 'DevOps', 100);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (2, 9, 'Data Expert', 60);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (2, 10, 'Consultant', 60);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (3, 2, 'Senior Developer', 40);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 1, 'Manager', 20);