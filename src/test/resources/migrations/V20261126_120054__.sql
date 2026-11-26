DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_details(emp_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    status VARCHAR(20) DEFAULT 'open'
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (dept_name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (dept_name, budget, location) VALUES ('HR', 100000.00, 'Chicago');

INSERT INTO employee_details (first_name, last_name, email, dept_id) VALUES ('John', 'Doe', 'john.doe@example.com', 1);
INSERT INTO employee_details (first_name, last_name, email, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1);
INSERT INTO employee_details (first_name, last_name, email, dept_id) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2);
INSERT INTO employee_details (first_name, last_name, email, dept_id) VALUES ('Bob', 'White', 'bob.white@example.com', 3);

INSERT INTO projects (project_name, start_date, end_date, manager_id) VALUES ('Database Migration', '2023-01-01', '2023-06-30', 1);
INSERT INTO projects (project_name, start_date, end_date, manager_id) VALUES ('Brand Refresh', '2023-02-01', '2023-12-31', 3);

INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, emp_id, role) VALUES (2, 3, 'Lead');

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, status) VALUES (1, 'Schema Design', 1, 1, 'completed');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, status) VALUES (1, 'Data Migration', 2, 2, 'in_progress');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, status) VALUES (1, 'Testing', 3, 1, 'open');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, status) VALUES (2, 'Design Assets', 1, 3, 'in_progress');

ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN description TEXT DEFAULT 'No description provided';
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;

COMMENT ON TABLE departments IS 'Organization department data';
COMMENT ON TABLE employee_details IS 'Employee personal and professional information';
COMMENT ON TABLE projects IS 'Active company projects';
COMMENT ON TABLE project_tasks IS 'Granular task tracking for projects';
COMMENT ON COLUMN departments.budget IS 'Annual allocation per department';
COMMENT ON COLUMN employee_details.hire_date IS 'Original date of joining the firm';
COMMENT ON COLUMN projects.project_name IS 'Official name of the initiative';
COMMENT ON COLUMN project_tasks.status IS 'Current lifecycle state of the task';

CREATE INDEX idx_emp_dept ON employee_details(dept_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_member_proj ON project_members(project_id);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_proj_name ON projects(project_name);
CREATE INDEX idx_emp_email ON employee_details(email);

VACUUM ANALYZE departments;
VACUUM ANALYZE employee_details;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_tasks;
VACUUM ANALYZE project_members;