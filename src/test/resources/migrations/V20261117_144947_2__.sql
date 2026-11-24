DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE,
    founded_date DATE,
    industry VARCHAR(100),
    headquarters_city VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO users (username, email, account_balance) VALUES ('admin', 'admin@sys.com', 1000.50);
INSERT INTO users (username, email, account_balance) VALUES ('dev_lead', 'lead@dev.com', 500.00);
INSERT INTO companies (name, tax_id, industry) VALUES ('Global Tech', 'TAX12345', 'Software');
INSERT INTO projects (company_id, title, budget, status) VALUES (1, 'Cloud Migration', 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Architecture Review', 1, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Database Refactor', 2, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Unit Testing', 3, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Load Testing', 1, 15);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Security Audit', 1, 30);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Deployment Scripting', 2, 25);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Log Configuration', 3, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Monitoring Setup', 2, 12);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Backup Strategy', 1, 8);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'User Training', 3, 40);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE companies ADD COLUMN website VARCHAR(255);
ALTER TABLE companies ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;

COMMENT ON TABLE users IS 'Master table for system users';
COMMENT ON COLUMN users.account_balance IS 'User financial balance in USD';
COMMENT ON TABLE projects IS 'List of active and historical projects';
COMMENT ON COLUMN projects.budget IS 'Project budget allocation';

INSERT INTO users (username, email) SELECT 'test_user_' || i, 'test_' || i || '@example.com' FROM generate_series(1, 10) AS i;
INSERT INTO projects (company_id, title, budget, status) SELECT 1, 'Project ' || i, i * 1000, 'pending' FROM generate_series(1, 5) AS i;

UPDATE users SET account_balance = account_balance + 100 WHERE is_active = TRUE;
UPDATE projects SET budget = budget * 1.1 WHERE status = 'active';

DELETE FROM project_tasks WHERE priority > 5;

CREATE OR REPLACE VIEW active_tasks_view AS SELECT task_name, priority FROM project_tasks WHERE is_completed = FALSE;

SELECT * FROM users;
SELECT * FROM companies;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM active_tasks_view;