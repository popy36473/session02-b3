create schema sales

create table sales.customers(
	customer_id serial PRIMARY KEY,
	first_name varchar(50) NOT NULL,
	last_name varchar(50) NOT NULL,
	email varchar(100) NOT NULL UNIQUE,
	phone int
);

create table sales.products(
	product_id serial PRIMARY KEY,
	product_name varchar(100) NOT NULL,
	price decimal(15,2) NOT NULL,
	stock_quality int NOT NULL
);


create table sales.orders(
	order_id serial PRIMARY KEY,
	customer_id int references sales.customers(customer_id),
	order_date timestamp NOT NULL
);

create table sales.OrderItems(
	order_item_id serial PRIMARY KEY,
	order_id int references sales.orders(order_id),
	product_id int references sales.products(product_id),
	quantity int check(quantity > 1)
);