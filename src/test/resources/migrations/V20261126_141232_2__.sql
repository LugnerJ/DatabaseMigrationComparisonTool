DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    joined_at DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Berlin', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Tokyo', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('R&D', 'San Francisco', 750000.00);

INSERT INTO users (username, email, department_id) VALUES ('alice_eng', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_mark', 'bob@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('charlie_hr', 'charlie@company.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('diana_sales', 'diana@company.com', 4);
INSERT INTO users (username, email, department_id) VALUES ('evan_rnd', 'evan@company.com', 5);

INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Cloud Migration', 'Migrate to AWS', '2023-01-01', 1);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Brand Refresh', 'New logo', '2023-02-15', 2);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Employee Portal', 'Internal tool', '2023-03-10', 3);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Market Expansion', 'Asia expansion', '2023-04-05', 4);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('AI Research', 'Machine learning', '2023-05-20', 5);

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 1, 'Setup VPC', 3, 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 1, 'Migrate DB', 2, 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (2, 2, 'Design Draft', 1, 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (3, 3, 'Backend API', 2, 50);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (4, 4, 'Competitor Analysis', 3, 30);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (5, 5, 'Data Collection', 1, 100);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE users ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_hash VARCHAR(100);
ALTER TABLE project_members ADD COLUMN skills_required TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automated_test_result BOOLEAN;
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE users ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN debug_log TEXT;
ALTER TABLE project_members ADD COLUMN previous_role VARCHAR(100);