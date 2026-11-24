DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    deadline DATE,
    priority INTEGER,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Building B');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000, '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 75000, '2021-03-22');
INSERT INTO projects (name, deadline, priority, status) VALUES ('Migration Alpha', '2024-12-31', 1, 'In Progress');
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Setup DB', 'Initialize PostgreSQL instance', 1, 10);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Write Migrations', 'Develop SQL scripts', 2, 40);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Database initialization complete.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Working on the migration scripts now.');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN has_kitchen BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_since DATE;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 1;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN active SET DEFAULT TRUE;
ALTER TABLE tasks ALTER COLUMN is_archived SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN active_status SET DEFAULT TRUE;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_members RENAME COLUMN last_name TO surname;
ALTER TABLE projects RENAME TO work_projects;
ALTER TABLE work_projects RENAME COLUMN name TO project_title;
ALTER TABLE tasks RENAME TO project_tasks;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;
ALTER TABLE departments RENAME TO corporate_departments;
ALTER TABLE corporate_departments RENAME COLUMN name TO dept_name;
ALTER TABLE task_comments RENAME TO work_logs;
ALTER TABLE work_logs RENAME COLUMN comment_text TO log_content;
ALTER TABLE project_assignments RENAME TO assignment_map;
ALTER TABLE assignment_map RENAME COLUMN role TO assignment_role;
ALTER TABLE staff_members RENAME COLUMN phone_number TO contact_number;
ALTER TABLE staff_members RENAME COLUMN office_room TO room_code;
ALTER TABLE work_projects RENAME COLUMN status TO workflow_state;
ALTER TABLE work_projects RENAME COLUMN budget_estimate TO funding_total;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO time_budget;
ALTER TABLE project_tasks RENAME COLUMN due_date TO completion_deadline;
ALTER TABLE corporate_departments RENAME COLUMN manager_name TO supervisor_name;
ALTER TABLE corporate_departments RENAME COLUMN contact_email TO support_email;
ALTER TABLE work_logs RENAME COLUMN is_flagged TO flag_status;
ALTER TABLE work_logs RENAME COLUMN importance_level TO priority_level;
ALTER TABLE work_projects RENAME COLUMN category TO task_category;
ALTER TABLE work_projects RENAME COLUMN internal_code TO project_alias;
ALTER TABLE staff_members RENAME COLUMN date_of_birth TO birth_date;
ALTER TABLE staff_members RENAME COLUMN emergency_contact TO contact_person;
ALTER TABLE corporate_departments RENAME COLUMN floor_number TO building_level;
ALTER TABLE corporate_departments RENAME COLUMN has_kitchen TO pantry_available;
ALTER TABLE project_tasks RENAME COLUMN is_archived TO archive_status;
ALTER TABLE project_tasks RENAME COLUMN complexity_score TO task_difficulty;
ALTER TABLE assignment_map RENAME COLUMN assigned_since TO inception_date;
ALTER TABLE assignment_map RENAME COLUMN active_status TO current_status;