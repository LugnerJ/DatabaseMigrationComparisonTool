DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT UNIQUE NOT NULL,
    office_location TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_level INTEGER DEFAULT 1,
    status TEXT DEFAULT 'active'
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES employees(id),
    bio TEXT,
    preferences TEXT,
    last_login TIMESTAMP,
    theme_setting TEXT DEFAULT 'light'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    manager_id INTEGER REFERENCES employees(id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    details TEXT,
    status TEXT DEFAULT 'pending',
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id),
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_profiles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO app_user;
GRANT SELECT ON TABLE departments TO app_user;
GRANT SELECT ON TABLE projects TO app_user;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);

INSERT INTO departments (name, code, office_location, budget_allocation) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget_allocation) VALUES ('Human Resources', 'HR', 'Building B', 100000.00);
INSERT INTO departments (name, code, office_location, budget_allocation) VALUES ('Marketing', 'MKT', 'Building C', 250000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary_level) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 5);
INSERT INTO employees (department_id, first_name, last_name, email, salary_level) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 4);
INSERT INTO employees (department_id, first_name, last_name, email, salary_level) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 3);

INSERT INTO projects (title, description, manager_id, budget, priority) VALUES ('Core System Update', 'Updating the main legacy system', 1, 150000.00, 1);
INSERT INTO projects (title, description, manager_id, budget, priority) VALUES ('HR Portal', 'New employee engagement tool', 3, 50000.00, 2);

INSERT INTO tasks (project_id, title, details, status, estimated_hours) VALUES (1, 'Setup DB', 'Initialize postgres clusters', 'completed', 8);
INSERT INTO tasks (project_id, title, details, status, estimated_hours) VALUES (1, 'Auth Module', 'Implement OAuth2 flows', 'in-progress', 40);
INSERT INTO tasks (project_id, title, details, status, estimated_hours) VALUES (2, 'UI Mockups', 'Create wireframes for HR', 'pending', 20);

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Manager');

UPDATE employees SET status = 'active' WHERE id = 1;
UPDATE projects SET progress_percentage = 25 WHERE id = 1;
UPDATE tasks SET status = 'completed' WHERE id = 1;

COMMIT;