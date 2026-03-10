-- Initial schema placeholder
-- Tables to be expanded from PRD_System_Design.md

CREATE TABLE IF NOT EXISTS users (
  id UUID PRIMARY KEY,
  role VARCHAR(20) NOT NULL,
  phone VARCHAR(32) UNIQUE,
  nickname VARCHAR(64) NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
