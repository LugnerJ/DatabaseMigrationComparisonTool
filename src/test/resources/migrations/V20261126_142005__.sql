DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS readonly_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    priority_score INTEGER DEFAULT 0,
    status_code VARCHAR(20)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(250),
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER DEFAULT 0
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE departments ADD COLUMN established_year INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;

INSERT INTO employees (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO departments (dept_name, location_city) VALUES ('Engineering', 'New York');
INSERT INTO departments (dept_name, location_city) VALUES ('Marketing', 'Chicago');
INSERT INTO projects (project_title, dept_id) VALUES ('Alpha Phase', 1);
INSERT INTO projects (project_title, dept_id) VALUES ('Beta Market', 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Design DB', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Write Docs', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Ad Campaign', 100);

UPDATE employees SET salary_level = 5 WHERE first_name = 'John';
UPDATE projects SET status_code = 'IN_PROGRESS' WHERE project_title = 'Alpha Phase';
UPDATE project_tasks SET completion_percentage = 50 WHERE task_name = 'Design DB';
UPDATE departments SET budget = 500000.00 WHERE dept_name = 'Engineering';

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_dept ON projects(dept_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_member_proj ON project_members(project_id);
CREATE INDEX idx_dept_name ON departments(dept_name);

ALTER TABLE employees RENAME COLUMN internal_code TO hr_code;
ALTER TABLE projects RENAME COLUMN project_title TO project_name;
ALTER TABLE project_tasks RENAME COLUMN actual_hours TO spent_hours;
ALTER TABLE departments RENAME COLUMN location_city TO city_name;

COMMENT ON TABLE employees IS 'Table storing personal data for all organization employees';
COMMENT ON COLUMN employees.salary_level IS 'Internal pay grade identifier';
COMMENT ON TABLE projects IS 'Active company projects and their metadata';
COMMENT ON TABLE project_tasks IS 'Individual tasks broken down for projects';

INSERT INTO employees (first_name, last_name, email) VALUES ('Admin', 'Root', 'admin@org.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Guest', 'User', 'guest@org.com');
INSERT INTO departments (dept_name, city_name) VALUES ('Research', 'San Francisco');
INSERT INTO projects (project_name, dept_id) VALUES ('Quantum R&D', 3);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (3, 'Basic Research', 200);

UPDATE employees SET is_active = FALSE WHERE email = 'guest@org.com';
UPDATE projects SET priority_score = 10 WHERE project_name = 'Quantum R&D';
UPDATE project_tasks SET priority_level = 1 WHERE task_name = 'Basic Research';
UPDATE departments SET established_year = 2020 WHERE dept_name = 'Research';

VACUUM ANALYZE employees;
VACUUM ANALYZE departments;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_tasks;