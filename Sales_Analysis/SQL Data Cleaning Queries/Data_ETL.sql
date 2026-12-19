create database sales_analysis;
use sales_analysis;

/* I opened the following SQL script files from the Dataset folder and executed it, it automatically created the tables with inserted data in them:
   " northwind_categories "
   " northwind_customers ",
   " northwind_employees ",
   " northwind_order details ",
   " northwind_orders ",
   " northwind_products ",
   " northwind_shipper ",
   " northwind_suppliers " */

show Tables;

                                       -- Data Cleaning --

-- ------------------------------------------- For Categories Table: -----------------------------------------

-- Everything was fine in categories table.                                                  
			select * from categories;

-- ------------------------------------------- For Customers Table: ------------------------------------------

-- There were 3 unnecessary columns in customers table (Fax, Image, Image Thumbnail) so I deleted them.
			select * from customers;
			alter table customers drop Fax, drop Image, drop ImageThumbnail, drop Phone;
-- 60 % Region values were missing so, I dropped region column also.
			select count(*) from customers where Region is null;                                              
            alter table customers drop Region;
-- Only 1 Postal Code value was missing (of Cork,Ireland) So inserted value from Google.              
            select * from customers where PostalCode is null;
            update customers set PostalCode = "T12 T997" where CustomerID = "HUNGO";

-- ------------------------------------------- For Employees Table: -------------------------------------------

-- There were 6 unnecessary columns in employees table (Region "due to mostly null values", postalcode, HomePhone, extension, photo, notes)
			select * from employees;
			alter table employees drop Region, drop PostalCode, drop HomePhone, drop Extension, drop Photo, Drop Notes;
-- Data Type of Birth Date and Hire Data was DateTime but there are no time values, so changed to date. 
			alter table employees modify column BirthDate date,modify column HireDate date;									                      
                                                                      
-- ------------------------------------------- For Order_Details Table:  --------------------------------------

-- Name of the Table had whitespace in it, so renamed it.
            rename table `order details` to order_details; -- Here I copied the name(long) from SCHEMAS.
			select * from order_details;
-- DataType of Unit_Price column was Decimal (20,5), which was not necessary.            
			alter table order_details change column UnitPrice UnitPrice decimal(10,2);
            
-- ------------------------------------------- For orders Table: ----------------------------------------------

-- Data Type of RequiredDate and ShippedDate was DateTime but there are no time values, so changed to date. 
			select * from orders;
            alter table orders modify column OrderDate date, modify column RequiredDate date, modify column ShippedDate date;
-- Droped ShipRegion, shipPostalCode
			alter table orders drop ShipRegion, drop ShipPostalCode;
-- 21 order are not Shipped yet.
			select * from orders where ShippedDate is null;

-- ------------------------------------------- For Products Table: ----------------------------------------------

-- Dropped QuantityPerUnit column.
			select * from products;
            alter table products drop QuantityPerUnit;
			
            alter table products modify column unitprice decimal(10,2);
            
-- ------------------------------------------- For Shippers Table: ----------------------------------------------

			select * from Shippers;
            alter table shippers drop Phone;

-- ------------------------------------------- For Suppliers Table: ----------------------------------------------

			select * from suppliers;
-- Dropped Unnecessary Columns.			
            alter table suppliers drop Address, drop Region , drop PostalCode, drop Phone , Drop Fax, drop HomePage;


/* 
DATA CLEANING AND TRANSFORMATION IS DONE, NOW WE CAN SIMPLY EXPORT EACH QUERY'S RESULT
          for eg:  " SELECT * FROM CATEGORIES; " 
*/
