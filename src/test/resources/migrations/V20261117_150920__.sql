DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INT DEFAULT 1,
    performance_rating DECIMAL(3, 2),
    office_location VARCHAR(50)
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget_code VARCHAR(20),
    head_employee_id INT REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(20) DEFAULT 'planned',
    priority_level INT DEFAULT 1,
    department_id INT REFERENCES departments(department_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_start DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    estimated_hours INT,
    completed_percentage INT DEFAULT 0,
    deadline_date DATE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    assignment_type VARCHAR(50),
    is_primary_lead BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO employees (first_name, last_name, email, office_location) VALUES ('John', 'Doe', 'jdoe@example.com', 'New York');
INSERT INTO employees (first_name, last_name, email, office_location) VALUES ('Jane', 'Smith', 'jsmith@example.com', 'London');
INSERT INTO departments (department_name, budget_code) VALUES ('Engineering', 'ENG-101');
INSERT INTO projects (project_name, department_id) VALUES ('Migration Alpha', 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Schema Design', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Data Import', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Testing', 30);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Deployment', 10);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial phase started.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Design approved.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Data clean up pending.');
INSERT INTO project_assignments (project_id, employee_id, assignment_type) VALUES (1, 1, 'Technical Lead');
INSERT INTO project_assignments (project_id, employee_id, assignment_type) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Contributor');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN ssn_masked VARCHAR(20);
ALTER TABLE employees ADD COLUMN current_department_id INT REFERENCES departments(department_id);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_level INT DEFAULT 0;
INSERT INTO employees (first_name, last_name, email, office_location) VALUES ('Alice', 'Brown', 'abrown@example.com', 'Berlin');
INSERT INTO employees (first_name, last_name, email, office_location) VALUES ('Bob', 'White', 'bwhite@example.com', 'Paris');
INSERT INTO employees (first_name, last_name, email, office_location) VALUES ('Charlie', 'Green', 'cgreen@example.com', 'Tokyo');
INSERT INTO departments (department_name, budget_code) VALUES ('HR', 'HR-500');
INSERT INTO departments (department_name, budget_code) VALUES ('Sales', 'SLS-200');
INSERT INTO projects (project_name, department_id) VALUES ('Retention Strategy', 2);
INSERT INTO projects (project_name, department_id) VALUES ('Global Expansion', 3);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'KPI Analysis', 50);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Employee Survey', 25);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (3, 'Market Research', 100);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (3, 'Legal Review', 60);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'High priority analysis.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 4, 'Waiting for HR approval.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 5, 'Market research completed.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (6, 3, 'Legal team reviewing.');
INSERT INTO project_assignments (project_id, employee_id, assignment_type) VALUES (2, 3, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, assignment_type) VALUES (3, 4, 'Regional Manager');
INSERT INTO project_assignments (project_id, employee_id, assignment_type) VALUES (3, 5, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 3, 'HR Lead');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (3, 4, 'Strategist');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (3, 5, 'Lead Analyst');
UPDATE employees SET performance_rating = 4.5 WHERE employee_id = 1;
UPDATE employees SET performance_rating = 4.2 WHERE employee_id = 2;
UPDATE employees SET performance_rating = 3.9 WHERE employee_id = 3;
UPDATE employees SET performance_rating = 4.8 WHERE employee_id = 4;
UPDATE employees SET performance_rating = 4.1 WHERE employee_id = 5;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 25000.00 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 150000.00 WHERE project_id = 3;
UPDATE project_tasks SET is_flagged = TRUE WHERE estimated_hours > 80;
UPDATE task_comments SET importance_level = 5 WHERE comment_text LIKE '%urgent%';
UPDATE task_comments SET importance_level = 1 WHERE comment_text LIKE '%update%';
UPDATE task_comments SET importance_level = 3 WHERE importance_level = 0;
COMMIT;