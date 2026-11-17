DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS department_groups;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE department_groups (
    group_id INTEGER PRIMARY KEY,
    group_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    group_id INTEGER REFERENCES department_groups(group_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES department_groups(group_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_title VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT ON department_groups TO manager_role;
GRANT SELECT ON user_profiles TO manager_role;

GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

INSERT INTO department_groups (group_id, group_name) VALUES (1, 'Engineering');
INSERT INTO department_groups (group_id, group_name) VALUES (2, 'Design');
INSERT INTO department_groups (group_id, group_name) VALUES (3, 'Product');

INSERT INTO user_profiles (user_id, username, email, group_id) VALUES (101, 'alice', 'alice@company.com', 1);
INSERT INTO user_profiles (user_id, username, email, group_id) VALUES (102, 'bob', 'bob@company.com', 1);
INSERT INTO user_profiles (user_id, username, email, group_id) VALUES (103, 'charlie', 'charlie@company.com', 2);

INSERT INTO projects (project_id, project_name, budget, start_date, department_id) VALUES (501, 'Alpha', 100000.00, '2023-01-01', 1);
INSERT INTO projects (project_id, project_name, budget, start_date, department_id) VALUES (502, 'Beta', 50000.00, '2023-06-01', 2);

INSERT INTO project_members (member_id, project_id, user_id, role_title) VALUES (1, 501, 101, 'Lead');
INSERT INTO project_members (member_id, project_id, user_id, role_title) VALUES (2, 501, 102, 'Junior Dev');
INSERT INTO project_members (member_id, project_id, user_id, role_title) VALUES (3, 502, 103, 'Designer');

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1001, 501, 101, 'Architecture setup', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1002, 501, 102, 'Fix unit tests', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1003, 502, 103, 'Wireframe design', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1004, 501, 101, 'Database optimization', 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1005, 501, 102, 'Refactor legacy code', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1006, 502, 103, 'Iconography asset generation', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1007, 501, 101, 'Security audit', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1008, 501, 102, 'CI/CD pipeline configuration', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1009, 502, 103, 'Usability testing', 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1010, 501, 101, 'Documentation update', 4);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1011, 501, 102, 'Environment variable setup', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1012, 502, 103, 'Brand style guide', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1013, 501, 101, 'Dependency check', 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1014, 501, 102, 'Caching layer implementation', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1015, 502, 103, 'Export design assets', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1016, 501, 101, 'Final production build', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1017, 501, 102, 'Performance monitoring setup', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1018, 502, 103, 'Final prototype review', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1019, 501, 101, 'Deployment script audit', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1020, 501, 102, 'Log aggregation configuration', 3);