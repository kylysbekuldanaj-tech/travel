-- 1. елдер кестесі
create table countries (
    country_id serial primary key,
    country_name varchar(100) not null unique,
    iso_code char(3) not null unique,
    visa_required boolean not null default false,
    created_at timestamp not null default current_timestamp
);

-- 2. бағыттар / қалалар кестесі
create table destinations (
    destination_id serial primary key,
    country_id int not null references countries(country_id) on delete restrict,
    city_name varchar(100) not null,
    season_peak varchar(50),
    description text,
    image_url text,
    unique (country_id, city_name)
);

-- 3. қонақүйлер кестесі
create table hotels (
    hotel_id serial primary key,
    destination_id int not null references destinations(destination_id) on delete restrict,
    hotel_name varchar(150) not null,
    star_rating smallint check (star_rating between 1 and 5),
    price_per_night numeric(12, 2) not null check (price_per_night > 0),
    address varchar(255)
);

-- 4. әуе рейстері кестесі
create table flights (
    flight_id serial primary key,
    flight_number varchar(20) not null unique,
    airline_name varchar(120) not null,
    departure_destination_id int not null references destinations(destination_id) on delete restrict,
    arrival_destination_id int not null references destinations(destination_id) on delete restrict,
    departure_time timestamp not null,
    arrival_time timestamp not null,
    ticket_price numeric(12, 2) not null check (ticket_price > 0),
    check (arrival_time > departure_time),
    check (departure_destination_id <> arrival_destination_id)
);

-- 5. көлік / трансфер кестесі
create table transport (
    transport_id serial primary key,
    destination_id int not null references destinations(destination_id) on delete restrict,
    transport_type varchar(50) not null, -- bus, transfer, train, yacht
    provider_name varchar(120) not null,
    capacity int not null check (capacity > 0),
    daily_cost numeric(12, 2) not null check (daily_cost >= 0)
);

-- 6. гидтер кестесі
create table guides (
    guide_id serial primary key,
    full_name varchar(150) not null,
    phone varchar(30) not null unique,
    email varchar(120) unique,
    languages varchar(150) not null,
    experience_years int not null default 0 check (experience_years >= 0),
    daily_rate numeric(12, 2) not null check (daily_rate >= 0),
    is_active boolean not null default true
);

-- 7. турпакеттер кестесі
create table tour_packages (
    package_id serial primary key,
    package_code varchar(30) not null unique,
    title varchar(180) not null,
    destination_id int not null references destinations(destination_id) on delete restrict,
    hotel_id int references hotels(hotel_id) on delete set null,
    flight_id int references flights(flight_id) on delete set null,
    transport_id int references transport(transport_id) on delete set null,
    duration_days int not null check (duration_days > 0),
    base_cost numeric(12, 2) not null check (base_cost >= 0),
    sale_price numeric(12, 2) not null check (sale_price > 0),
    is_active boolean not null default true
);

-- 8. нақты шығатын турлар кестесі
create table tours (
    tour_id serial primary key,
    package_id int not null references tour_packages(package_id) on delete restrict,
    guide_id int references guides(guide_id) on delete set null,
    start_date date not null,
    end_date date not null,
    total_seats int not null check (total_seats > 0),
    available_seats int not null check (available_seats >= 0),
    status varchar(30) not null default 'planned', -- planned, ongoing, completed, cancelled
    check (end_date >= start_date),
    check (available_seats <= total_seats)
);

-- 9. клиенттер кестесі
create table clients (
    client_id serial primary key,
    full_name varchar(150) not null,
    email varchar(120) not null unique,
    phone varchar(30) not null unique,
    passport_number varchar(30) unique,
    birth_date date,
    registered_at timestamp not null default current_timestamp
);

-- 10. жеңілдіктер / промокодтар кестесі
create table discounts (
    discount_id serial primary key,
    promo_code varchar(40) not null unique,
    description varchar(200),
    discount_percent numeric(5, 2) not null check (discount_percent > 0 and discount_percent <= 100),
    valid_from date not null,
    valid_to date not null,
    is_active boolean not null default true,
    check (valid_to >= valid_from)
);

-- 11. брондаулар кестесі
create table bookings (
    booking_id serial primary key,
    booking_code varchar(40) not null unique,
    client_id int not null references clients(client_id) on delete restrict,
    tour_id int not null references tours(tour_id) on delete restrict,
    discount_id int references discounts(discount_id) on delete set null,
    booking_date timestamp not null default current_timestamp,
    participants_count int not null check (participants_count > 0),
    total_amount numeric(12, 2) not null check (total_amount >= 0),
    status varchar(30) not null default 'pending' -- pending, confirmed, paid, cancelled
);

-- 12. брондау қатысушылары кестесі
create table booking_participants (
    participant_id serial primary key,
    booking_id int not null references bookings(booking_id) on delete cascade,
    full_name varchar(150) not null,
    passport_number varchar(30) not null,
    birth_date date not null,
    seat_number varchar(15)
);

-- 13. визалық және медициналық сақтандыру кестесі
create table insurance (
    insurance_id serial primary key,
    booking_id int not null references bookings(booking_id) on delete cascade,
    participant_id int references booking_participants(participant_id) on delete set null,
    policy_number varchar(50) not null unique,
    insurance_type varchar(50) not null, -- visa, medical, travel_all_risk
    provider_name varchar(120) not null,
    coverage_amount numeric(12, 2) not null check (coverage_amount > 0),
    policy_cost numeric(12, 2) not null check (policy_cost >= 0),
    visa_status varchar(30) not null default 'pending', -- pending, approved, rejected, not_required
    issued_at date not null default current_date
);

-- 14. төлемдер кестесі
create table payments (
    payment_id serial primary key,
    booking_id int not null references bookings(booking_id) on delete restrict,
    payment_date timestamp not null default current_timestamp,
    amount numeric(12, 2) not null check (amount > 0),
    payment_method varchar(30) not null, -- card, bank_transfer, cash, kaspi_qr
    payment_status varchar(30) not null default 'completed' -- completed, pending, refunded, failed
);

-- 15. пікірлер мен рейтингтер кестесі
create table reviews (
    review_id serial primary key,
    client_id int not null references clients(client_id) on delete cascade,
    tour_id int not null references tours(tour_id) on delete cascade,
    rating smallint not null check (rating between 1 and 5),
    comment text,
    created_at timestamp not null default current_timestamp,
    unique (client_id, tour_id)
);
