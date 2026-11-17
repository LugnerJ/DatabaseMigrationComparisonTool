DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    priority INT DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INT REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES employees(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    points_estimate INT DEFAULT 0
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES employees(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO departments (name, code, office_location, budget) VALUES ('Engineering', 'ENG-01', 'Floor 1', 500000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Marketing', 'MKT-01', 'Floor 2', 250000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Human Resources', 'HR-01', 'Floor 3', 100000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Sales', 'SAL-01', 'Floor 4', 300000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Operations', 'OPS-01', 'Floor 5', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 2, 85000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Bob', 'Brown', 'bob.b@corp.com', 3, 75000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 4, 90000, 'active');

INSERT INTO projects (title, description, priority, manager_id) VALUES ('Alpha Phase', 'Development of core modules', 5, 2);
INSERT INTO projects (title, description, priority, manager_id) VALUES ('Beta Phase', 'UI/UX Revamp', 4, 1);
INSERT INTO projects (title, description, priority, manager_id) VALUES ('Marketing Push', 'Annual growth campaign', 3, 3);
INSERT INTO projects (title, description, priority, manager_id) VALUES ('Hiring Sprint', 'Q4 staffing drive', 2, 4);
INSERT INTO projects (title, description, priority, manager_id) VALUES ('Sales Audit', 'Process optimization', 1, 5);

INSERT INTO tasks (project_id, assigned_to, title, points_estimate) VALUES (1, 1, 'Setup DB', 3);
INSERT INTO tasks (project_id, assigned_to, title, points_estimate) VALUES (1, 2, 'Build API', 8);
INSERT INTO tasks (project_id, assigned_to, title, points_estimate) VALUES (2, 1, 'CSS cleanup', 2);
INSERT INTO tasks (project_id, assigned_to, title, points_estimate) VALUES (3, 3, 'Create Ads', 5);
INSERT INTO tasks (project_id, assigned_to, title, points_estimate) VALUES (4, 4, 'Interview candidates', 13);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Initial commit done.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Waiting for API docs.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'Need more design assets.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 3, 'Looks good.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 4, 'Scheduled interviews.');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Dev');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Project Manager');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 1, 'UI Dev');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 3, 'Campaign Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 4, 'Recruiter');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_estimate INT;
ALTER TABLE tasks ADD COLUMN difficulty_level VARCHAR(20);

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET priority = priority + 1 WHERE priority < 5;
UPDATE tasks SET points_estimate = points_estimate + 1 WHERE is_completed = FALSE;
UPDATE departments SET budget = budget * 1.1 WHERE code LIKE 'ENG%';
UPDATE employees SET status = 'active' WHERE status IS NULL;