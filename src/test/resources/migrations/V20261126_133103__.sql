DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'TODO',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 100000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', 2, 70000);

INSERT INTO projects (title, description, department_id, priority) VALUES ('Database Migration', 'Migrate all legacy systems to Postgres', 1, 1);
INSERT INTO projects (title, description, department_id, priority) VALUES ('Q4 Marketing Campaign', 'Launch new brand awareness ads', 2, 2);

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'DBA');

INSERT INTO project_tasks (project_id, task_name, estimated_hours, assigned_to) VALUES (1, 'Schema Design', 20, 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, assigned_to) VALUES (1, 'Data Import', 40, 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, assigned_to) VALUES (2, 'Ad Copywriting', 15, 3);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'PLANNED';
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

INSERT INTO departments (name, location, budget) VALUES ('R&D', 'Lab Wing', 1000000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Williams', 'alice.w@corp.com', 3, 95000);
INSERT INTO projects (title, description, department_id, priority) VALUES ('AI Research', 'Develop NLP models', 3, 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (3, 'Literature Review', 100);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (3, 'Data Labeling', 200);

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
UPDATE projects SET internal_code = 'PRJ-001' WHERE id = 1;
UPDATE projects SET internal_code = 'PRJ-002' WHERE id = 2;
UPDATE projects SET internal_code = 'PRJ-003' WHERE id = 3;

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
UPDATE departments SET floor_number = 1 WHERE name = 'Engineering';
UPDATE departments SET floor_number = 2 WHERE name = 'Marketing';

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie.b@corp.com', 1, 60000);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 4, 'Junior Dev');
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Testing', 4);

ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'OPEN';
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN bio TEXT;

INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Davis', 'eve.d@corp.com', 4, 75000);
INSERT INTO projects (title, description, department_id, priority) VALUES ('CRM Integration', 'Integrate SalesForce', 4, 1);

UPDATE projects SET status = 'IN_PROGRESS' WHERE title = 'Database Migration';
UPDATE employees SET bio = 'Senior Systems Architect' WHERE first_name = 'John';
UPDATE employees SET bio = 'Lead Database Engineer' WHERE first_name = 'Jane';

ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN secret_key VARCHAR(50);

INSERT INTO project_tasks (project_id, task_name) VALUES (4, 'Client Onboarding');
INSERT INTO project_tasks (project_id, task_name) VALUES (4, 'Reporting Module');

ALTER TABLE employees ADD COLUMN rank_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(50) DEFAULT 'North';

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Frank', 'Miller', 'frank.m@corp.com', 4, 82000);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (4, 5, 'Account Manager');

ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);

UPDATE departments SET cost_center = 'CC-100' WHERE name = 'Engineering';
UPDATE departments SET cost_center = 'CC-200' WHERE name = 'Marketing';
UPDATE departments SET cost_center = 'CC-300' WHERE name = 'Human Resources';
UPDATE departments SET cost_center = 'CC-400' WHERE name = 'Sales';

ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;

INSERT INTO projects (title, description) VALUES ('New Office Setup', 'Setup network and furniture');
INSERT INTO project_tasks (project_id, task_name) VALUES (5, 'Procurement');
INSERT INTO project_tasks (project_id, task_name) VALUES (5, 'Network Installation');

ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'PUBLIC';

UPDATE departments SET contact_person = 'Jane Smith' WHERE name = 'Engineering';
UPDATE departments SET contact_person = 'Bob Johnson' WHERE name = 'Marketing';
UPDATE departments SET contact_person = 'Alice Williams' WHERE name = 'Human Resources';
UPDATE departments SET contact_person = 'Eve Davis' WHERE name = 'Sales';

ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 1;

ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_ext INTEGER;

ALTER TABLE projects ADD COLUMN feedback TEXT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN revenue_contribution NUMERIC(15, 2);

SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM departments;