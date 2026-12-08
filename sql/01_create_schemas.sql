-- ==================================================
-- Project: RetailNova Sales Analytics
-- File: 01_create_schemas.sql
-- Purpose: Initialize database architecture
-- Database: PostgreSQL
-- ==================================================

BEGIN;

-- Staging layer: imported and cleaned source data
CREATE SCHEMA IF NOT EXISTS staging;

-- Core layer: normalized relational tables
CREATE SCHEMA IF NOT EXISTS core;

-- Analytics layer: reporting views and business KPIs
CREATE SCHEMA IF NOT EXISTS analytics;

COMMIT;