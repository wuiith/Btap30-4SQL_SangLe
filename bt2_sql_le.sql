create database cinemagic;
use cinemagic;

create table movies (
    id int auto_increment primary key,
    title varchar(255) not null,
    duration_minutes int not null,
    age_restriction int default 0,
    check (age_restriction in (0, 13, 16, 18))
);

create table rooms (
    id int auto_increment primary key,
    name varchar(100) not null,
    max_seats int not null,
    status varchar(20) default 'active',
    check (status in ('active', 'maintenance'))
);

create table showtimes (
    id int auto_increment primary key,
    movie_id int,
    room_id int,
    show_time datetime not null,
    ticket_price decimal(10,2) not null,
    check (ticket_price >= 0),
    foreign key (movie_id) references movies(id),
    foreign key (room_id) references rooms(id)
);

create table bookings (
    id int auto_increment primary key,
    showtime_id int,
    customer_name varchar(255) not null,
    phone varchar(20),
    booking_date datetime default current_timestamp,
    foreign key (showtime_id) references showtimes(id)
);