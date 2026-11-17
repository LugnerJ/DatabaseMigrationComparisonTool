DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    client_name VARCHAR(255),
    contract_value NUMERIC(15, 2)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    hours_allocated NUMERIC(6, 2),
    assigned_at DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 200000.00);
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Operations', 'Building A', 300000.00);
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Research', 'Building D', 750000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000.00, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000.00, 'Software Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, '2019-11-05', 70000.00, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) VALUES ('Diana', 'Evans', 'diana@company.com', 3, '2022-06-12', 75000.00, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) VALUES ('Edward', 'Frank', 'edward@company.com', 5, '2018-08-30', 110000.00, 'Senior Scientist');

INSERT INTO projects (title, description, start_date, status, priority_level, client_name, contract_value) VALUES ('Cloud Migration', 'Moving internal servers to AWS', '2023-01-01', 'In Progress', 1, 'Global Corp', 1200000.00);
INSERT INTO projects (title, description, start_date, status, priority_level, client_name, contract_value) VALUES ('Website Redesign', 'Updating corporate front-end', '2023-02-15', 'Planning', 2, 'Local Business', 50000.00);
INSERT INTO projects (title, description, start_date, status, priority_level, client_name, contract_value) VALUES ('Data Analytics', 'Building warehouse dashboards', '2023-03-01', 'Active', 1, 'Analytics Inc', 300000.00);
INSERT INTO projects (title, description, start_date, status, priority_level, client_name, contract_value) VALUES ('Employee Portal', 'Internal HR portal', '2023-04-10', 'Active', 3, 'Internal', 0.00);
INSERT INTO projects (title, description, start_date, status, priority_level, client_name, contract_value) VALUES ('Legacy System', 'Maintaining cobol systems', '2022-01-01', 'Ongoing', 4, 'Government', 500000.00);

INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (1, 1, 'Network Setup', 'Configure VPC and subnets', '2023-05-01', 40.00);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (1, 2, 'Database Migration', 'Migrate schema to RDS', '2023-05-15', 80.00);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (2, 2, 'Design Mockups', 'Create wireframes', '2023-06-01', 20.00);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (3, 5, 'Algorithm Research', 'Research cluster options', '2023-06-15', 60.00);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (4, 3, 'Requirements Gathering', 'Meet with HR department', '2023-07-01', 10.00);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Migration script is running slowly');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 2, 'Waiting for marketing approval');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 5, 'Found a promising new approach');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 3, 'HR needs access to documentation');

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated, assigned_at) VALUES (1, 1, 'Lead', 160.00, '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated, assigned_at) VALUES (1, 2, 'Developer', 320.00, '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated, assigned_at) VALUES (2, 2, 'Designer', 40.00, '2023-02-15');
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated, assigned_at) VALUES (3, 5, 'Scientist', 200.00, '2023-03-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated, assigned_at) VALUES (4, 3, 'Coordinator', 80.00, '2023-04-10');

ALTER TABLE employees ADD COLUMN personal_note TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20) DEFAULT 'Low';
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

UPDATE projects SET is_confidential = TRUE WHERE contract_value > 1000000.00;
UPDATE tasks SET severity = 'High' WHERE estimated_hours > 50.00;
UPDATE employees SET personal_note = 'Needs updated hardware' WHERE salary < 80000.00;
UPDATE departments SET phone_number = '555-0100' WHERE name = 'Engineering';
UPDATE project_assignments SET is_billable = FALSE WHERE project_id = 4;

-- End of migration script sequence;