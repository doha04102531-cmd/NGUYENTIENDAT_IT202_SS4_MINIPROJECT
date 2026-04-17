create database ShopManager;
use ShopManager;

create table Categories(
	category_id int primary key auto_increment,
	category_name varchar(150) not null 
);
create table Products(
	product_id int primary key auto_increment,
	product_name varchar(150) not null,
	price decimal(10,2) not null check(price > 0),
	stock int not null,
	category_id int,
    constraint fk_Categories foreign key (category_id) references Categories(category_id)
);

INSERT INTO Categories(category_name)
VALUE('Điện tử'),('Thời trang');

INSERT INTO Products(product_name, price, stock, category_id)
VALUE('iPhone 15', 25000000, 10, '1'),
	 ('Samsung S23', 20000000, 5, '1'),
     ('Áo sơ mi nam', 500000, 50, '2'),
     ('Giày thể thao', 1200000, 20, '2');
     
UPDATE Products
SET price = 26000000
WHERE product_name = 'iPhone 15';

UPDATE Products
SET stock = stock + 10
WHERE category_id = '1';

DELETE FROM Products
WHERE product_id = 4;

DELETE FROM Products
WHERE price < 1000000;

SELECT * FROM Products;

SELECT * FROM Products WHERE stock > 15;


SELECT * FROM Products WHERE price >= 1000000 AND price <= 25000000;

SELECT * FROM Products WHERE not product_name = 'iPhone 15' AND stock > 0;

SELECT * FROM Products WHERE not category_id = 1 AND price > 500000;

