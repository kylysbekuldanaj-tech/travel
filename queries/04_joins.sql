-- 1 inner join (3+ кесте) — брондау, клиент, тур және бағыт
select b.booking_code, cl.full_name as client_name, d.city_name, c.country_name, b.total_amount
from bookings b
inner join clients cl on b.client_id = cl.client_id
inner join tours t on b.tour_id = t.tour_id
inner join tour_packages tp on t.package_id = tp.package_id
inner join destinations d on tp.destination_id = d.destination_id
inner join countries c on d.country_id = c.country_id;

-- 2 left join — барлық клиенттер және олардың брондау саны (брондауы жоқтары да көрінеді)
select cl.client_id, cl.full_name, count(b.booking_id) as bookings_count
from clients cl
left join bookings b on cl.client_id = b.client_id
group by cl.client_id, cl.full_name
order by bookings_count asc;

-- 3 right join — барлық жеңілдіктер және олардың қолданылу саны
select d.promo_code, d.discount_percent, count(b.booking_id) as used_count
from bookings b
right join discounts d on b.discount_id = d.discount_id
group by d.promo_code, d.discount_percent
order by used_count desc;

-- 4 full outer join (union арқылы) — гидтер мен турлардың толық сәйкестігі
select g.full_name as guide_name, t.tour_id, t.start_date
from guides g
left join tours t on g.guide_id = t.guide_id
union
select g.full_name as guide_name, t.tour_id, t.start_date
from guides g
right join tours t on g.guide_id = t.guide_id;

-- 6 турлар, қонақүйлер және әуе рейстерін біріктіру
select t.tour_id, tp.title, h.hotel_name, f.flight_number, f.airline_name, t.start_date
from tours t
join tour_packages tp on t.package_id = tp.package_id
left join hotels h on tp.hotel_id = h.hotel_id
left join flights f on tp.flight_id = f.flight_id;

-- 7 брондаулар, қатысушылар және сақтандыру мәртебесі
select b.booking_code, bp.full_name as participant_name, ins.policy_number, ins.insurance_type, ins.visa_status
from bookings b
join booking_participants bp on b.booking_id = bp.booking_id
left join insurance ins on b.booking_id = ins.booking_id;
