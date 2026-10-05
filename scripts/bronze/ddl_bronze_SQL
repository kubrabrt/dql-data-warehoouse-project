/* 
DDL Script: Create Bronze Tables.
  This Script creates tables in the 'bronze' schema, dropping existing tables.
  If they already exist.
  Run this Script to re-define the DDL structure of bronze Tables
*/


if OBJECT_ID('[bronze].[crm_cust_info]','u') is not null
	drop table [bronze].[crm_cust_info];
go
	CREATE TABLE [bronze].[crm_cust_info](
	[cst_id] [int] NULL,
	[cst_key] [nvarchar](50) NULL,
	[cst_firstname] [nvarchar](30) NULL,
	[cst_lastname] [nvarchar](30) NULL,
	[cst_marital_status] [nvarchar](30) NULL,
	[cst_gender] [nvarchar](30) NULL,
	[cst_create_date] [date] NULL
);
go

if OBJECT_ID('bronze.crm_prod_info','u') is not null
	drop table bronze.crm_prod_info;
go
	create table bronze.crm_prod_info (

		prd_id int ,
		prd_key nvarchar(50),
		prd_nm nvarchar(50),
		prd_cost int,
		prd_line nvarchar(50),
		prd_start datetime,
		prd_end_dt datetime
	);
go
  if OBJECT_ID('bronze.crm_sales_details','u') is not null
	drop table bronze.crm_sales_details;	
	go

  
	create table bronze.crm_sales_details ( 
		sls_ord_num nvarchar(50),
		sls_prd_key nvarchar(50),
		sls_cust_id int,
		sls_order_dt int,
		sls_ship_dt int,
		sls_due_dt int,
		sls_sales int,
		sls_quantity int,
		sls_price int

	);
go
	if OBJECT_ID('bronze.erp_cust_az12','u') is not null
	drop table bronze.erp_cust_az12;
go
	create table bronze.erp_cust_az12 (
		cid nvarchar(50),
		bdate nvarchar(50),
		gen nvarchar(25)
	);
go
  
  if OBJECT_ID('bronze.erp_loc_a101','u') is not null
	drop table bronze.erp_loc_a101;
go
	create table bronze.erp_loc_a101 (
		cid nvarchar(50),
		cntry nvarchar(50)
	);
go
  if OBJECT_ID('bronze.erp_px_cat_g1v2','u') is not null
  	drop table bronze.erp_px_cat_g1v2;
go
	create table bronze.erp_px_cat_g1v2 (
		id nvarchar(50),
		cat nvarchar(50),
		subcat nvarchar(50),
		maintenance nvarchar(25)
	);
go
