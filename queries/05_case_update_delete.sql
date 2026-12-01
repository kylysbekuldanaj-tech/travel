-- 1 клиенттерді жалпы шығыны бойынша сегменттеу (vip / regular / starter)
select cl.client_id, cl.full_name, coalesce(sum(b.total_amount), 0) as total_spent,
       case
           when coalesce(sum(b.total_amount), 0) >= 6000 then 'vip client'
           when coalesce(sum(b.total_amount), 0) >= 2500 then 'regular client'
           else 'starter client'
       end as client_segment
from clients cl
left join bookings b on cl.client_id = b.client_id and b.status = 'paid'
group by cl.client_id, cl.full_name
order by total_spent desc;

-- 2 турдың толымдылық статусы мен жүктемесі
select tour_id, total_seats, available_seats,
       case
           when available_seats = 0 then 'sold out'
           when available_seats <= 5 then 'almost full'
           when available_seats <= 15 then 'medium load'
           else 'many seats left'
       end as occupancy_status
from tours;

-- 3 турпакетке бонус/комиссия есептеу
select package_id, title, sale_price,
       case
           when sale_price >= 2500 then round(sale_price * 0.08, 2)
           when sale_price >= 1500 then round(sale_price * 0.05, 2)
           else round(sale_price * 0.03, 2)
       end as manager_bonus
from tour_packages;

-- 4 клиенттердің маусымдық белсенділігі (ай бойынша топтау + маусымдық бағалау)
select extract(month from b.booking_date)::int as month_num,
       count(b.booking_id) as bookings_count,
       sum(b.total_amount) as monthly_revenue,
       case
           when extract(month from b.booking_date) in (6, 7, 8) then 'peak summer season'
           when extract(month from b.booking_date) in (12, 1, 2) then 'winter holiday season'
           else 'shoulder season'
       end as season_label
from bookings b
where b.status <> 'cancelled'
group by extract(month from b.booking_date)
order by month_num;





-- 1 update — мерзімі өткен белсенді емес промокодтарды жаңарту
update discounts
set is_active = false
where valid_to < current_date;

-- 2 update — төлемі толық өткен брондаулардың статусын 'paid' ету
update bookings
set status = 'paid'
where booking_id in (
    select booking_id from payments where payment_status = 'completed'
) and status = 'pending';

-- 3 delete — күші жойылған (cancelled) және төлем жасалмаған қатысушы жазбаларын тазалау
delete from booking_participants
where participant_id in (
    select bp.participant_id
    from booking_participants bp
    join bookings b on bp.booking_id = b.booking_id
    left join payments p on b.booking_id = p.booking_id
    where b.status = 'cancelled' and p.payment_id is null
);

-- 4 alter table (1) — clients кестесіне бонус ұпайлары бағанын қосу
alter table clients
add column loyalty_points int not null default 0 check (loyalty_points >= 0);

-- 5 alter table (2) — hotels кестесіндегі телефон/сайт бағанын кеңейту немесе жаңа баған қосу
alter table hotels
add column has_pool boolean not null default true;

-- 6 drop table — уақытша архив кестесін құрып, тексеріп, өшіру
create table temp_archive_test (
    id int primary key,
    note text
);
drop table if exists temp_archive_test;
