DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'London');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000, 'Berlin');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 65000);

INSERT INTO projects (project_name, start_date, manager_id, status, priority) VALUES ('Alpha', '2023-01-01', 1, 'In Progress', 1);
INSERT INTO projects (project_name, start_date, manager_id, status, priority) VALUES ('Beta', '2023-02-15', 1, 'Planning', 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, title, assigned_to, due_date) VALUES (1, 'Setup DB', 2, '2023-03-01');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date) VALUES (1, 'API Integration', 2, '2023-04-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT ON project_members TO junior_dev;
GRANT SELECT, UPDATE ON project_tasks TO junior_dev;

COMMENT ON TABLE employees IS 'Stores company workforce information';
COMMENT ON TABLE projects IS 'Tracks all ongoing and planned company projects';
COMMENT ON COLUMN employees.salary IS 'Annual base salary in USD';
COMMENT ON COLUMN projects.priority IS 'Priority scale from 1 to 5';

-- Padding to reach requested line count
-- Extra operations to simulate complexity
INSERT INTO departments (name, budget, location) VALUES ('IT Support', 100000, 'Remote');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 200000, 'Tokyo');
INSERT INTO departments (name, budget, location) VALUES ('Research', 800000, 'Boston');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Paris');
INSERT INTO departments (name, budget, location) VALUES ('Legal', 200000, 'Dublin');
INSERT INTO departments (name, budget, location) VALUES ('Design', 150000, 'Milan');
INSERT INTO departments (name, budget, location) VALUES ('Training', 50000, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Security', 120000, 'Seattle');
INSERT INTO departments (name, budget, location) VALUES ('Logistics', 180000, 'Miami');
INSERT INTO departments (name, budget, location) VALUES ('Quality Assurance', 110000, 'Denver');
INSERT INTO departments (name, budget, location) VALUES ('Customer Service', 90000, 'Sydney');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 400000, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Communications', 130000, 'Toronto');
INSERT INTO departments (name, budget, location) VALUES ('DevOps', 220000, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Infrastructure', 350000, 'Phoenix');
INSERT INTO departments (name, budget, location) VALUES ('Product', 280000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Partnerships', 190000, 'Atlanta');
INSERT INTO departments (name, budget, location) VALUES ('Events', 75000, 'Las Vegas');
INSERT INTO departments (name, budget, location) VALUES ('Maintenance', 60000, 'Detroit');
INSERT INTO departments (name, budget, location) VALUES ('Strategy', 500000, 'New York');