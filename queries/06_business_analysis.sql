-- 1 елдер бойынша брондау саны мен түсім (where + group by + having)
select c.country_name, count(b.booking_id) as bookings_count, sum(b.total_amount) as total_sales
from countries c
join destinations d on c.country_id = d.country_id
join tour_packages tp on d.destination_id = tp.destination_id
join tours t on tp.package_id = t.package_id
join bookings b on t.tour_id = b.tour_id
where b.status <> 'cancelled'
group by c.country_name
having count(b.booking_id) >= 10
order by total_sales desc;

-- 2 бағыттар бойынша сұраныс (where + group by + having)
select d.city_name, count(b.booking_id) as total_bookings, sum(b.participants_count) as tourists_count
from destinations d
join tour_packages tp on d.destination_id = tp.destination_id
join tours t on tp.package_id = t.package_id
join bookings b on t.tour_id = b.tour_id
where b.total_amount > 500
group by d.city_name
having sum(b.participants_count) >= 15
order by tourists_count desc;

-- 3 клиенттердің сатып алу белсенділігі (where + group by + having)
select cl.client_id, cl.full_name, count(b.booking_id) as orders_cnt, sum(b.total_amount) as spent_sum
from clients cl
join bookings b on cl.client_id = b.client_id
where b.status = 'paid'
group by cl.client_id, cl.full_name
having sum(b.total_amount) >= 4000
order by spent_sum desc;

--4 төлем әдістері бойынша жиынтық (where + group by + having)
select payment_method, count(*) as tx_count, sum(amount) as total_amount
from payments
where payment_status = 'completed'
group by payment_method
having count(*) >= 20
order by total_amount desc;

-- 5маусымдар бойынша турлар саны және брондау көлемі (where + group by + having)
select d.season_peak, count(distinct t.tour_id) as tours_cnt, sum(b.total_amount) as season_revenue
from destinations d
join tour_packages tp on d.destination_id = tp.destination_id
join tours t on tp.package_id = t.package_id
left join bookings b on t.tour_id = b.tour_id and b.status = 'paid'
where d.season_peak is not null
group by d.season_peak
having sum(b.total_amount) > 10000
order by season_revenue desc;

-- 5 14-кейс есебі — турпакеттердің рентабельділігі (маржа және пайда)
select tp.package_code, tp.title, tp.base_cost, tp.sale_price,
       (tp.sale_price - tp.base_cost) as unit_profit,
       round(((tp.sale_price - tp.base_cost) / nullif(tp.base_cost, 0)) * 100, 2) as profitability_pct
from tour_packages tp
order by profitability_pct desc;

-- 8ең сұранысқа ие елдер мен бағыттар рейтингі
select c.country_name, d.city_name, count(b.booking_id) as total_orders, coalesce(sum(b.total_amount), 0) as revenue
from countries c
join destinations d on c.country_id = d.country_id
left join tour_packages tp on d.destination_id = tp.destination_id
left join tours t on tp.package_id = t.package_id
left join bookings b on t.tour_id = b.tour_id and b.status <> 'cancelled'
group by c.country_name, d.city_name
order by total_orders desc, revenue desc;
