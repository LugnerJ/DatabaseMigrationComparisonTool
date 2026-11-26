DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS manager_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    department_code VARCHAR(20)
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    head_employee_id INTEGER REFERENCES employees(employee_id),
    budget_allocation NUMERIC(20, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER DEFAULT 1,
    estimated_cost NUMERIC(18, 2)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    details TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(30);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(30);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;

INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 75000.00, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 95000.00, 'Manager');

INSERT INTO company_departments (department_name, location_city, budget_allocation) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO company_departments (department_name, location_city, budget_allocation) VALUES ('Operations', 'London', 3000000.00);

INSERT INTO projects (project_name, description, status, priority_level) VALUES ('Alpha Migration', 'Migrate legacy systems to PostgreSQL', 'In Progress', 1);
INSERT INTO projects (project_name, description, status, priority_level) VALUES ('Beta Security', 'Implement MFA and SSO', 'Pending', 2);

INSERT INTO project_tasks (project_id, task_name, details, estimated_hours, priority) VALUES (1, 'Schema Design', 'Define normalized structures', 40, 'High');
INSERT INTO project_tasks (project_id, task_name, details, estimated_hours, priority) VALUES (1, 'Query Optimization', 'Review index usage', 20, 'Medium');
INSERT INTO project_tasks (project_id, task_name, details, estimated_hours, priority) VALUES (2, 'Auth Integration', 'Integrate OIDC provider', 60, 'Critical');

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 2, 'Project Manager');

UPDATE employees SET salary = salary * 1.05 WHERE job_title = 'Software Engineer';
UPDATE projects SET status = 'Completed' WHERE progress_percentage = 100;
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Schema Design';

INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 82000.00, 'Analyst');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Bob', 'White', 'bob.white@corp.com', 68000.00, 'Tester');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', 72000.00, 'Support');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Diana', 'Black', 'diana.black@corp.com', 88000.00, 'Architect');

INSERT INTO project_tasks (project_id, task_name, details, estimated_hours, priority) SELECT 1, 'Documentation', 'Write technical specs', 10, 'Low' WHERE EXISTS (SELECT 1 FROM projects WHERE project_id = 1);

UPDATE projects SET estimated_cost = 150000.00 WHERE project_name = 'Alpha Migration';
UPDATE projects SET estimated_cost = 250000.00 WHERE project_name = 'Beta Security';

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 3, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 4, 'Tester');