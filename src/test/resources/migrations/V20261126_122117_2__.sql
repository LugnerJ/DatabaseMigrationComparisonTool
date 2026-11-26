DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary_grade INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    contact_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    estimated_hours INTEGER,
    description TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_score INTEGER,
    task_type VARCHAR(50)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assignment_start DATE,
    assignment_end DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT, UPDATE(is_completed) ON project_tasks TO staff_member;
GRANT SELECT, INSERT ON task_comments TO staff_member;

INSERT INTO departments (name, code, office_location, budget_allocation) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget_allocation) VALUES ('Marketing', 'MKT', 'Building B', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title) VALUES (1, 'John', 'Doe', 'jdoe@example.com', '2020-01-15', 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title) VALUES (1, 'Jane', 'Smith', 'jsmith@example.com', '2021-03-22', 'Developer');
INSERT INTO projects (owner_id, title, status, priority_level) VALUES (1, 'Migration Core', 'In Progress', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, difficulty_score) VALUES (1, 2, 'Setup Schemas', 5);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial migration setup started.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend lead');

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN skill_set VARCHAR(500);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_points INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;

INSERT INTO departments (name, code, office_location, budget_allocation) VALUES ('HR', 'HRM', 'Building C', 100000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title) VALUES (3, 'Alice', 'Brown', 'abrown@example.com', '2019-11-01', 'HR Manager');
INSERT INTO projects (owner_id, title, status, priority_level) VALUES (3, 'Policy Update', 'Planning', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, difficulty_score) VALUES (2, 3, 'Draft Handbook', 2);
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 3, 'Drafting initial pages.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Lead Coordinator');

INSERT INTO departments (name, code, office_location, budget_allocation) VALUES ('Sales', 'SLS', 'Building D', 300000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title) VALUES (4, 'Bob', 'White', 'bwhite@example.com', '2022-05-10', 'Sales Rep');
INSERT INTO projects (owner_id, title, status, priority_level) VALUES (4, 'Client Outreach', 'Active', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, difficulty_score) VALUES (3, 4, 'Call List', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 4, 'Daily target reached.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 4, 'Representative');

UPDATE employees SET salary_grade = 5 WHERE id = 1;
UPDATE employees SET salary_grade = 4 WHERE id = 2;
UPDATE employees SET salary_grade = 4 WHERE id = 3;
UPDATE employees SET salary_grade = 3 WHERE id = 4;
UPDATE projects SET estimated_hours = 120 WHERE id = 1;
UPDATE project_tasks SET estimated_points = 8 WHERE id = 1;
UPDATE task_comments SET reaction_code = 1 WHERE id = 1;
UPDATE project_assignments SET allocation_percentage = 100 WHERE id = 1;

ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN is_private SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN is_lead SET DEFAULT FALSE;

-- End of Migration Script
;