-- Create projects table
CREATE TABLE IF NOT EXISTS projects (
    code TEXT PRIMARY KEY NOT NULL,
    name TEXT NOT NULL,
    description TEXT,
    status TEXT NOT NULL CHECK (status IN ('Active', 'Archived', 'Planning', 'On-Hold')),
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at DATETIME,
    UNIQUE(code)
);

-- Create indexes for efficient querying
CREATE INDEX idx_projects_status ON projects(status) WHERE deleted_at IS NULL;
CREATE INDEX idx_projects_created_at ON projects(created_at);
-- Composite index for filtering by status and active records
CREATE INDEX idx_projects_status_deleted ON projects(status, deleted_at) WHERE deleted_at IS NULL;
