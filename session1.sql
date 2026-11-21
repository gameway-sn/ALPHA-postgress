CREATE TABLE orders (
	first_name TEXT,
  last_name TEXT,
  city TEXT,
  product TEXT,
  quantity INTEGER,
  unit_price NUMERIC(38,2),
  discount_percent INTEGER
);


insert into orders 
VALUES
('Arjun', 'Kumar', 'Chennai', 'Keyboard', 3, 1250, 10),
('Meena', 'Iyer', 'Madurai', 'Monitor', 2, 8999, 5),
('Karthik', 'Raja', 'Coimbatore', 'Mouse', 10, 349, 0),
('Divya', 'Subramanian', 'Chennai', 'Laptop', 1, 54990, 12),
('Vikram', 'Selvam', 'Trichy', 'Webcam', 4, 2199, 15);

insert into orders
VALUES
  ('Priya', 'Natarajan', 'Salem', 'Headphones', 2 , 1799, 0);

select * from orders;

select city, product from orders;

select quantity*unit_price as gross from orders;
select round((quantity*unit_price)*(discount_percent/100.0),2) as discount from orders;

select product, quantity/3 as boxes, quantity%3 as left_over from orders;

select first_name || ' ' ||last_name, concat(first_name,' ', last_name), concat(first_name,', ', last_name) from orders;

select length(concat(first_name, ' ', last_name)) as counted from orders;

select concat(product,' x',quantity,' @ ', round(unit_price)) as label from orders;

select concat(concat(first_name, ' ', last_name), ' (', upper(city), '): ', quantity, ' x ', product, ' = ', round(quantity*unit_price - (quantity*unit_price*(discount_percent / 100.0)), 2)) as reciept from orders;