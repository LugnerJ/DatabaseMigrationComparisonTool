DROP TABLE IF EXISTS "log_entries";
DROP TABLE IF EXISTS "user_profiles";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "app_manager";
DROP USER IF EXISTS "data_analyst";
CREATE TABLE "departments" (
    "id" INTEGER PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "code" VARCHAR(10) NOT NULL,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "budget" DECIMAL(15, 2),
    "is_active" BOOLEAN DEFAULT TRUE,
    "location" VARCHAR(100),
    "manager_id" INTEGER,
    "version" INTEGER DEFAULT 1
);
CREATE TABLE "projects" (
    "id" INTEGER PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "dept_id" INTEGER,
    "status" VARCHAR(50),
    "start_date" DATE,
    "end_date" DATE,
    "priority" INTEGER,
    "description" TEXT,
    "budget_allocated" DECIMAL(15, 2),
    "is_public" BOOLEAN,
    "tags" VARCHAR(500),
    "client_name" VARCHAR(255),
    "contract_value" DECIMAL(15, 2),
    "last_audit_date" TIMESTAMP WITH TIME ZONE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "fk_dept" FOREIGN KEY ("dept_id") REFERENCES "departments"("id")
);
CREATE TABLE "user_profiles" (
    "id" INTEGER PRIMARY KEY,
    "username" VARCHAR(100) UNIQUE NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "dept_id" INTEGER,
    "role_level" INTEGER,
    "joined_date" DATE,
    "last_login" TIMESTAMP WITH TIME ZONE,
    "is_verified" BOOLEAN,
    "profile_meta" TEXT,
    "preferred_language" VARCHAR(10),
    "timezone" VARCHAR(50),
    "phone_number" VARCHAR(20),
    "address_line1" VARCHAR(255),
    "address_line2" VARCHAR(255),
    "postal_code" VARCHAR(20),
    "country" VARCHAR(50),
    "emergency_contact" VARCHAR(255),
    "access_key" VARCHAR(100),
    CONSTRAINT "fk_user_dept" FOREIGN KEY ("dept_id") REFERENCES "departments"("id")
);
CREATE TABLE "log_entries" (
    "id" INTEGER PRIMARY KEY,
    "user_id" INTEGER,
    "action" VARCHAR(100),
    "severity" INTEGER,
    "message" TEXT,
    "ip_address" VARCHAR(45),
    "session_id" VARCHAR(100),
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "payload" TEXT,
    "is_error" BOOLEAN,
    "request_duration" DECIMAL(10, 3),
    "user_agent" TEXT,
    "referrer" TEXT,
    "is_archived" BOOLEAN DEFAULT FALSE,
    "archived_at" TIMESTAMP WITH TIME ZONE,
    CONSTRAINT "fk_user_log" FOREIGN KEY ("user_id") REFERENCES "user_profiles"("id")
);
CREATE USER "app_manager" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "data_analyst" WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON "departments" TO "app_manager";
GRANT SELECT, INSERT, UPDATE ON "projects" TO "app_manager";
GRANT SELECT, INSERT, UPDATE ON "user_profiles" TO "app_manager";
GRANT SELECT, INSERT, UPDATE ON "log_entries" TO "app_manager";
GRANT SELECT ON "departments" TO "data_analyst";
GRANT SELECT ON "projects" TO "data_analyst";
GRANT SELECT ON "user_profiles" TO "data_analyst";
GRANT SELECT ON "log_entries" TO "data_analyst";
ALTER TABLE "departments" ADD COLUMN "internal_notes" TEXT;
ALTER TABLE "departments" ADD COLUMN "compliance_rating" INTEGER;
ALTER TABLE "departments" ADD COLUMN "risk_level" VARCHAR(20);
ALTER TABLE "departments" ADD COLUMN "operational_hours" VARCHAR(100);
ALTER TABLE "departments" ADD COLUMN "headcount_limit" INTEGER;
ALTER TABLE "projects" ADD COLUMN "phase" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "is_recurring" BOOLEAN;
ALTER TABLE "projects" ADD COLUMN "billing_cycle" VARCHAR(20);
ALTER TABLE "projects" ADD COLUMN "approval_required" BOOLEAN;
ALTER TABLE "projects" ADD COLUMN "compliance_status" VARCHAR(50);
ALTER TABLE "user_profiles" ADD COLUMN "department_head_id" INTEGER;
ALTER TABLE "user_profiles" ADD COLUMN "previous_role" VARCHAR(100);
ALTER TABLE "user_profiles" ADD COLUMN "clearance_level" INTEGER;
ALTER TABLE "user_profiles" ADD COLUMN "is_contractor" BOOLEAN;
ALTER TABLE "user_profiles" ADD COLUMN "contract_expiry" DATE;
ALTER TABLE "log_entries" ADD COLUMN "module_name" VARCHAR(100);
ALTER TABLE "log_entries" ADD COLUMN "operation_id" VARCHAR(100);
ALTER TABLE "log_entries" ADD COLUMN "failure_reason" TEXT;
ALTER TABLE "log_entries" ADD COLUMN "attempt_count" INTEGER;
ALTER TABLE "log_entries" ADD COLUMN "debug_info" TEXT;
INSERT INTO "departments" ("id", "name", "code", "budget", "location", "manager_id") VALUES (1, 'Engineering', 'ENG', 500000.00, 'New York', 101);
INSERT INTO "departments" ("id", "name", "code", "budget", "location", "manager_id") VALUES (2, 'Marketing', 'MKT', 250000.00, 'London', 102);
INSERT INTO "departments" ("id", "name", "code", "budget", "location", "manager_id") VALUES (3, 'Finance', 'FIN', 750000.00, 'Tokyo', 103);
INSERT INTO "departments" ("id", "name", "code", "budget", "location", "manager_id") VALUES (4, 'HR', 'HRM', 150000.00, 'Berlin', 104);
INSERT INTO "departments" ("id", "name", "code", "budget", "location", "manager_id") VALUES (5, 'Operations', 'OPS', 400000.00, 'Sydney', 105);
INSERT INTO "projects" ("id", "name", "dept_id", "status", "budget_allocated") VALUES (1, 'Cloud Migration', 1, 'Active', 150000.00);
INSERT INTO "projects" ("id", "name", "dept_id", "status", "budget_allocated") VALUES (2, 'Brand Campaign', 2, 'Planning', 80000.00);
INSERT INTO "user_profiles" ("id", "username", "email", "dept_id", "role_level") VALUES (101, 'john_doe', 'john@example.com', 1, 5);
INSERT INTO "user_profiles" ("id", "username", "email", "dept_id", "role_level") VALUES (102, 'jane_smith', 'jane@example.com', 2, 4);
INSERT INTO "log_entries" ("id", "user_id", "action", "severity", "message") VALUES (1, 101, 'LOGIN', 1, 'User logged in successfully');