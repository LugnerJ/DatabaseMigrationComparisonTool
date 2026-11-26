DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(id),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('alice_dev', 'alice@company.com', 'Alice', 'Engineer', 1);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('bob_mkt', 'bob@company.com', 'Bob', 'Marketer', 2);
INSERT INTO projects (title, description, start_date, owner_id, status, budget_allocated) VALUES ('Database Migration', 'Migrate to Postgres 16', '2023-10-01', 1, 'In Progress', 10000.00);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Schema Design', 1, '2023-10-15', 40);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Data Import', 1, '2023-10-20', 20);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Testing', 1, '2023-10-25', 30);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Deployment', 1, '2023-10-30', 10);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Cleanup', 1, '2023-11-01', 5);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES users(id);

INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO users (username, email, first_name, last_name, department_id, job_title) VALUES ('hr_manager', 'hr@company.com', 'Charlie', 'Manager', 3, 'Head of HR');
INSERT INTO users (username, email, first_name, last_name, department_id, job_title) VALUES ('sales_rep', 'sales@company.com', 'David', 'Seller', 4, 'Senior Sales');

UPDATE departments SET manager_id = 3 WHERE name = 'HR';
UPDATE departments SET manager_id = 4 WHERE name = 'Sales';

INSERT INTO projects (title, description, start_date, owner_id, status, budget_allocated) VALUES ('Q4 Strategy', 'Planning for Q4', '2023-11-01', 2, 'Planning', 50000.00);

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (2, 'Drafting', 2, '2023-11-15', 20);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (2, 'Review', 2, '2023-11-20', 10);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (2, 'Approval', 2, '2023-11-25', 5);

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Coordinator');

UPDATE projects SET version_tag = 'v1.0' WHERE id = 1;
UPDATE projects SET version_tag = 'v1.0' WHERE id = 2;

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    operation VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_logs (entity_name, operation) VALUES ('projects', 'INSERT');
INSERT INTO audit_logs (entity_name, operation) VALUES ('users', 'INSERT');
INSERT INTO audit_logs (entity_name, operation) VALUES ('departments', 'INSERT');
INSERT INTO audit_logs (entity_name, operation) VALUES ('project_tasks', 'INSERT');

GRANT SELECT ON audit_logs TO app_user;

ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE project_tasks ALTER COLUMN completed SET DEFAULT FALSE;

COMMIT;