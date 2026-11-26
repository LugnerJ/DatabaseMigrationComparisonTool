DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    notes TEXT
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO service_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO service_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO service_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO service_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO service_admin;

GRANT SELECT ON TABLE departments TO data_analyst;
GRANT SELECT ON TABLE employees TO data_analyst;
GRANT SELECT ON TABLE projects TO data_analyst;
GRANT SELECT ON TABLE project_members TO data_analyst;
GRANT SELECT ON TABLE project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000, 'DevOps Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 60000, 'Marketing Specialist');

INSERT INTO projects (title, description, priority, department_id) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', 1, 1);
INSERT INTO projects (title, description, priority, department_id) VALUES ('Campaign Q4', 'Social media marketing push', 2, 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Support');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Manager');

INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Inventory Analysis', 'Completed', 20);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Cloud Architecture Design', 'In Progress', 40);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (2, 'Social Media Creatives', 'Pending', 30);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (2, 'Budget Approval', 'Pending', 5);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);

UPDATE departments SET internal_code = 'ENG-001' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-001' WHERE name = 'Marketing';

UPDATE employees SET phone_number = '555-0101' WHERE email = 'alice@company.com';
UPDATE employees SET phone_number = '555-0102' WHERE email = 'bob@company.com';

UPDATE projects SET manager_id = 1 WHERE title = 'Cloud Migration';
UPDATE projects SET manager_id = 3 WHERE title = 'Campaign Q4';

UPDATE project_tasks SET priority_level = 'High' WHERE task_name = 'Cloud Architecture Design';
UPDATE project_tasks SET priority_level = 'Medium' WHERE task_name = 'Inventory Analysis';
UPDATE project_tasks SET priority_level = 'Low' WHERE task_name = 'Social Media Creatives';
UPDATE project_tasks SET priority_level = 'High' WHERE task_name = 'Budget Approval';

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_member_emp ON project_members(employee_id);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_proj_priority ON projects(priority);
CREATE INDEX idx_member_role ON project_members(role);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);