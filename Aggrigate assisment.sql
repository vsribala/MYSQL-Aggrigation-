show databases;
use sales_info;
create table shopping (
product_id int auto_increment primary key,
product_name varchar(20),
product_price float );
desc shopping;
insert into shopping values (01,'Mobile',85000),(02,'laptop',60000),(03,'Smartwatch',30000),(04,'Tablefan',10000),(05,'shoe',2500);
select * from shopping;
select max(product_price) as Highest_Price from shopping;
select min(product_price) as Lowest_Price from shopping;
select product_name,count(*) as total_product from shopping group by product_name;
select product_name,product_price from shopping where product_price = (select max(product_price) from shopping) or product_price = (select min(product_price) from shopping);