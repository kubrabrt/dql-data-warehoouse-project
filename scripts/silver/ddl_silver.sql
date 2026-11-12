if OBJECT_ID('[silver].[crm_cust_info]','u') is not null
	drop table [silver].[crm_cust_info];
go
	CREATE TABLE [silver].[crm_cust_info](
	[cst_id] [int] NULL,
	[cst_key] [nvarchar](50) NULL,
	[cst_firstname] [nvarchar](30) NULL,
	[cst_lastname] [nvarchar](30) NULL,
	[cst_marital_status] [nvarchar](30) NULL,
	[cst_gender] [nvarchar](30) NULL,
	[cst_create_date] [date] NULL,
	dwh_create_date datetime2 default getdate()


);
go

if OBJECT_ID('silver.crm_prod_info','u') is not null
	drop table silver.crm_prod_info;
go
	create table silver.crm_prod_info (

		prd_id int ,
		prd_key nvarchar(50),
		prd_nm nvarchar(50),
		prd_cost int,
		prd_line nvarchar(50),
		prd_start datetime,
		prd_end_dt datetime,
		dwh_create_date datetime2 default getdate()
	);
go
  if OBJECT_ID('silver.crm_sales_details','u') is not null
	drop table silver.crm_sales_details;	
	go

  
	create table silver.crm_sales_details ( 
		sls_ord_num nvarchar(50),
		sls_prd_key nvarchar(50),
		sls_cust_id int,
		sls_order_dt int,
		sls_ship_dt int,
		sls_due_dt int,
		sls_sales int,
		sls_quantity int,
		sls_price int,
		dwh_create_date datetime2 default getdate()

	);
go
	if OBJECT_ID('silver.erp_cust_az12','u') is not null
	drop table silver.erp_cust_az12;
go
	create table silver.erp_cust_az12 (
		cid nvarchar(50),
		bdate nvarchar(50),
		gen nvarchar(25),
		dwh_create_date datetime2 default getdate()
	);
go
  
  if OBJECT_ID('silver.erp_loc_a101','u') is not null
	drop table silver.erp_loc_a101;
go
	create table silver.erp_loc_a101 (
		cid nvarchar(50),
		cntry nvarchar(50),
		dwh_create_date datetime2 default getdate()
	);
go
  if OBJECT_ID('silver.erp_px_cat_g1v2','u') is not null
  	drop table silver.erp_px_cat_g1v2;
go
	create table silver.erp_px_cat_g1v2 (
		id nvarchar(50),
		cat nvarchar(50),
		subcat nvarchar(50),
		maintenance nvarchar(25),
		dwh_create_date datetime2 default getdate()
	);
go
