DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    work_phone VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated INTEGER
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_body TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 400000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob.johnson@example.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 3, 65000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', 4, 85000);
INSERT INTO projects (title, department_id, status, budget_allocated) VALUES ('Migration Alpha', 1, 'in-progress', 50000);
INSERT INTO projects (title, department_id, status, budget_allocated) VALUES ('Q3 Marketing Campaign', 2, 'planned', 20000);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Schema Design', 1, 40);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Data Migration', 2, 80);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Ad Creative', 3, 20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
UPDATE projects SET internal_code = 'PROJ-001' WHERE id = 1;
UPDATE projects SET internal_code = 'PROJ-002' WHERE id = 2;
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Starting design phase today');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Looks good, proceeding with normalization');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Data transfer is going slower than expected');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Marketing Lead');
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE employees SET salary = salary * 1.03 WHERE department_id = 2;
UPDATE tasks SET complexity_level = 5 WHERE estimated_hours > 50;
UPDATE tasks SET complexity_level = 2 WHERE estimated_hours <= 50;
INSERT INTO departments (name, budget) VALUES ('Research', 600000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Wilson', 'eve.wilson@example.com', 5, 90000);
INSERT INTO projects (title, department_id, status, budget_allocated) VALUES ('Future Innovation', 5, 'active', 150000);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (3, 'Prototyping', 5, 120);
UPDATE tasks SET severity_score = 10 WHERE id = 1;
UPDATE tasks SET severity_score = 8 WHERE id = 2;
UPDATE tasks SET severity_score = 5 WHERE id = 3;
UPDATE tasks SET severity_score = 2 WHERE id = 4;
ALTER TABLE tasks ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
UPDATE tasks SET last_reviewed_by = 1 WHERE id = 1;
UPDATE tasks SET last_reviewed_by = 2 WHERE id = 2;
UPDATE tasks SET last_reviewed_by = 3 WHERE id = 3;
UPDATE tasks SET last_reviewed_by = 5 WHERE id = 4;
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Frank', 'Miller', 'frank.miller@example.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Grace', 'Taylor', 'grace.taylor@example.com', 2, 78000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Hank', 'Anderson', 'hank.anderson@example.com', 3, 62000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Ivy', 'Thomas', 'ivy.thomas@example.com', 4, 88000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jack', 'White', 'jack.white@example.com', 5, 95000);
UPDATE projects SET status = 'completed' WHERE id = 1;
UPDATE projects SET status = 'active' WHERE id = 2;
UPDATE projects SET status = 'active' WHERE id = 3;
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Migration completed successfully');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 3, 'Ad campaign results look promising');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (4, 5, 'Prototype testing phase starts tomorrow');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 5, 'Chief Researcher');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 6, 'Marketing Analyst');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 9, 'Senior Researcher');
UPDATE employees SET is_active = FALSE WHERE id = 4;
UPDATE employees SET is_active = FALSE WHERE id = 8;
UPDATE tasks SET completed = TRUE WHERE id = 1;
UPDATE tasks SET completed = TRUE WHERE id = 2;
UPDATE tasks SET completed = FALSE WHERE id = 3;
UPDATE tasks SET completed = FALSE WHERE id = 4;
UPDATE departments SET manager_id = 2 WHERE id = 1;
UPDATE departments SET manager_id = 3 WHERE id = 2;
UPDATE departments SET manager_id = 4 WHERE id = 3;
UPDATE departments SET manager_id = 5 WHERE id = 4;
UPDATE departments SET manager_id = 9 WHERE id = 5;
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Social Media Blast', 6, 15);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (3, 'Patent Filing', 9, 40);
UPDATE tasks SET complexity_level = 1 WHERE id = 5;
UPDATE tasks SET complexity_level = 4 WHERE id = 6;
UPDATE tasks SET severity_score = 1 WHERE id = 5;
UPDATE tasks SET severity_score = 3 WHERE id = 6;
COMMIT;