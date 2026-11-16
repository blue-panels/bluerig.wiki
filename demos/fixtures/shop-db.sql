-- The database shop of the tape query: customers, products and their orders.
create table customers (id serial primary key, name text not null, city text not null);
create table products (id serial primary key, title text not null, price numeric(8,2) not null);
create table orders (id serial primary key, customer_id int not null references customers,
                     product_id int not null references products, qty int not null,
                     created date not null);
insert into customers (name, city) values
    ('Ada Lovelace', 'London'), ('Alan Turing', 'Manchester'), ('Grace Hopper', 'New York'),
    ('Linus Torvalds', 'Portland'), ('Margaret Hamilton', 'Boston');
insert into products (title, price) values
    ('Keyboard', 49.90), ('Monitor', 189.00), ('Mouse', 19.50), ('Desk lamp', 34.00),
    ('Headphones', 79.00);
insert into orders (customer_id, product_id, qty, created)
select 1 + (g % 5), 1 + ((g * 7) % 5), 1 + (g % 3), date '2026-10-01' + (g % 40)
from generate_series(1, 200) g;
analyze;
