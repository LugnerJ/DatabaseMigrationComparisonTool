DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Building B', 1000000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building C', 2000000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Building D', 3000000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Building E', 1500000.00);

INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 90000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', 95000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Brown', 'bbrown@corp.com', 60000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (3, 'Alice', 'White', 'awhite@corp.com', 75000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (4, 'Charlie', 'Black', 'cblack@corp.com', 80000);

INSERT INTO projects (project_name, status) VALUES ('Cloud Migration', 'Active');
INSERT INTO projects (project_name, status) VALUES ('Mobile App', 'Planned');
INSERT INTO projects (project_name, status) VALUES ('Data Warehouse', 'Completed');
INSERT INTO projects (project_name, status) VALUES ('Security Audit', 'Active');
INSERT INTO projects (project_name, status) VALUES ('Market Research', 'Planned');

INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Setup VPC', 1);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Migrate DB', 1);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (2, 1, 'UI Design', 2);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (3, 4, 'Report Generation', 3);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (4, 2, 'Patch Servers', 1);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Almost finished');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Dependencies pending');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 4, 'Design looks good');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 3, 'Data needs cleaning');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 1, 'Schedule maintenance');

INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (2, 1, 'Developer');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (3, 4, 'Analyst');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (4, 2, 'DevOps');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN bio TEXT;

ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN total_estimated_hours INTEGER;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN meeting_room_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN has_remote_policy BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;

ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN tags TEXT[];

ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN version_hash VARCHAR(64);
ALTER TABLE task_comments ADD COLUMN attachment_url VARCHAR(500);

ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assignment_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN review_due_date DATE;

UPDATE employees SET bio = 'Senior Engineer' WHERE emp_id = 1;
UPDATE employees SET bio = 'System Architect' WHERE emp_id = 2;
UPDATE employees SET bio = 'HR Specialist' WHERE emp_id = 3;
UPDATE employees SET bio = 'Marketing Manager' WHERE emp_id = 4;
UPDATE employees SET bio = 'Sales Representative' WHERE emp_id = 5;

UPDATE projects SET total_estimated_hours = 120 WHERE project_id = 1;
UPDATE projects SET total_estimated_hours = 200 WHERE project_id = 2;
UPDATE projects SET total_estimated_hours = 80 WHERE project_id = 3;
UPDATE projects SET total_estimated_hours = 40 WHERE project_id = 4;
UPDATE projects SET total_estimated_hours = 60 WHERE project_id = 5;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'SAL-01' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'FIN-01' WHERE dept_id = 5;

UPDATE tasks SET estimated_hours = 20 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 2;
UPDATE tasks SET estimated_hours = 30 WHERE task_id = 3;
UPDATE tasks SET estimated_hours = 10 WHERE task_id = 4;
UPDATE tasks SET estimated_hours = 15 WHERE task_id = 5;

UPDATE task_comments SET sentiment_score = 0.85 WHERE comment_id = 1;
UPDATE task_comments SET sentiment_score = 0.90 WHERE comment_id = 2;
UPDATE task_comments SET sentiment_score = 0.75 WHERE comment_id = 3;
UPDATE task_comments SET sentiment_score = 0.60 WHERE comment_id = 4;
UPDATE task_comments SET sentiment_score = 0.95 WHERE comment_id = 5;

UPDATE project_assignments SET allocation_percentage = 100.00 WHERE assignment_id = 1;
UPDATE project_assignments SET allocation_percentage = 50.00 WHERE assignment_id = 2;
UPDATE project_assignments SET allocation_percentage = 75.00 WHERE assignment_id = 3;
UPDATE project_assignments SET allocation_percentage = 25.00 WHERE assignment_id = 4;
UPDATE project_assignments SET allocation_percentage = 100.00 WHERE assignment_id = 5;