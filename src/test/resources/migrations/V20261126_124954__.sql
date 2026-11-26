DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    department_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE team_members (
    member_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    role_title VARCHAR(50),
    joining_date DATE,
    skills TEXT[],
    performance_rating INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    project_status VARCHAR(20),
    priority_level INT
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    task_title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_text TEXT,
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    allocation_percentage INT,
    assignment_start DATE,
    assignment_end DATE
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON team_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 95000.00, 'MGT');

INSERT INTO projects (project_id, project_name, start_date, budget, project_status, priority_level) VALUES (101, 'Alpha', '2023-01-01', 500000.00, 'IN_PROGRESS', 1);
INSERT INTO projects (project_id, project_name, start_date, budget, project_status, priority_level) VALUES (102, 'Beta', '2023-06-01', 250000.00, 'PLANNING', 2);

INSERT INTO tasks (task_id, project_id, assigned_to, task_title, description, due_date, estimated_hours) VALUES (1, 101, 1, 'Database Migration', 'Migrate old records to new schema', '2024-12-31', 40);
INSERT INTO tasks (task_id, project_id, assigned_to, task_title, description, due_date, estimated_hours) VALUES (2, 101, 2, 'API Design', 'Design REST endpoints', '2024-11-15', 60);

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1, 3, 'Make sure to follow migration guidelines');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (2, 2, 1, 'API documentation is pending');

INSERT INTO team_members (member_id, employee_id, role_title, skills, performance_rating) VALUES (1, 1, 'Lead Engineer', ARRAY['PostgreSQL', 'Python', 'Docker'], 5);
INSERT INTO team_members (member_id, employee_id, role_title, skills, performance_rating) VALUES (2, 2, 'Developer', ARRAY['JavaScript', 'CSS'], 4);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, allocation_percentage, assignment_start) VALUES (1, 101, 1, 100, '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, allocation_percentage, assignment_start) VALUES (2, 101, 2, 50, '2023-01-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead INT REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE team_members ADD COLUMN office_location VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN phase_id INT;

UPDATE employees SET middle_name = 'Ann' WHERE employee_id = 1;
UPDATE projects SET project_lead = 3 WHERE project_id = 101;
UPDATE tasks SET severity_level = 'HIGH' WHERE task_id = 1;
UPDATE task_comments SET is_flagged = TRUE WHERE comment_id = 1;
UPDATE team_members SET office_location = 'New York' WHERE member_id = 1;
UPDATE project_assignments SET phase_id = 1 WHERE assignment_id = 1;

ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE projects RENAME TO initiative_catalog;
ALTER TABLE tasks RENAME TO project_tasks;
ALTER TABLE task_comments RENAME TO feedback_threads;
ALTER TABLE team_members RENAME TO squad_members;
ALTER TABLE project_assignments RENAME TO resource_allocations;