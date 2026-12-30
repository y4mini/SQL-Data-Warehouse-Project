/*
Create database and schemas

Purpose: This script creates a new database named 'DataWarehouse' after checking if it already exists. If it does, it is dropped and recreated.
The script sets up 3 schemas within the database: bronze, silver and gold.

*/
--Create database 'DataWarehouse'
USE master;
GO

--drop and recreate database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name='DataWarehouse')
BEGIN
	ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DataWarehouse;
END;
GO

CREATE DATABASE DataWarehouse;

USE DataWarehouse;

--create schema

CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
