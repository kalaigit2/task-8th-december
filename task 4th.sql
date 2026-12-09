use companydb;
create table movie_bookings(
booking_id int primary key,
customer_name varchar(50),
movie_name varchar(50),
theatre_name varchar(50),
tickets int,
ticket_price decimal(10,2),
booking_date date
);
INSERT INTO movie_bookings (booking_id, customer_name, movie_name, theatre_name, tickets, ticket_price, booking_date)
VALUES
    (1, 'Arun Kumar',    'Leo',            'PVR Cinemas',     3, 250.00, '2026-11-02'),
    (2, 'Priya Sharma',  'Jailer',         'INOX',            2, 300.00, '2026-11-09'),
    (3, 'Rahul Verma',   'Vikram',         'Sathyam Cinemas', 4, 220.00, '2026-11-15'),
    (4, 'Sneha Reddy',   'Leo',            'INOX',            2, 280.00, '2026-11-21'),
    (5, 'Karthik Raja',  'Master',         'PVR Cinemas',     5, 200.00, '2026-12-01'),
    (6, 'Divya Nair',    'Jailer',         'Sathyam Cinemas', 3, 260.00, '2026-12-07');
select upper(movie_name) from movie_bookings;
select year(booking_date) from movie_bookings;
select movie_name,sum(ticket_price)as total_price from movie_bookings group by movie_name;
select theatre_name, sum(tickets) as total_tickets from movie_bookings group by theatre_name;
select movie_name, sum(tickets)  from movie_bookings group by movie_name having sum(tickets)>20;
 SET SQL_SAFE_UPDATES = 0; update movie_bookings set tickets=20 where movie_name='leo';SET SQL_SAFE_UPDATES = 1;
 select * from movie_bookings;
 select theatre_name,sum(ticket_price) from movie_bookings group by theatre_name order by sum(ticket_price)desc limit 1 ;
 select * from movie_bookings where customer_name like '%a%';
 select branch, sum(amount)  from transactions group by branch having sum(amount)>15000;
 