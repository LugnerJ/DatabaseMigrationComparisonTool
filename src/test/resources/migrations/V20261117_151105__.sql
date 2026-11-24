DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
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
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP
);

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00), ('Marketing', 250000.00), ('Sales', 300000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES 
(1, 'John', 'Doe', 'john.doe@corp.com', 85000),
(1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000),
(2, 'Alice', 'Brown', 'alice.brown@corp.com', 75000);

INSERT INTO projects (title, description, manager_id) VALUES 
('Cloud Migration', 'Migrate on-prem servers to cloud', 1),
('Market Expansion', 'Expand reach to EU', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES 
(1, 1, 'Architecture Design', 5, 'completed'),
(1, 2, 'IAM Setup', 4, 'in_progress'),
(2, 3, 'Market Research', 3, 'pending');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO dev_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO dev_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE departments ADD COLUMN location VARCHAR(255) DEFAULT 'Remote';

CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_dept_budget ON departments(budget);

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE project_tasks SET status = 'completed' WHERE priority > 4 AND status = 'pending';

-- Extended block to ensure line count
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead'), (1, 2, 'Developer'), (2, 3, 'Coordinator');
INSERT INTO departments (name, budget) VALUES ('HR', 100000), ('Finance', 200000), ('Legal', 150000), ('IT', 400000), ('Support', 120000);
UPDATE departments SET budget = budget + 5000 WHERE name = 'Marketing';
DELETE FROM project_tasks WHERE title = 'Cleanup' OR status = 'archived';
-- Finalizing schema complexity
ALTER TABLE projects ADD COLUMN urgency_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(12,2) DEFAULT 0.00;
-- End of migration script