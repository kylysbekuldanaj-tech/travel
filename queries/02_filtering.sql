-- 1 виза қажет етпейтін елдер тізімі
select distinct country_id, country_name, iso_code
from countries
where visa_required = false
order by country_name asc;

-- 2көп шартты сүзу — 5 жұлдызды қонақүйлер (бағасы 100-ден 250-ге дейін)
select hotel_id, hotel_name, star_rating, price_per_night
from hotels
where star_rating = 5 and price_per_night between 100 and 250
order by price_per_night desc;

-- 3 көп шартты сүзу — төленген немесе расталған ірі брондаулар (not жоққа шығарумен)
select booking_id, booking_code, total_amount, status
from bookings
where (status = 'paid' or status = 'confirmed')
  and not (total_amount < 1500)
order by total_amount desc
limit 15;

--4 белгілі бір төлем әдістері бойынша сүзу (in)
select payment_id, booking_id, amount, payment_method, payment_status
from payments
where payment_method in ('kaspi_qr', 'card') and payment_status = 'completed'
limit 20;

-- 5 атауында 'тур' сөзі бар белсенді турпакеттер (like)
select package_id, package_code, title, sale_price
from tour_packages
where title like '%тур%' and is_active = true;

-- 6 жоспарланған турларды күні бойынша сүзу (between)
select tour_id, package_id, start_date, end_date, available_seats
from tours
where start_date between '2026-06-01' and '2026-08-31'
order by start_date asc;

-- 7 5 жылдан астам тәжірибесі бар белсенді гидтер
select guide_id, full_name, languages, experience_years, daily_rate
from guides
where is_active = true and experience_years >= 5
order by experience_years desc;

-- 8 соңғы тіркелген клиенттер (limit + order by)
select client_id, full_name, email, registered_at
from clients
order by registered_at desc
limit 10;
