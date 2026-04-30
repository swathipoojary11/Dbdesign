CREATE TABLE Locations (
    pincode INT PRIMARY KEY,
    city VARCHAR(50),
    state VARCHAR(50)
)

insert into Locations (pincode, city, state) values 
(575001, 'mangalore', 'karnataka'),
(560001, 'bangalore', 'karnataka'),
(110001, 'delhi', 'delhi'),
(400001, 'mumbai', 'maharashtra'),
(600001, 'chennai', 'tamil nadu'),
(500001, 'hyderabad', 'telangana'),
(700001, 'kolkata', 'west bengal'),
(380001, 'ahmedabad', 'gujarat'),
(682001, 'kochi', 'kerala'),
(302001, 'jaipur', 'rajasthan');
CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    firstName VARCHAR(50),
    lastName VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(15)
);
insert into Users (user_id, firstName, lastName, email, phone) values 
(1, 'rahul', 'kumar', 'rahul@gmail.com', '9000000001'),
(2, 'anita', 'sharma', 'anita@gmail.com', '9000000002'),
(3, 'vijay', 'nair', 'vijay@gmail.com', '9000000003'),
(4, 'pooja', 'shetty', 'pooja@gmail.com', '9000000004'),
(5, 'arjun', 'reddy', 'arjun@gmail.com', '9000000005'),
(6, 'neha', 'singh', 'neha@gmail.com', '9000000006'),
(7, 'karan', 'patel', 'karan@gmail.com', '9000000007'),
(8, 'meena', 'iyer', 'meena@gmail.com', '9000000008'),
(9, 'suresh', 'das', 'suresh@gmail.com', '9000000009'),
(10, 'kavya', 'rao', 'kavya@gmail.com', '9000000010');
CREATE TABLE Movies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(100),
    language VARCHAR(30),
    genre VARCHAR(50),
    duration INT
);
insert into Movies values 
(1, 'leo', 'tamil', 'action', 150),
(2, 'kgf', 'kannada', 'action', 155),
(3, 'rrr', 'telugu', 'drama', 180),
(4, 'jawan', 'hindi', 'action', 160),
(5, 'pathaan', 'hindi', 'thriller', 145),
(6, 'vikram', 'tamil', 'action', 170),
(7, 'pushpa', 'telugu', 'action', 165),
(8, 'drishyam', 'malayalam', 'thriller', 140),
(9, '3 idiots', 'hindi', 'comedy', 170),
(10, 'bahubali', 'telugu', 'epic', 180);
CREATE TABLE SeatTypes (
    type_id INT PRIMARY KEY,
    typeName VARCHAR(20),
    price_multiplier DECIMAL(3, 2)
);

insert into SeatTypes values 
(1, 'regular', 1.00),
(2, 'premium', 1.50),
(3, 'vip', 2.00);

CREATE TABLE Theatres (
    theatre_id INT PRIMARY KEY,
    theatreName VARCHAR(100),
    pincode INT,
    FOREIGN KEY (pincode) REFERENCES Locations(pincode)
);
insert into Theatres values 
(1, 'pvr', 575001),
(2, 'inox', 560001),
(3, 'cinepolis', 110001),
(4, 'miraj', 400001),
(5, 'spi cinemas', 600001),
(6, 'asian cinemas', 500001),
(7, 'navina', 700001),
(8, 'city gold', 380001),
(9, 'shenet', 682001),
(10, 'raj mandir', 302001);
CREATE TABLE Screens (
    screen_id INT PRIMARY KEY,
    theatre_id INT,
    screen_name VARCHAR(50),
    total_seats INT,
    video_quality VARCHAR(20),
    FOREIGN KEY (theatre_id) REFERENCES Theatres(theatre_id)
);

insert into Screens values 
(1, 1, 'screen 1', 100, '4k'),
(2, 2, 'screen 1', 120, '2k'),
(3, 3, 'screen 2', 150, '4k'),
(4, 4, 'screen 1', 90, 'hd'),
(5, 5, 'screen 3', 130, '4k'),
(6, 6, 'screen 1', 110, '2k'),
(7, 7, 'screen 2', 140, 'hd'),
(8, 8, 'screen 1', 100, '4k'),
(9, 9, 'screen 2', 120, '2k'),
(10, 10, 'screen 1', 150, '4k');
CREATE TABLE Seats (
    seat_id INT PRIMARY KEY,
    screen_id INT,
    type_id INT,
    seatNumber VARCHAR(10),
    FOREIGN KEY (screen_id) REFERENCES Screens(screen_id),
    FOREIGN KEY (type_id) REFERENCES SeatTypes(type_id)
);
insert into Seats values 
(1, 1, 1, 'a1'),
(2, 1, 2, 'a2'),
(3, 2, 1, 'b1'),
(4, 2, 3, 'b2'),
(5, 3, 1, 'c1'),
(6, 3, 2, 'c2'),
(7, 4, 1, 'd1'),
(8, 5, 3, 'e1'),
(9, 6, 2, 'f1'),
(10, 7, 1, 'g1');
CREATE TABLE Shows (
    show_id INT PRIMARY KEY,
    movie_id INT,
    screen_id INT,
    show_time DATETIME,
    showbase_price DECIMAL(10, 2),
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    FOREIGN KEY (screen_id) REFERENCES Screens(screen_id)
);
insert into Shows values 
(1, 1, 1, '2026-05-01 10:00:00', 200.00),
(2, 2, 2, '2026-05-01 13:00:00', 250.00),
(3, 3, 3, '2026-05-01 16:00:00', 300.00),
(4, 4, 4, '2026-05-01 19:00:00', 220.00),
(5, 5, 5, '2026-05-02 10:00:00', 210.00),
(6, 6, 6, '2026-05-02 13:00:00', 260.00),
(7, 7, 7, '2026-05-02 16:00:00', 280.00),
(8, 8, 8, '2026-05-02 19:00:00', 240.00),
(9, 9, 9, '2026-05-03 10:00:00', 200.00),
(10, 10, 10, '2026-05-03 13:00:00', 300.00);
CREATE TABLE ShowSeats (
    show_seat_id INT PRIMARY KEY,
    show_id INT,
    seat_id INT,
    status VARCHAR(20),
    lock_until TIMESTAMP,
    FOREIGN KEY (show_id) REFERENCES Shows(show_id),
    FOREIGN KEY (seat_id) REFERENCES Seats(seat_id)
);
insert into ShowSeats values 
(1, 1, 1, 'available', null),
(2, 1, 2, 'booked', null),
(3, 2, 3, 'available', null),
(4, 3, 5, 'locked', current_timestamp),
(5, 4, 7, 'available', null),
(6, 5, 8, 'booked', null),
(7, 6, 9, 'available', null),
(8, 7, 10, 'available', null),
(9, 8, 4, 'locked', current_timestamp),
(10, 9, 6, 'available', null);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    user_id INT,
    show_id INT,
    booking_date TIMESTAMP,
    totalPrice DECIMAL(10, 2),
    paymentStatus VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (show_id) REFERENCES Shows(show_id)
);

insert into Bookings values 
(1, 1, 1, current_timestamp, 200.00, 'paid'),
(2, 2, 2, current_timestamp, 250.00, 'paid'),
(3, 3, 3, current_timestamp, 300.00, 'pending'),
(4, 4, 4, current_timestamp, 220.00, 'paid'),
(5, 5, 5, current_timestamp, 210.00, 'cancelled'),
(6, 6, 6, current_timestamp, 260.00, 'paid'),
(7, 7, 7, current_timestamp, 280.00, 'paid'),
(8, 8, 8, current_timestamp, 240.00, 'pending'),
(9, 9, 9, current_timestamp, 200.00, 'paid'),
(10, 10, 10, current_timestamp, 300.00, 'paid');
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    booking_id INT,
    payment_method VARCHAR(50),

    amount DECIMAL(10, 2),
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id)
);

insert into Payments values 
(1, 1, 'upi', 200.00),
(2, 2, 'card', 250.00),
(3, 3, 'upi', 300.00),
(4, 4, 'net banking', 220.00),
(5, 5, 'upi', 210.00),
(6, 6, 'card', 260.00),
(7, 7, 'upi', 280.00),
(8, 8, 'cash', 240.00),
(9, 9, 'upi', 200.00),
(10, 10, 'card', 300.00);

CREATE TABLE Tickets (
    ticket_id INT PRIMARY KEY,
    booking_id INT, 
    show_seat_id INT, 
    user_id INT, 
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id),
    FOREIGN KEY (show_seat_id) REFERENCES ShowSeats(show_seat_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);
insert into Tickets (ticket_id, booking_id, show_seat_id, user_id) values 
(1001, 1, 1, 1),
(1002, 1, 2, 2),
(1003, 2, 3, 3),
(1004, 3, 4, 4),
(1005, 4, 5, 5),
(1006, 5, 6, 6),
(1007, 6, 7, 7),
(1008, 7, 8, 8),
(1009, 8, 9, 9),
(1010, 9, 10, 10);



insert into Tickets (ticket_id, booking_id, show_seat_id, user_id) values 
(1011, 2, 3, 1),
(1012, 3, 4, 1),
(1013, 4, 5, 1);

ALTER TABLE Bookings DROP FOREIGN KEY Bookings_ibfk_1;
ALTER TABLE Bookings RENAME TO Old_Bookings;
CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    show_id INT,
    booking_date TIMESTAMP,
    totalPrice DECIMAL(10, 2),
    paymentStatus VARCHAR(20),
    FOREIGN KEY (show_id) REFERENCES Shows(show_id)
);
INSERT INTO Bookings (booking_id, show_id, booking_date, totalPrice, paymentStatus)
SELECT booking_id, show_id, booking_date, totalPrice, paymentStatus FROM Old_Bookings;

SELECT * from Bookings b ;
DROP TABLE Old_Bookings;

select 
u.user_id,
u.firstName,
m.title as movie_name,
t.theatreName,
s.show_time,
se.seatNumber
from Tickets tk
join Users u on tk.user_id = u.user_id
join Bookings b on tk.booking_id = b.booking_id
join Shows s on b.show_id = s.show_id
join Movies m on s.movie_id = m.movie_id
join Screens sc on s.screen_id = sc.screen_id
join Theatres t on sc.theatre_id = t.theatre_id
join ShowSeats ss on tk.show_seat_id = ss.show_seat_id
join Seats se on ss.seat_id = se.seat_id
where tk.user_id = 1
and s.show_time >= '2026-05-01'
and s.show_time <= '2026-05-03';

SELECT 
    m.title AS MovieName,
    COUNT(b.booking_id) AS TotalBookings
FROM Movies m
JOIN Shows s ON m.movie_id = s.movie_id
JOIN Bookings b ON s.show_id = b.show_id
GROUP BY m.title
ORDER BY TotalBookings DESC
LIMIT 5;

SELECT 
    th.theatreName,
    m.title AS Movie,
    s.show_time,
    sc.total_seats AS Capacity,
    COUNT(t.ticket_id) AS SeatsBooked,
    (sc.total_seats - COUNT(t.ticket_id)) AS AvailableSeats
FROM Shows s
JOIN Movies m ON s.movie_id = m.movie_id
JOIN Screens sc ON s.screen_id = sc.screen_id
JOIN Theatres th ON sc.theatre_id = th.theatre_id
LEFT JOIN Bookings b ON s.show_id = b.show_id
LEFT JOIN Tickets t ON b.booking_id = t.booking_id
WHERE th.theatre_id = 1 
  AND DATE(s.show_time) = '2026-05-01'
GROUP BY s.show_id;



begin transaction;
update ShowSeats 
set status = 'booked'
where show_seat_id = 3 
and status = 'available';
select changes();
insert into Bookings (booking_id, show_id, booking_date, totalPrice, paymentStatus)
values (20, 2, current_timestamp, 250.00, 'paid');
insert into Tickets (ticket_id, booking_id, show_seat_id, user_id)
values (3001, 20, 3, 1);
commit;

select 
booking_id, show_id, booking_date, totalPrice, paymentStatus
from Bookings
where booking_id = 20;

select 
ticket_id, booking_id, show_seat_id, user_id
from Tickets
where booking_id = 20;

select 
show_seat_id, status
from ShowSeats
where show_seat_id = 3;
