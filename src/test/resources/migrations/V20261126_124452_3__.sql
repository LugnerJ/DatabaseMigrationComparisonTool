DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building A', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building B', 400000.00);

INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Bob', 'White', 'bob.white@corp.com', 3);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', 4);

INSERT INTO projects (project_name, manager_id, status) VALUES ('Alpha', 1, 'In Progress');
INSERT INTO projects (project_name, manager_id, status) VALUES ('Beta', 2, 'Planning');
INSERT INTO projects (project_name, manager_id, status) VALUES ('Gamma', 1, 'Completed');

INSERT INTO tasks (project_id, title, assigned_to, priority) VALUES (1, 'Setup DB', 1, 1);
INSERT INTO tasks (project_id, title, assigned_to, priority) VALUES (1, 'API Design', 2, 1);
INSERT INTO tasks (project_id, title, assigned_to, priority) VALUES (2, 'Design UI', 1, 2);

INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (1, 2, 'Developer', 80);
INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (2, 1, 'Consultant', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;

UPDATE departments SET manager_name = 'Sarah' WHERE name = 'Engineering';
UPDATE departments SET manager_name = 'Mike' WHERE name = 'HR';
UPDATE departments SET manager_name = 'Lucy' WHERE name = 'Marketing';
UPDATE departments SET manager_name = 'Tom' WHERE name = 'Finance';
UPDATE departments SET manager_name = 'Anna' WHERE name = 'Operations';

UPDATE projects SET priority_level = 1 WHERE project_name = 'Alpha';
UPDATE projects SET priority_level = 2 WHERE project_name = 'Beta';
UPDATE projects SET priority_level = 3 WHERE project_name = 'Gamma';

UPDATE tasks SET estimated_hours = 40 WHERE title = 'Setup DB';
UPDATE tasks SET estimated_hours = 60 WHERE title = 'API Design';
UPDATE tasks SET estimated_hours = 20 WHERE title = 'Design UI';

ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN phone_number TO contact_number;

ALTER TABLE projects RENAME TO company_projects;
ALTER TABLE company_projects RENAME COLUMN priority_level TO importance;

ALTER TABLE tasks RENAME TO project_tasks;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO duration_hours;

ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE company_departments RENAME COLUMN manager_name TO department_head;

ALTER TABLE project_assignments RENAME TO team_assignments;
ALTER TABLE team_assignments RENAME COLUMN hours_allocated TO total_hours;

UPDATE staff_members SET contact_number = '555-0101' WHERE first_name = 'John';
UPDATE staff_members SET contact_number = '555-0102' WHERE first_name = 'Jane';
UPDATE staff_members SET contact_number = '555-0103' WHERE first_name = 'Alice';
UPDATE staff_members SET contact_number = '555-0104' WHERE first_name = 'Bob';
UPDATE staff_members SET contact_number = '555-0105' WHERE first_name = 'Charlie';

UPDATE company_projects SET importance = 10 WHERE project_name = 'Alpha';
UPDATE company_projects SET importance = 5 WHERE project_name = 'Beta';
UPDATE company_projects SET importance = 1 WHERE project_name = 'Gamma';

UPDATE project_tasks SET duration_hours = 50 WHERE title = 'Setup DB';
UPDATE project_tasks SET duration_hours = 70 WHERE title = 'API Design';
UPDATE project_tasks SET duration_hours = 30 WHERE title = 'Design UI';

UPDATE company_departments SET department_head = 'Sarah J.' WHERE name = 'Engineering';
UPDATE company_departments SET department_head = 'Mike D.' WHERE name = 'HR';
UPDATE company_departments SET department_head = 'Lucy L.' WHERE name = 'Marketing';
UPDATE company_departments SET department_head = 'Tom K.' WHERE name = 'Finance';
UPDATE company_departments SET department_head = 'Anna P.' WHERE name = 'Operations';

UPDATE team_assignments SET total_hours = 120 WHERE role_name = 'Lead';
UPDATE team_assignments SET total_hours = 90 WHERE role_name = 'Developer';
UPDATE team_assignments SET total_hours = 30 WHERE role_name = 'Consultant'