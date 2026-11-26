DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (department_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (department_name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (department_name, budget) VALUES ('HR', 100000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000);

INSERT INTO projects (name, manager_id, status) VALUES ('Cloud Migration', 1, 'active');
INSERT INTO projects (name, manager_id, status) VALUES ('Marketing Campaign', 3, 'planned');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup AWS', 1, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Database Migration', 1, 80);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Testing', 2, 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);

INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 75000, '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Evan', 'Wright', 'evan@company.com', 1, 95000, '555-0102');

UPDATE projects SET description = 'Moving legacy infrastructure to AWS cloud.' WHERE id = 1;
UPDATE projects SET description = 'Global branding effort for 2024.' WHERE id = 2;

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Market Research', 1, 50);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Design Assets', 2, 30);

INSERT INTO departments (department_name, budget, office_location) VALUES ('Finance', 300000.00, 'Building B');
INSERT INTO departments (department_name, budget, office_location) VALUES ('Sales', 400000.00, 'Building C');

INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Frank', 'Castle', 'frank@company.com', 4, 82000, '555-0103');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Grace', 'Hopper', 'grace@company.com', 1, 120000, '555-0104');

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Security Review', 1, 15);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Documentation', 3, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Social Media Setup', 2, 20);

ALTER TABLE project_tasks ADD COLUMN due_date DATE;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '7 days';

INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Henry', 'Cavill', 'henry@company.com', 5, 88000, '555-0105');

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Manager');

-- End of migration script for structural setup and initial seeding.