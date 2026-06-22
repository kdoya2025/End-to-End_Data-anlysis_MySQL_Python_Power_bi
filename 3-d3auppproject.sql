select *
from `datacosupplychaindataset (1)`
limit 10;

create table staging_datacosupp like `datacosupplychaindataset (1)`;
insert into staging_datacosupp select *
from `datacosupplychaindataset (1)`;

select*
from staging_datacosupp
limit 100;

-- removing dulicates

CREATE TABLE `staging_datacosupp` (
  `Type` text,
  `Days for shipping (real)` int DEFAULT NULL,
  `Days for shipment (scheduled)` int DEFAULT NULL,
  `Benefit per order` double DEFAULT NULL,
  `Sales per customer` double DEFAULT NULL,
  `Delivery Status` text,
  `Late_delivery_risk` int DEFAULT NULL,
  `Category Id` int DEFAULT NULL,
  `Category Name` text,
  `Customer City` text,
  `Customer Country` text,
  `Customer Email` text,
  `Customer Fname` text,
  `Customer Id` int DEFAULT NULL,
  `Customer Lname` text,
  `Customer Password` text,
  `Customer Segment` text,
  `Customer State` text,
  `Customer Street` text,
  `Customer Zipcode` int DEFAULT NULL,
  `Department Id` int DEFAULT NULL,
  `Department Name` text,
  `Latitude` double DEFAULT NULL,
  `Longitude` double DEFAULT NULL,
  `Market` text,
  `Order City` text,
  `Order Country` text,
  `Order Customer Id` int DEFAULT NULL,
  `order date (DateOrders)` text,
  `Order Id` int DEFAULT NULL,
  `Order Item Cardprod Id` int DEFAULT NULL,
  `Order Item Discount` double DEFAULT NULL,
  `Order Item Discount Rate` double DEFAULT NULL,
  `Order Item Id` int DEFAULT NULL,
  `Order Item Product Price` double DEFAULT NULL,
  `Order Item Profit Ratio` double DEFAULT NULL,
  `Order Item Quantity` int DEFAULT NULL,
  `Sales` double DEFAULT NULL,
  `Order Item Total` double DEFAULT NULL,
  `Order Profit Per Order` double DEFAULT NULL,
  `Order Region` text,
  `Order State` text,
  `Order Status` text,
  `Order Zipcode` text,
  `Product Card Id` int DEFAULT NULL,
  `Product Category Id` int DEFAULT NULL,
  `Product Description` text,
  `Product Image` text,
  `Product Name` text,
  `Product Price` double DEFAULT NULL,
  `Product Status` int DEFAULT NULL,
  `shipping date (DateOrders)` text,
  `Shipping Mode` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select *, row_number() over (partition by `Type`,
  `Benefit per order`,`Sales per customer` ,`Delivery Status`,`Category Name` ,`Customer City` ,`Customer Country` ,
 `Customer Fname`,`Customer Id`,`Customer Lname` ,`Order Customer Id` ,`Product Price`) as row_num
from staging_datacosupp;

with staging_cts as(select *, row_number() over (partition by `Type`,
  `Benefit per order`,`Sales per customer` ,`Delivery Status`,`Category Name` ,`Customer City` ,`Customer Country` ,
 `Customer Fname`,`Customer Id`,`Customer Lname` ,`Order Customer Id` ,`Product Price`) as row_num
from staging_datacosupp)
select *
from staging_cts
where row_num > 1;
 create table staging_datacosupp3(
  `Type` text,
  `Days for shipping (real)` int DEFAULT NULL,
  `Days for shipment (scheduled)` int DEFAULT NULL,
  `Benefit per order` double DEFAULT NULL,
  `Sales per customer` double DEFAULT NULL,
  `Delivery Status` text,
  `Late_delivery_risk` int DEFAULT NULL,
  `Category Id` int DEFAULT NULL,
  `Category Name` text,
  `Customer City` text,
  `Customer Country` text,
  `Customer Email` text,
  `Customer Fname` text,
  `Customer Id` int DEFAULT NULL,
  `Customer Lname` text,
  `Customer Password` text,
  `Customer Segment` text,
  `Customer State` text,
  `Customer Street` text,
  `Customer Zipcode` int DEFAULT NULL,
  `Department Id` int DEFAULT NULL,
  `Department Name` text,
  `Latitude` double DEFAULT NULL,
  `Longitude` double DEFAULT NULL,
  `Market` text,
  `Order City` text,
  `Order Country` text,
  `Order Customer Id` int DEFAULT NULL,
  `order date (DateOrders)` text,
  `Order Id` int DEFAULT NULL,
  `Order Item Cardprod Id` int DEFAULT NULL,
  `Order Item Discount` double DEFAULT NULL,
  `Order Item Discount Rate` double DEFAULT NULL,
  `Order Item Id` int DEFAULT NULL,
  `Order Item Product Price` double DEFAULT NULL,
  `Order Item Profit Ratio` double DEFAULT NULL,
  `Order Item Quantity` int DEFAULT NULL,
  `Sales` double DEFAULT NULL,
  `Order Item Total` double DEFAULT NULL,
  `Order Profit Per Order` double DEFAULT NULL,
  `Order Region` text,
  `Order State` text,
  `Order Status` text,
  `Order Zipcode` text,
  `Product Card Id` int DEFAULT NULL,
  `Product Category Id` int DEFAULT NULL,
  `Product Description` text,
  `Product Image` text,
  `Product Name` text,
  `Product Price` double DEFAULT NULL,
  `Product Status` int DEFAULT NULL,
  `shipping date (DateOrders)` text,
  `Shipping Mode` text,
  row_num int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select*
from staging_datacosupp3;

insert into staging_datacosupp3
select *, row_number() over (partition by `Type`,
  `Benefit per order`,`Sales per customer` ,`Delivery Status`,`Category Name` ,`Customer City` ,`Customer Country` ,
 `Customer Fname`,`Customer Id`,`Customer Lname` ,`Order Customer Id` ,`Product Price`) as row_num
from staging_datacosupp;
 
 
 select*
from staging_datacosupp3;

delete from staging_datacosupp3
where row_num >1;



select *
from staging_datacosupp3
limit 50;


-- standardization
select distinct  `Order Country`
from staging_datacosupp3
order by `Order Country`  asc;

update staging_datacosupp3 set
`Order Country`=trim(`Order Country`);

-- triming data

update staging_datacosupp3 set
`Order Country` ='Australia'
where `Order Country` ='Austria';
update staging_datacosupp3 set
`Order Country`=trim(`Order Country`);

 select distinct  `Delivery Status`
from staging_datacosupp3
order by `Delivery Status`  asc;
update staging_datacosupp3 set
`Delivery Status` =trim(`Delivery Status` );


 select distinct  `Category Name`
from staging_datacosupp3
order by `Category Name`  asc;
update staging_datacosupp2 set
`Category Name` =trim(`Category Name`);

 select distinct  `Customer City`
from staging_datacosupp3
order by `Customer City`  asc;
update staging_datacosupp2 set
`Customer City` =trim(`Customer City`);

select distinct  `Customer Segment`
from staging_datacosupp2
order by `Customer Segment`  asc;
update staging_datacosupp3 set
`Customer Segment` =trim(`Customer Segment`);

select distinct  `Market`
from staging_datacosupp3
order by `Market`  asc;
update staging_datacosupp3 set
`Market` =trim(`Market`);
-- Ad Diwaniyah Ad Diwen
select distinct  `Order City`
from staging_datacosupp3
order by `Order City`  asc;

update staging_datacosupp3 set
`Order City` ='Ad Diwaniyah'
where `Order City` ='Ad Diwen';
update staging_datacosupp3 set
`Order City` =trim(`Order City`);

select distinct  `Order Region`
from staging_datacosupp3
order by `Order Region`  asc;
 update staging_datacosupp3 set
 `Order Region`='Center of USA'
 where `Order Region`='US Center ';
 update staging_datacosupp3 set
`Order Region` =trim(`Order Region`);
 
 select distinct  `Department Name`
from staging_datacosupp3
order by `Department Name`  asc;
 update staging_datacosupp3 set
`Department Name` =trim(`Department Name`);

select distinct  `Product Name`
from staging_datacosupp3
order by `Product Name`  asc;
update staging_datacosupp3 set
`Product Name` =trim(`Product Name`);

update staging_datacosupp3 set
`order date (DateOrders)` =str_to_date(`order date (DateOrders)`,'%m/%d/%Y %H:%i:%s');
update staging_datacosupp3 set
ShippingDate =str_to_date(ShippingDate,'%m/%d/%Y %H:%i:%s');

-- renaming 
alter table staging_datacosupp3
rename column `shipping date (DateOrders)` to DateOrders ,
rename column `order date (DateOrders)` to ShippingDate;
-- correction 
alter table staging_datacosupp3
rename column ShippingDate  to DateOrders ,
rename column DateOrders  to ShippingDate;

alter table staging_datacosupp3 
rename column `Order Customer Id` to Customer_ID,
rename column `Order Region` to Customer_Region,
rename column `Order Country` to Customer_Country,
rename column `Order City` to Customer_City,
rename column `Customer Segment` to Customer_Segment,
rename column `Product Name` to Product_Name,
rename column `Category Name` to Product_Category,
rename column `Department Name` to Department,
rename column `Order Item Quantity` to Product_Quantity,
rename column `Order Item Product Price` to Product_Price,
rename column `Order Item Discount` to Discount,
rename column `Sales per customer` to Price_after_discount,
rename column `Type` to Payement_Method,
rename column `Order Status` to Payement_Status,
rename column `Shipping Mode` to Shipping_Mode,
rename column `Delivery Status` to Delivery_Status;
-- correcting

alter table staging_datacosupp3
rename column `Customer City`  to Customer_City,
rename column Customer_City to Order_city;
alter table staging_datacosupp3
rename column `Benefit per order`  to Benefit_per_order,
rename column `Order Item Discount Rate` to Discount_rate,
rename column `Order State` to Order_State;



-- changing column place to make make the data esay to read
alter table staging_datacosupp3 
rename column `Customer Fname`  to Customer_First_Name ,
rename column`Customer Lname`  to Customer_Last_Name;

alter table staging_datacosupp3 
modify column Customer_ID int first
;
alter table staging_datacosupp3 
modify column  Customer_First_Name varchar(50)  after  Customer_ID
;
alter table staging_datacosupp3
modify column  Customer_Last_Name varchar(50)  after  Customer_First_Name;

alter table staging_datacosupp3
modify column  Customer_Country varchar(50)  after  Customer_Last_Name;

alter table staging_datacosupp3
modify column  Order_city varchar(50)  after  Customer_Country;
alter table staging_datacosupp3
modify column  Product_Category varchar(50)  after Order_city ;
alter table staging_datacosupp3
modify column  Department varchar(50)  after Product_Category ;
alter table staging_datacosupp3 
modify column  Product_Price varchar(50)  after Department ;
alter table staging_datacosupp3 
modify column  Discount varchar(50)  after Product_Price ;

alter table staging_datacosupp3 
modify column   Customer_Region varchar(50)  after  Customer_Last_Name ;

alter table staging_datacosupp3 
modify column  Product_Quantity int  after  Market  ;

alter table staging_datacosupp3 
modify column  Price_after_discount int  after Discount  ;

alter table staging_datacosupp3 
modify column  ShippingDate datetime  after DateOrders  ;

alter table staging_datacosupp3 
modify column  DateOrders datetime   after Payement_Method  ;

alter table staging_datacosupp3 
modify column  Late_delivery_risk varchar(50)   after ShippingDate  ;

alter table staging_datacosupp3 
modify column  Late_delivery_risk  varchar(50)  after `Days for shipment (scheduled)`  ;

alter table staging_datacosupp3 
modify column  Payement_Status  varchar(50)   after Payement_Method ;

alter table staging_datacosupp3 
modify column  Shipping_Mode  varchar(50)   after ShippingDate ;

alter table staging_datacosupp3 
modify column  Delivery_Status  varchar(50)   after Late_delivery_risk ;

alter table staging_datacosupp3 
modify column  Product_Name  varchar(50)   after Order_City ;


alter table staging_datacosupp3
modify column  Customer_Segment  varchar(50)   after Order_City ;

alter table staging_datacosupp3 
modify column Market  varchar(50)   after Department ;
-- correction
alter table staging_datacosupp2 
modify column Order_city  varchar(50)   after Customer_City ;

alter table staging_datacosupp3 
modify column Discount_rate  double   after Discount,
modify column Benefit_per_order  double   after Price_after_discount,
modify column Order_State  varchar(50)   after Customer_Country
 ;

alter table staging_datacosupp2 
modify column Order_city  varchar(50)   after Customer_City ;

select distinct mp1.`Customer City` ,mp2.Customer_City
 from staging_datacosupp3 as mp1
 right join staging_datacosupp2 as mp2 on  mp1.`Customer City` = mp2.Customer_City;
 
 select Customer_City
 from staging_datacosupp2
 where Customer_City is null;
 
 -- removing columm

alter table staging_datacosupp3
drop column `Customer Email`,
drop column `Customer Password`,
drop column `Order Zipcode`,
drop column `Product Description`;
 -- i droped these columun because they were double or ontain value unnecessary for the analyze
alter table staging_datacosupp3
drop column `Category Id`,
drop column `Customer Country`,
drop column `Customer Id`,
drop column `Customer State`,
drop column `Customer Street`,
drop column `Customer Zipcode`,
drop column `Department Id`,
drop column `Latitude`,
drop column `Longitude`,
drop column `Order Id`,
drop column `Order Item Cardprod Id`,

drop column `Order Item Id`,
drop column `Sales`,
drop column `Order Item Total`,
drop column `Product Card Id`,
drop column `Product Category Id`,
drop column `Product Image`,
drop column `Product Price`,
drop column `row_num`,

drop column `Product Status`;
alter table staging_datacosupp3
drop column `Order Profit Per Order`;

update staging_datacosupp3 set
Price_after_discount= Product_Price - Discount;

select *
from staging_datacosupp3
limit 50;

select mp1.`Benefit per order`,mp2.`Order Profit Per Order`
from staging_datacosupp3 as mp1
right join staging_datacosupp3 as mp2 on mp1.`Benefit per order`= mp2.`Order Profit Per Order`
where mp1.`Benefit per order`< 0;

-- i forget to run the duplicate query going to start to drop dupplicate

select *,row_number() over(partition by Customer_ID,Customer_First_Name,Customer_Last_Name,
Customer_Region,Customer_City,Order_State,
Customer_Segment,Department,Product_Name,Product_Price,Price_after_discount) as row_num 
from staging_datacosupp3
limit 50;






CREATE TABLE cleandata_supp (
  `Customer_ID` int DEFAULT NULL,
  `Customer_First_Name` varchar(50) DEFAULT NULL,
  `Customer_Last_Name` varchar(50) DEFAULT NULL,
  `Customer_Region` varchar(50) DEFAULT NULL,
  `Customer_City` varchar(50) DEFAULT NULL,
  `Customer_Country` varchar(50) DEFAULT NULL,
  `Order_State` varchar(50) DEFAULT NULL,
  `Order_city` varchar(50) DEFAULT NULL,
  `Customer_Segment` varchar(50) DEFAULT NULL,
  `Product_Name` varchar(50) DEFAULT NULL,
  `Product_Category` varchar(50) DEFAULT NULL,
  `Department` varchar(50) DEFAULT NULL,
  `Market` varchar(50) DEFAULT NULL,
  `Product_Quantity` int DEFAULT NULL,
  `Product_Price` varchar(50) DEFAULT NULL,
  `Discount` varchar(50) DEFAULT NULL,
  `Discount_rate` double DEFAULT NULL,
  `Price_after_discount` int DEFAULT NULL,
  `Benefit_per_order` double DEFAULT NULL,
  `Payement_Method` text,
  `Payement_Status` varchar(50) DEFAULT NULL,
  `DateOrders` datetime DEFAULT NULL,
  `ShippingDate` datetime DEFAULT NULL,
  `Shipping_Mode` varchar(50) DEFAULT NULL,
  `Days for shipping (real)` int DEFAULT NULL,
  `Days for shipment (scheduled)` int DEFAULT NULL,
  `Late_delivery_risk` varchar(50) DEFAULT NULL,
  `Delivery_Status` varchar(50) DEFAULT NULL,
  `Order Item Profit Ratio` double DEFAULT NULL,
  row_num int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

insert into cleandata_supp
select *,row_number() over(partition by Customer_ID,Customer_First_Name,Customer_Last_Name,
Customer_Region,Customer_City,Order_State,
Customer_Segment,Department,Product_Name,Product_Price,Price_after_discount) as row_num 
from staging_datacosupp3;
 select *
 from cleandata_supp;
 
 
 delete from cleandata_supp
 where row_num>1;
 alter table  cleandata_supp
 drop column row_num;
 
 select distinct Customer_Country,count(*)
 from cleandata_supp
 group by Customer_Country;
 
 select *
 from cleandata_supp m1
 right join  staging_datacosupp2 m2 on m1.Customer_ID=m2.Customer_ID
 where m1.Customer_ID is null;
