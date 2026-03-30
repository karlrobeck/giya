-- Create user_personas table
CREATE TABLE IF NOT EXISTS user_personas (
    code TEXT PRIMARY KEY NOT NULL,
    project_code TEXT NOT NULL,
    name TEXT NOT NULL,
    role TEXT NOT NULL,
    bio TEXT,
    goals TEXT,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at DATETIME,
    UNIQUE(code),
    FOREIGN KEY (project_code) REFERENCES projects(code) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Create indexes for efficient querying
CREATE INDEX idx_user_personas_project_code ON user_personas(project_code) WHERE deleted_at IS NULL;
CREATE INDEX idx_user_personas_role ON user_personas(role) WHERE deleted_at IS NULL;
-- Composite index for filtering personas by project
CREATE INDEX idx_user_personas_project_deleted ON user_personas(project_code, deleted_at);
