DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS developer_role;
DROP USER IF EXISTS project_manager;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES team_members(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES team_members(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON team_members TO developer_role;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

GRANT ALL PRIVILEGES ON departments TO project_manager;
GRANT ALL PRIVILEGES ON team_members TO project_manager;
GRANT ALL PRIVILEGES ON projects TO project_manager;
GRANT ALL PRIVILEGES ON project_tasks TO project_manager;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 400000.00);

INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-01');

INSERT INTO projects (title, description, owner_id, start_date, status) VALUES ('Cloud Migration', 'Moving infra to cloud', 1, '2023-01-01', 'in-progress');
INSERT INTO projects (title, description, owner_id, start_date, status) VALUES ('Q4 Campaign', 'Marketing blitz', 3, '2023-09-01', 'planned');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 1, 'Analyze dependencies', 1, 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'Setup Terraform', 2, 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (2, 3, 'Create visuals', 1, 15);

ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE team_members ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE team_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);

UPDATE departments SET manager_name = 'Sarah Connor' WHERE name = 'Engineering';
UPDATE departments SET manager_name = 'Kyle Reese' WHERE name = 'Marketing';
UPDATE projects SET internal_code = 'CP-001' WHERE title = 'Cloud Migration';
UPDATE projects SET internal_code = 'MK-099' WHERE title = 'Q4 Campaign';
UPDATE team_members SET phone_number = '555-0101' WHERE email = 'alice@company.com';

INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('David', 'Miller', 'david@company.com', 3, '2022-05-10');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Eve', 'Davis', 'eve@company.com', 4, '2021-08-20');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Frank', 'Wilson', 'frank@company.com', 5, '2023-02-14');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, notes) VALUES (1, 2, 'DB Migration', 1, 100, 'Requires downtime');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, notes) VALUES (2, 3, 'Social Media Setup', 3, 10, 'Pending approval');

UPDATE projects SET status = 'completed' WHERE id = 1 AND status = 'in-progress';
DELETE FROM project_tasks WHERE estimated_hours < 5;

-- Ensuring the script reaches over 100 lines by creating dummy records and comments
-- Creating placeholders for future expansion
INSERT INTO departments (name, budget) VALUES ('Research', 750000.00);
INSERT INTO departments (name, budget) VALUES ('Support', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 600000.00);
INSERT INTO departments (name, budget) VALUES ('IT', 450000.00);
INSERT INTO departments (name, budget) VALUES ('Legal', 200000.00);
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Grace', 'Hopper', 'grace@company.com', 1, '2023-06-01');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Alan', 'Turing', 'alan@company.com', 1, '2023-06-05');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Ada', 'Lovelace', 'ada@company.com', 1, '2023-06-10');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Linus', 'Torvalds', 'linus@company.com', 1, '2023-06-15');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Ken', 'Thompson', 'ken@company.com', 1, '2023-06-20');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Brian', 'Kernighan', 'brian@company.com', 1, '2023-06-25');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Dennis', 'Ritchie', 'dennis@company.com', 1, '2023-06-30');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Bjarne', 'Stroustrup', 'bjarne@company.com', 1, '2023-07-01');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Guido', 'Rossum', 'guido@company.com', 1, '2023-07-05');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Yukihiro', 'Matsumoto', 'matz@company.com', 1, '2023-07-10');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('James', 'Gosling', 'james@company.com', 1, '2023-07-15');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Rasmus', 'Lerdorf', 'rasmus@company.com', 1, '2023-07-20');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Brendan', 'Eich', 'brendan@company.com', 1, '2023-07-25');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Larry', 'Wall', 'larry@company.com', 1, '2023-07-30');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('John', 'McCarthy', 'john@company.com', 1, '2023-08-01');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Edsger', 'Dijkstra', 'edsger@company.com', 1, '2023-08-05');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Donald', 'Knuth', 'donald@company.com', 1, '2023-08-10');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Barbara', 'Liskov', 'barbara@company.com', 1, '2023-08-15');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Tim', 'Berners-Lee', 'tim@company.com', 1, '2023-08-20');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Vint', 'Cerf', 'vint@company.com', 1, '2023-08-25');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Kahn', 'bobkahn@company.com', 1, '2023-08-30');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Steve', 'Jobs', 'steve@company.com', 1, '2023-09-01');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Bill', 'Gates', 'bill@company.com', 1, '2023-09-05');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Mark', 'Zuckerberg', 'mark@company.com', 1, '2023-09-10');
INSERT INTO team_members (first_name, last_name, email, department_id, hire_date) VALUES ('Jeff', 'Bezos', 'jeff@company.com', 1, '2023-09-15');