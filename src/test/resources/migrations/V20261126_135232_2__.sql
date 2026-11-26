DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_score INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP,
    status VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    hours_allocated INTEGER,
    role_assignment VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON departments TO project_manager;

GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO roles (role_name, access_level) VALUES ('Manager', 10), ('Developer', 5), ('Analyst', 3), ('Intern', 1), ('Support', 2), ('HR', 4), ('IT', 6), ('Legal', 7), ('Finance', 8), ('Director', 9);
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00), ('Marketing', 'Building B', 200000.00), ('Sales', 'Building C', 300000.00), ('HR', 'Building D', 100000.00), ('R&D', 'Building E', 750000.00), ('Finance', 'Building F', 400000.00), ('Operations', 'Building G', 250000.00), ('Legal', 'Building H', 150000.00), ('IT Support', 'Building I', 120000.00), ('Design', 'Building J', 180000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, role_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 1), ('Jane', 'Smith', 'jane.smith@corp.com', 1, 2), ('Alice', 'Brown', 'alice.b@corp.com', 2, 3), ('Bob', 'White', 'bob.w@corp.com', 3, 2), ('Charlie', 'Green', 'charlie.g@corp.com', 4, 1), ('Eve', 'Black', 'eve.b@corp.com', 5, 2), ('Frank', 'Blue', 'frank.b@corp.com', 6, 2), ('Grace', 'Yellow', 'grace.y@corp.com', 7, 2), ('Hank', 'Red', 'hank.r@corp.com', 8, 3), ('Ivy', 'Purple', 'ivy.p@corp.com', 9, 2);

INSERT INTO projects (project_name, start_date, end_date, manager_id, priority_score) VALUES ('Alpha Project', '2023-01-01', '2023-12-31', 1, 9), ('Beta Project', '2023-02-01', '2023-11-30', 5, 8), ('Gamma Project', '2023-03-01', '2023-10-31', 1, 7), ('Delta Project', '2023-04-01', '2024-01-31', 5, 6), ('Epsilon Project', '2023-05-01', '2024-02-28', 1, 5), ('Zeta Project', '2023-06-01', '2024-03-31', 5, 4), ('Eta Project', '2023-07-01', '2024-04-30', 1, 3), ('Theta Project', '2023-08-01', '2024-05-31', 5, 2), ('Iota Project', '2023-09-01', '2024-06-30', 1, 1), ('Kappa Project', '2023-10-01', '2024-07-31', 5, 1);

INSERT INTO tasks (project_id, title, description, assigned_to, deadline, status) VALUES (1, 'Requirement Analysis', 'Analyze requirements', 2, '2023-02-01 17:00:00', 'Completed'), (1, 'Design DB', 'Create schema', 2, '2023-03-01 17:00:00', 'In Progress'), (2, 'Setup Repo', 'Initialize git', 4, '2023-03-01 17:00:00', 'In Progress'), (2, 'Implement Auth', 'Oauth integration', 4, '2023-04-01 17:00:00', 'Pending'), (3, 'UI Mockups', 'Sketch designs', 6, '2023-04-01 17:00:00', 'In Progress'), (3, 'Frontend Dev', 'React components', 6, '2023-05-01 17:00:00', 'Pending'), (4, 'API Specs', 'Document endpoints', 7, '2023-05-01 17:00:00', 'Pending'), (4, 'API Dev', 'Implement REST', 7, '2023-06-01 17:00:00', 'Pending'), (5, 'Testing', 'Unit tests', 10, '2023-06-01 17:00:00', 'Pending'), (5, 'Deployment', 'CI/CD pipeline', 10, '2023-07-01 17:00:00', 'Pending');

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Looks good', 1), (1, 'Approved', 5), (2, 'Need index on user_id', 2), (3, 'Repo ready', 4), (4, 'Waiting for key', 4), (5, 'Design is too complex', 6), (6, 'Reducing components', 6), (7, 'Endpoint updated', 7), (8, 'Ready to push', 7), (9, 'Found bug', 10);

INSERT INTO project_assignments (project_id, employee_id, hours_allocated, role_assignment) VALUES (1, 2, 40, 'Lead'), (1, 4, 20, 'Support'), (2, 4, 40, 'Lead'), (2, 6, 20, 'Support'), (3, 6, 40, 'Lead'), (3, 7, 20, 'Support'), (4, 7, 40, 'Lead'), (4, 10, 20, 'Support'), (5, 10, 40, 'Lead'), (5, 2, 20, 'Support');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);