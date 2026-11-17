DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE employee_profiles (
    employee_id INTEGER PRIMARY KEY,
    biography TEXT,
    skills TEXT[],
    years_of_experience INTEGER,
    FOREIGN KEY (employee_id) REFERENCES employees(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (project_id) REFERENCES projects(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    milestone_id INTEGER,
    title VARCHAR(255),
    assigned_to INTEGER,
    priority INTEGER,
    FOREIGN KEY (milestone_id) REFERENCES project_milestones(id),
    FOREIGN KEY (assigned_to) REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER,
    author_id INTEGER,
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES project_tasks(id),
    FOREIGN KEY (author_id) REFERENCES employees(id)
);

CREATE TABLE project_assignments (
    project_id INTEGER,
    employee_id INTEGER,
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id),
    FOREIGN KEY (project_id) REFERENCES projects(id),
    FOREIGN KEY (employee_id) REFERENCES employees(id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON employee_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Data Science', 300000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 3, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-10');

INSERT INTO employee_profiles (employee_id, biography, skills, years_of_experience) VALUES (1, 'Senior Engineer', ARRAY['Java', 'SQL', 'Python'], 10);
INSERT INTO employee_profiles (employee_id, biography, skills, years_of_experience) VALUES (2, 'Data Architect', ARRAY['R', 'Python', 'Spark'], 8);
INSERT INTO employee_profiles (employee_id, biography, skills, years_of_experience) VALUES (3, 'HR Specialist', ARRAY['Management', 'Communication'], 5);

INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Migration Alpha', 'Database migration project', '2023-01-01', '2023-06-30', 'IN_PROGRESS');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Cloud Shift', 'Moving to cloud infra', '2023-07-01', '2023-12-31', 'PLANNED');

INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Schema Design', '2023-02-15');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Data Migration', '2023-05-20');

INSERT INTO project_tasks (milestone_id, title, assigned_to, priority) VALUES (1, 'Draft Tables', 1, 1);
INSERT INTO project_tasks (milestone_id, title, assigned_to, priority) VALUES (1, 'Review Indices', 2, 2);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Looks good so far.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Need to verify performance.');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Support');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE employees ADD COLUMN salary_level INTEGER;
ALTER TABLE employee_profiles ADD COLUMN certification_count INTEGER;
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER;