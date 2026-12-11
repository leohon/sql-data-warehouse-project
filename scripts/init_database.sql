/*
============================
Create Database and Schemas
============================
Purpose: Script creates a new database named 'DataWarehouse ' after checking if it already exists. 
          If it exists, it is dropped and recreated.
          Script also sets up three schemas - bronze, silver, and gold
*/

USE master;

-- Drop and recreate the 'DataWarehouse' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
  ALTER DATABASE DataWarehouse SET SINGLE-USER WITH ROLLBACK IMMEDIATE;
  DROP DATABASE DataWarehouse;
END;
GO

--Create database
CREATE DATABASE DataWarehouse;

USE DataWarehouse;

--Create Schemas
CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
