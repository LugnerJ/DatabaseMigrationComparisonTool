DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(500),
    joined_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    completion_percentage INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Evans', 'diana@company.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Edward', 'Franklin', 'edward@company.com', 4, 80000);

INSERT INTO projects (project_name, department_id, status) VALUES ('Cloud Migration', 1, 'In Progress');
INSERT INTO projects (project_name, department_id, status) VALUES ('Hiring Drive', 2, 'Planning');
INSERT INTO projects (project_name, department_id, status) VALUES ('Social Media Blast', 3, 'Active');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, completion_percentage) VALUES (1, 'Refactor Auth', 1, 1, 50);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, completion_percentage) VALUES (1, 'Database Indexing', 2, 2, 20);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, completion_percentage) VALUES (2, 'Screen Candidates', 1, 3, 0);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, completion_percentage) VALUES (3, 'Design Ads', 2, 4, 10);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, completion_percentage) VALUES (1, 'Load Testing', 3, 2, 0);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE team_members ADD COLUMN designation VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

UPDATE departments SET internal_code = 'ENG01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR01' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'MKT01' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'SLS01' WHERE name = 'Sales';
UPDATE departments SET internal_code = 'OPS01' WHERE name = 'Operations';

UPDATE employees SET office_room = '101' WHERE id = 1;
UPDATE employees SET office_room = '102' WHERE id = 2;
UPDATE employees SET office_room = '201' WHERE id = 3;
UPDATE employees SET office_room = '301' WHERE id = 4;
UPDATE employees SET office_room = '401' WHERE id = 5;

UPDATE projects SET priority_level = 1 WHERE project_name = 'Cloud Migration';
UPDATE projects SET priority_level = 2 WHERE project_name = 'Hiring Drive';
UPDATE projects SET priority_level = 3 WHERE project_name = 'Social Media Blast';

ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE team_members ADD COLUMN project_id INTEGER REFERENCES projects(id);
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN active_projects_count INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(100);

UPDATE employees SET job_title = 'Senior Developer' WHERE id = 1;
UPDATE employees SET job_title = 'Junior Developer' WHERE id = 2;
UPDATE employees SET job_title = 'HR Specialist' WHERE id = 3;
UPDATE employees SET job_title = 'Marketing Lead' WHERE id = 4;
UPDATE employees SET job_title = 'Sales Associate' WHERE id = 5;

UPDATE projects SET phase = 'Initiation' WHERE id = 1;
UPDATE projects SET phase = 'Analysis' WHERE id = 2;
UPDATE projects SET phase = 'Execution' WHERE id = 3;

ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE team_members ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN site_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;

UPDATE projects SET risk_level = 'High' WHERE id = 1;
UPDATE projects SET risk_level = 'Low' WHERE id = 2;
UPDATE projects SET risk_level = 'Medium' WHERE id = 3;

ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE team_members ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE employees ADD COLUMN birth_date DATE;