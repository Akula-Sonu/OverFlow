create database orderFlow;
use orderFlow;

-- --------------------------- Categories -----------------------
create table categories (category_id int auto_increment primary key,
                         category_name varchar(100) not null unique);
                         
                         
-- -------------------------------Products---------------------------------

create table products(product_id int auto_increment primary key,
					  `name` varchar(150) not null,
                      price decimal(10,2) not null check(price >=0),
                      stock int not null default 0 check(stock>=0),
                      category_id int not null,
                      constraint fk_products_category_id foreign key (category_id) references categories(category_id) on delete restrict on update restrict
                      );


-- ------------------------------Customers-------------------------------

create table customers(customer_id int auto_increment primary key,
                        name varchar(100) not null,
						email varchar(255) not null unique);
                        

-- ---------------------------------Orders-----------------------------------

create table orders(order_id int auto_increment primary key,
                    customer_id int not null,
                    order_date datetime not null default current_timestamp,
                    `status` enum('PENDING','PROCESSING','COMPLETED','CANCELLED') not null default 'PENDING' ,
                    constraint fk_orders_customer_id foreign key(customer_id) references customers(customer_id) on delete restrict on update restrict);


-- ------------------------------------ Order Items ---------------------------

create table order_items(
	order_item_id int auto_increment primary key,
	order_id int not null,
	product_id int not null,
	quantity int not null check(quantity > 0),
	unit_price decimal(10,2) not null check(unit_price >= 0),
	constraint fk_order_items_order_id foreign key (order_id) references orders(order_id) on delete restrict on update restrict,
	constraint fk_order_items_product_id foreign key (product_id) references products(product_id) on delete restrict on update restrict
);
                        

-- ------------------------------------- Payments -----------------------------------

create table payments (
    payment_id int auto_increment primary key,
    order_id int not null,
    payment_method enum('CASH', 'UPI', 'CREDIT_CARD', 'PAYPAL', 'REWARD_POINTS') not null,
    amount decimal(10, 2) not null check (amount >= 0),
    payment_status enum('PENDING', 'SUCCESS', 'FAILED') not null default 'PENDING',
    payment_date datetime not null default current_timestamp,
    constraint fk_payments_order_id 
        foreign key (order_id) 
        references orders(order_id) 
        on delete restrict 
        on update restrict
);


