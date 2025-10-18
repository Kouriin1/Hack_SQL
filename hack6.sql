
-- COUNTRY

CREATE TABLE countries (
    id_country serial PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

-- ROLES

CREATE TABLE roles (
    id_role serial PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

-- TAXES

CREATE TABLE taxes (
    id_tax serial PRIMARY KEY,
    percentage NUMERIC NOT NULL
);


-- OFFERS

CREATE TABLE offers (
    id_offer serial PRIMARY KEY,
    status BOOLEAN NOT NULL DEFAULT FALSE
);


-- DISCOUNTS

CREATE TABLE discounts (
    id_discount serial PRIMARY KEY,
    status BOOLEAN NOT NULL DEFAULT FALSE,
    percentage NUMERIC
);


-- PAYMENTS

CREATE TABLE payments (
    id_payment serial PRIMARY KEY,
    type VARCHAR(50) NOT NULL
);


-- INVOICE STATUS

CREATE TABLE invoice_status (
    id_invoice_status serial PRIMARY KEY,
    status varchar(60)
);


-- CUSTOMERS

CREATE TABLE customers (
    id_email serial PRIMARY KEY,
    email varchar(100) unique,
    id_country integer NOT NULL,
    id_role integer NOT NULL,
    name VARCHAR(50) NOT NULL,
    age integer NOT NULL,
    password VARCHAR(50) NOT NULL,
    physical_address VARCHAR(100) NOT NULL,
        FOREIGN KEY (id_country) REFERENCES countries (id_country) ON UPDATE CASCADE,
        FOREIGN KEY (id_role) REFERENCES roles (id_role) ON UPDATE CASCADE
);


-- PRODUCTS

CREATE TABLE products (
    id_product serial PRIMARY KEY,
    id_discount integer,
    id_offer integer,
    id_tax integer NOT NULL,
    name VARCHAR(50) NOT NULL,
    details VARCHAR(100) NOT NULL,
    minimum_stock integer NOT NULL,
    maximum_stock integer NOT NULL,
    current_stock integer NOT NULL,
    price NUMERIC NOT NULL,
    price_with_tax NUMERIC NOT NULL,
        FOREIGN KEY (id_discount) REFERENCES discounts (id_discount) ON UPDATE CASCADE ON delete SET NULL,
        FOREIGN KEY (id_offer) REFERENCES offers (id_offer) ON UPDATE CASCADE ON delete SET NULL,
        FOREIGN KEY (id_tax) REFERENCES taxes (id_tax) ON UPDATE CASCADE
);

-- INVOICES

CREATE TABLE invoices (
    id_invoice serial PRIMARY KEY,
    id_customer integer NOT NULL,
    id_payment integer NOT NULL,
    id_invoice_status integer NOT NULL,
    date TIMESTAMP NOT NULL,
    total_to_pay NUMERIC,
        FOREIGN KEY (id_customer) REFERENCES customers (id_email) ON UPDATE CASCADE,
        FOREIGN KEY (id_payment) REFERENCES payments (id_payment) ON UPDATE CASCADE,
        FOREIGN KEY (id_invoice_status) REFERENCES invoice_status (id_invoice_status) ON UPDATE CASCADE
);

-- ORDERS

CREATE TABLE orders (
    id_order serial PRIMARY KEY,
    id_invoice integer NOT NULL,
    id_product integer NOT NULL,
    detail VARCHAR(100),
    amount NUMERIC,
    price NUMERIC,
       FOREIGN KEY (id_invoice) REFERENCES invoices (id_invoice) ON delete CASCADE ON UPDATE CASCADE,
       FOREIGN KEY (id_product) REFERENCES products (id_product)  ON delete CASCADE ON UPDATE CASCADE
);


-- PRODUCTS_CUSTOMERS 

CREATE TABLE products_customers (
    id_product integer NOT NULL,
    customer_email varchar(100) NOT NULL,
    PRIMARY KEY (id_product, customer_email),
       FOREIGN KEY (id_product) REFERENCES products (id_product) ON delete CASCADE ON UPDATE CASCADE,
        FOREIGN KEY (customer_email) REFERENCES customers (email) ON delete CASCADE ON UPDATE CASCADE
);



insert into countries (name) values ('Venezuela'), ('Colombia'), ('Mexico');
select * from countries;

insert into roles (name) values ('Gerente'), ('Jefe') , ('Empleado');
select * from roles;

insert into taxes (percentage) values (4), (2.3), (30);
select * from taxes;

insert into offers (status) VALUES (true), (true), (true);
select * from offers;

insert into discounts (status, percentage) VALUES (true, 5.00), (true, 10.00), (true, 25.00);
select * from discounts;


insert into payments (type) VALUES
('Transferencia Bancaria'), ('PayPal'), ('Efectivo'), ('Binance'), ('Pago Móvil'), ('Zelle');
select * from payments;


insert into invoice_status (status) values ('Pendiente de Pago'), ('Pagada'), ('Cancelada');
select * from invoice_status;

insert into customers (email, id_country, id_role, name, age, password, physical_address) values
('Roger@gmail.com', 1, 1, 'Roger Montero', 20, 'rm', 'Caricuao, Caracas'), --Primer usuario para eliminar
('Jose@gmail.com', 2, 2, 'Jose Frontera', 23, 'JS', 'Las Mercedes, Caracas'),
('Oscary@gmail.com', 3, 3, 'Oscary Rada', 26, 'OR', 'Bellas Artes, Caracas');
select * from customers;


insert into products (
id_discount, 
id_offer, 
id_tax, 
name, 
details, 
minimum_stock, 
maximum_stock, 
current_stock,
price, 
price_with_tax) values
(1, 1, 1, 'Laptop Gaming Pro', 'Potente laptop para juegos y diseño.', 5, 20, 1500.00, 1650.00, 1650*0.1 + 1650.00), -- Tax 10%
(2, 2, 2, 'Monitor', 'Monitor de alta resolución para trabajo.', 10, 50, 450.00, 517.50, 517.50*0.15 + 517.50),   -- Tax 15%
(3, 3, 3, 'Teclado', 'Teclado RGB con switches táctiles.', 20, 100, 99.99, 119.99, 119.99*0.2 + 119.9);    -- Tax 20%
select * from products;

insert into invoices (id_customer , id_payment , id_invoice_status , date , total_to_pay) values
(1, 1, 1, '2025-10-11', 1815.00),
(2, 2, 2, '2025-10-12', 595.1250),
(3, 3, 3, '2025-10-27', 143.898);
select * from invoices;

insert into orders (id_invoice, id_product, detail, amount, price ) values
(1,1,'Laptop Gaming Pro', 1 , 1815.00),
(1,1,'Monitor', 1 , 595.1250),
(1,1,'Teclado', 2 ,  143.898*2);
select * from orders;

insert into products_customers (id_product, customer_email) values
(1,'Roger@gmail.com'),
(2,'Oscary@gmail.com'),
(3,'Jose@gmail.com');
select * from products_customers;

-- delete last first user

--elimina las órdenes asociadas a las facturas de ese cliente
delete from orders where id_invoice IN (SELECT id_invoice from invoices where id_customer = 3);

-- Luego elimina las facturas del cliente
delete from invoices where id_customer = 3;

-- Finalmente elimina el cliente
delete from customers where email = 'Oscary@gmail.com';

SELECT * from customers;

-- updating last user and taxes

-- user
update customers set email = 'Oscary@gmail.com' where id_email = 2;
select * from customers;

-- taxes
update taxes set percentage = 10.00 where id_tax = 1;
update taxes set percentage = 20.00 where id_tax = 2;
update taxes set percentage = 30.00 where id_tax = 3;
select * from taxes;

-- updating prices

update orders set price = 1000 where id_order = 1;
update orders set price = 2000 where id_order = 2;
update orders set price = 3000 where id_order = 3;
select * from orders;

update invoices set total_to_pay = 1000 where id_customer = 1;
update invoices set total_to_pay = 2000 where id_customer = 2;
select * from invoices;

