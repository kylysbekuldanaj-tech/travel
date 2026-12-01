-- 1жалпы төленген түсім (sum) және сәтті төлемдер саны (count)
select count(*) as total_completed_payments, sum(amount) as total_revenue
from payments
where payment_status = 'completed';

-- 2 қонақүйлердің орташа, ең арзан және ең қымбат тәуліктік бағасы
select avg(price_per_night) as avg_night_price, min(price_per_night) as min_night_price, max(price_per_night) as max_night_price
from hotels;

-- 3 турпакеттердің орташа сату бағасы мен өзіндік құны
select avg(base_cost) as avg_base_cost, avg(sale_price) as avg_sale_price, count(*) as total_packages
from tour_packages;

-- 4 пікірлер бойынша орташа рейтинг және бағалау саны
select count(*) as reviews_count, round(avg(rating)::numeric, 2) as avg_rating, max(rating) as max_rating
from reviews;

-- 5 әуе билеттерінің баға статистикасы
select min(ticket_price) as cheapest_flight, max(ticket_price) as priciest_flight, round(avg(ticket_price)::numeric, 2) as avg_flight_price
from flights;
