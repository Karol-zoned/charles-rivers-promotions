-- Creates the three layers of the project
IF SCHEMA_ID('raw') IS NULL EXEC('CREATE SCHEMA raw');
IF SCHEMA_ID('staging') IS NULL EXEC('CREATE SCHEMA staging');
IF SCHEMA_ID('analytics') IS NULL EXEC('CREATE SCHEMA analytics');