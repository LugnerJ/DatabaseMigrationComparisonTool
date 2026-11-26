DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    bio TEXT,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    owner_id INTEGER REFERENCES user_profiles(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    priority VARCHAR(20) DEFAULT 'medium',
    complexity_level INTEGER DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT ON user_profiles TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT, UPDATE ON project_tasks TO employee_user;
GRANT SELECT ON user_profiles TO employee_user;

INSERT INTO departments (name, manager_id) VALUES ('Engineering', 1);
INSERT INTO departments (name, manager_id) VALUES ('Sales', 2);
INSERT INTO departments (name, manager_id) VALUES ('Marketing', 3);
INSERT INTO departments (name, manager_id) VALUES ('HR', 4);
INSERT INTO departments (name, manager_id) VALUES ('Operations', 5);

INSERT INTO user_profiles (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('bob', 'bob@company.com', 2);
INSERT INTO user_profiles (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('dave', 'dave@company.com', 3);
INSERT INTO user_profiles (username, email, department_id) VALUES ('eve', 'eve@company.com', 4);

INSERT INTO projects (title, description, budget, department_id, owner_id) VALUES ('Cloud Migration', 'Migrate to AWS', 50000.00, 1, 1);
INSERT INTO projects (title, description, budget, department_id, owner_id) VALUES ('New Product Launch', 'Launch Q4 product', 25000.00, 2, 2);
INSERT INTO projects (title, description, budget, department_id, owner_id) VALUES ('Brand Awareness', 'Social media ads', 10000.00, 3, 4);

INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Setup VPC', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Configure RDS', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Design Banners', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Write Copy', 15);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Lead');

ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(100)[];
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);

COMMENT ON TABLE projects IS 'Stores main organizational projects';
COMMENT ON COLUMN projects.budget IS 'Project financial allocation';
COMMENT ON COLUMN user_profiles.username IS 'System login identifier';

INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Campaign Planning', 50);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Budget Allocation', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Influencer Outreach', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Database Migration', 100);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Email Campaign', 20);

UPDATE departments SET budget_limit = 100000.00 WHERE name = 'Engineering';
UPDATE departments SET budget_limit = 50000.00 WHERE name = 'Sales';
UPDATE departments SET budget_limit = 30000.00 WHERE name = 'Marketing';

ALTER TABLE user_profiles ALTER COLUMN bio SET DATA TYPE VARCHAR(1000);
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;