DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS staff_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    start_date DATE,
    end_date DATE,
    description TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255),
    priority INT,
    due_date DATE,
    assigned_to INT REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    author_id INT REFERENCES employees(id),
    content TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT ON project_tasks TO staff_user;
GRANT INSERT ON task_comments TO staff_user;
GRANT SELECT ON project_assignments TO staff_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN location VARCHAR(200);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000.00);
INSERT INTO projects (department_id, title, status) VALUES (1, 'Cloud Migration', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Database Cleanup', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started the cleanup process.');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');

-- Adding more dummy data to ensure structure
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Alice', 'Brown', 'alice.b@corp.com', 60000.00);
INSERT INTO projects (department_id, title, status) VALUES (2, 'Brand Awareness', 'PLANNING');
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Campaign Setup', 2);
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Researching keywords.');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 2, 'Marketing Lead');

-- Table maintenance simulation
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'OPEN';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN role SET DEFAULT 'Contributor';

-- Final verification inserts
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Building C');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Bob', 'White', 'bob.w@corp.com', 55000.00);
INSERT INTO projects (department_id, title, status) VALUES (3, 'Office Party', 'NOT_STARTED');
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Book Venue', 3);
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Initial planning.');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 3, 'Organizer');