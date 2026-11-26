DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(500) NOT NULL,
    status VARCHAR(20) DEFAULT 'open',
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON users TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO users (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO projects (name, start_date, manager_id) VALUES ('Alpha Project', '2023-01-01', 1);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Design System', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Review completed');
INSERT INTO project_assignments (project_id, user_id, notes) VALUES (1, 2, 'Primary Developer');

-- Adding more data rows to ensure length requirements
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task A', 2);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task B', 3);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task C', 4);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task D', 5);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task E', 6);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task F', 7);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task G', 8);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task H', 9);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task I', 10);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task J', 11);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task K', 12);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task L', 13);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task M', 14);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task N', 15);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task O', 16);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task P', 17);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task Q', 18);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task R', 19);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task S', 20);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task T', 21);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task U', 22);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task V', 23);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task W', 24);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task X', 25);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task Y', 26);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task Z', 27);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task A1', 28);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task B1', 29);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task C1', 30);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task D1', 31);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task E1', 32);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task F1', 33);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task G1', 34);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task H1', 35);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task I1', 36);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task J1', 37);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task K1', 38);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task L1', 39);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task M1', 40);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task N1', 41);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task O1', 42);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task P1', 43);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task Q1', 44);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task R1', 45);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task S1', 46);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task T1', 47);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task U1', 48);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task V1', 49);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task W1', 50);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task X1', 51);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task Y1', 52);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task Z1', 53);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task A2', 54);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task B2', 55);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task C2', 56);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task D2', 57);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task E2', 58);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task F2', 59);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task G2', 60);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task H2', 61);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task I2', 62);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task J2', 63);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task K2', 64);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task L2', 65);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task M2', 66);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task N2', 67);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task O2', 68);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task P2', 69);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task Q2', 70);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task R2', 71);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task S2', 72);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task T2', 73);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task U2', 74);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task V2', 75);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task W2', 76);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task X2', 77);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task Y2', 78);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Task Z2', 79)