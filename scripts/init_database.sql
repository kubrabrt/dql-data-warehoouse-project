/* 
============================== Create Database and Schemas=========================

Script purpose:
      This script firstly check Database Is there any database named DataWarehouse? 
      Then if exists, its dropped and recreated. 
      Additionally, sets up three schemas within the database: 'bronze','silver','gold' .

WARNING:
      Running this script will drop the entire 'DataWarehouse' database if it exists.
      All data in the database will be permanently deleted.
      Ensure you have proper backups before running.
      
*/

USE master;

--Drop and recreate the 'DataWarehouse' database
IF EXISTS (SELECT 1 FROM sys.databses WHERE name = 'DataWarehouse')
BEGIN
  ALTER  DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
  DROP DATABASE DataWarehouse;
END
go
  
CREATE DATABASE DataWarehouse;
go
USE [DataWarehouse];
go
create schema bronze;
go
create schema silver;
go
create schema gold;
go
