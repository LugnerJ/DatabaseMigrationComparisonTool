DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    status VARCHAR(50),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'Marketing', 200000.00, 'Building B');
INSERT INTO departments (dept_id, name, budget, location) VALUES (3, 'HR', 100000.00, 'Building C');
INSERT INTO departments (dept_id, name, budget, location) VALUES (4, 'Finance', 300000.00, 'Building D');
INSERT INTO departments (dept_id, name, budget, location) VALUES (5, 'Operations', 400000.00, 'Building E');

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 95000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 75000, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 90000, 4);

INSERT INTO projects (project_id, title, description, manager_id) VALUES (1, 'Cloud Migration', 'Migrate on-premise servers to cloud', 101);
INSERT INTO projects (project_id, title, description, manager_id) VALUES (2, 'Q3 Marketing Plan', 'Strategy for Q3 growth', 103);
INSERT INTO projects (project_id, title, description, manager_id) VALUES (3, 'Budget Audit', 'Full fiscal audit', 104);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completed_hours INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER;

INSERT INTO project_tasks (project_id, title, status, priority, assigned_to, estimated_hours) VALUES (1, 'Setup VPC', 'In Progress', 1, 102, 40);
INSERT INTO project_tasks (project_id, title, status, priority, assigned_to, estimated_hours) VALUES (1, 'Data Backup', 'Pending', 2, 101, 20);
INSERT INTO project_tasks (project_id, title, status, priority, assigned_to, estimated_hours) VALUES (2, 'Social Ads', 'Planned', 1, 103, 15);
INSERT INTO project_tasks (project_id, title, status, priority, assigned_to, estimated_hours) VALUES (3, 'Tax Review', 'Pending', 1, 104, 80);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '3 months' WHERE project_id = 1;
UPDATE project_tasks SET status = 'Completed', updated_at = CURRENT_TIMESTAMP WHERE status = 'Planned' AND priority = 1;

ALTER TABLE employees ADD COLUMN active_status VARCHAR(10) DEFAULT 'active';
ALTER TABLE departments ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN designation VARCHAR(100);

DELETE FROM project_tasks WHERE project_id = 2 AND status = 'Cancelled';

INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 101, 'Lead');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 102, 'Developer');
INSERT INTO project_members (project_id, emp_id, role) VALUES (2, 103, 'Planner');

UPDATE departments SET budget = budget + 50000 WHERE dept_id = 4;
UPDATE employees SET email = 'alice.smith@corp.com' WHERE emp_id = 101;
UPDATE projects SET title = 'Strategic Cloud Migration' WHERE project_id = 1;

ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN title SET DATA TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN title SET DATA TYPE VARCHAR(1000);

INSERT INTO project_tasks (project_id, title, status, priority, assigned_to, estimated_hours) VALUES (3, 'Compliance Check', 'Pending', 2, 104, 40);
INSERT INTO project_tasks (project_id, title, status, priority, assigned_to, estimated_hours) VALUES (2, 'SEO Strategy', 'Pending', 2, 103, 30);

UPDATE employees SET salary = salary + 1000 WHERE salary < 80000;
UPDATE projects SET is_active = FALSE WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET status = 'In Progress' WHERE status = 'Pending' AND priority = 1;

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;

INSERT INTO project_members (project_id, emp_id, role) VALUES (3, 104, 'Financial Lead');

UPDATE project_tasks SET completed_hours = 10 WHERE task_id = 1;
UPDATE project_tasks SET completed_hours = 5 WHERE task_id = 2;

ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';

UPDATE employees SET performance_rating = 4.5 WHERE emp_id = 101;
UPDATE employees SET performance_rating = 4.0 WHERE emp_id = 102;
UPDATE employees SET performance_rating = 4.2 WHERE emp_id = 103;
UPDATE employees SET performance_rating = 4.8 WHERE emp_id = 104;

INSERT INTO project_tasks (project_id, title, status, priority, assigned_to, estimated_hours) VALUES (1, 'Load Testing', 'Planned', 3, 102, 20);

UPDATE projects SET priority_level = 'high' WHERE project_id = 1;
UPDATE projects SET priority_level = 'medium' WHERE project_id = 2;
UPDATE projects SET priority_level = 'high' WHERE project_id = 3;

ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);

UPDATE departments SET is_remote = TRUE WHERE dept_id = 1;
UPDATE projects SET budget_limit = 100000.00 WHERE project_id = 1;

INSERT INTO project_tasks (project_id, title, status, priority, assigned_to, estimated_hours) VALUES (3, 'Final Signoff', 'Planned', 1, 104, 5);

UPDATE project_tasks SET status = 'Cancelled' WHERE task_id = 5;

ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_number VARCHAR(20);

UPDATE employees SET emergency_contact_name = 'John Doe' WHERE emp_id = 101;
UPDATE employees SET emergency_contact_name = 'Jane Doe' WHERE emp_id = 102;

ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
UPDATE project_tasks SET tags = 'infrastructure' WHERE project_id = 1;
UPDATE project_tasks SET tags = 'marketing' WHERE project_id = 2;
UPDATE project_tasks SET tags = 'finance' WHERE project_id = 3;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;

ALTER TABLE projects ADD COLUMN objective VARCHAR(1000);
UPDATE projects SET objective = 'Complete by EOY' WHERE project_id = 1;

INSERT INTO project_members (project_id, emp_id, role) VALUES (3, 101, 'Reviewer');

UPDATE project_tasks SET status = 'Completed' WHERE project_id = 3 AND priority = 1;
UPDATE projects SET progress_percentage = 100 WHERE project_id = 3;

ALTER TABLE departments ADD COLUMN region VARCHAR(100);
UPDATE departments SET region = 'North America' WHERE dept_id = 1;
UPDATE departments SET region = 'Europe' WHERE dept_id = 2;
UPDATE departments SET region = 'Asia' WHERE dept_id = 3;
UPDATE departments SET region = 'Global' WHERE dept_id = 4;
UPDATE departments SET region = 'Global' WHERE dept_id = 5;

INSERT INTO project_tasks (project_id, title, status, priority, assigned_to, estimated_hours) VALUES (2, 'Content Creation', 'Planned', 2, 103, 50);

UPDATE employees SET performance_rating = 5.0 WHERE emp_id = 104;

ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
UPDATE employees SET employment_type = 'Full-Time' WHERE emp_id > 0;

ALTER TABLE projects ADD COLUMN total_tasks INTEGER DEFAULT 0;
UPDATE projects SET total_tasks = 5 WHERE project_id = 1;
UPDATE projects SET total_tasks = 3 WHERE project_id = 2;
UPDATE projects SET total_tasks = 2 WHERE project_id = 3;

ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
UPDATE project_tasks SET is_billable = FALSE WHERE project_id = 3 AND priority = 1;

COMMIT;