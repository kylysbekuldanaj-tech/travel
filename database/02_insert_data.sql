-- 0. барлық кестелерді тазалап, id санағышын 1-ден бастау
truncate table
    reviews, payments, insurance, booking_participants, bookings,
    tours, tour_packages, guides, transport, flights, hotels,
    destinations, countries, clients, discounts
restart identity cascade;

-- 1. елдер (12 жазба)
insert into countries (country_name, iso_code, visa_required) values
('turkey', 'tur', false),
('united arab emirates', 'are', false),
('thailand', 'tha', false),
('france', 'fra', true),
('italy', 'ita', true),
('spain', 'esp', true),
('japan', 'jpn', true),
('egypt', 'egy', false),
('georgia', 'geo', false),
('maldives', 'mdv', false),
('germany', 'deu', true),
('south korea', 'kor', false);

-- 2. бағыттар (15 жазба)
insert into destinations (country_id, city_name, season_peak, description, image_url) values
(1, 'antalya', 'summer', 'жағажай демалысы және all inclusive курорттары', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb'),
(1, 'istanbul', 'spring', 'тарихи ескерткіштер, босфор және шопинг', 'https://images.unsplash.com/photo-1524231757912-21f4fe3a7200'),
(2, 'dubai', 'winter', 'заманауи мегаполис, шөл сафариі және люкс қонақүйлер', 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c'),
(3, 'phuket', 'winter', 'тропикалық аралдар мен ақ құмды жағажайлар', 'https://images.unsplash.com/photo-1589394815804-964ed0be2eb5'),
(4, 'paris', 'spring', 'эйфель мұнарасы, лувр және романтикалық саяхат', 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34'),
(5, 'rome', 'autumn', 'коллизей, ватикан және италиялық асхана', 'https://images.unsplash.com/photo-1552832230-c0197dd311b5'),
(6, 'barcelona', 'summer', 'гауди архитектурасы және жерорта теңізі', 'https://images.unsplash.com/photo-1583422409516-2895a77efded'),
(7, 'tokyo', 'spring', 'технологиялар, дәстүрлі ғибадатханалар және гастрономия', 'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf'),
(8, 'sharm el-sheikh', 'autumn', 'қызыл теңіз, дайвинг және маржан рифтері', 'https://images.unsplash.com/photo-1539768942893-daf530a48376'),
(9, 'tbilisi', 'autumn', 'кавказ таулары, қонақжайлылық және табиғат', 'https://images.unsplash.com/photo-1565008576549-57569a49371d'),
(10, 'male', 'winter', 'су үстіндегі виллалар және тынық мұхит', 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8'),
(11, 'munich', 'autumn', 'бавария мәдениеті, замоктар және альпі маңы', 'https://images.unsplash.com/photo-1595867818082-083862f3d630'),
(12, 'seoul', 'autumn', 'k-culture, сарайлар және заманауи қала', 'https://images.unsplash.com/photo-1538485399081-7191377e8241'),
(2, 'abu dhabi', 'winter', 'мәдени орталықтар мен жағажай демалысы', 'https://images.unsplash.com/photo-1512632578888-169bbbc64f33'),
(5, 'venice', 'spring', 'каналдар қаласы және тарихи орталық', 'https://images.unsplash.com/photo-1514890547357-a9ee288728e0');

-- 3. қонақүйлер (15 жазба)
insert into hotels (destination_id, hotel_name, star_rating, price_per_night, address) values
(1, 'lara beach resort', 5, 145.00, 'lara cad. no:12, antalya'),
(2, 'bosphorus palace hotel', 5, 160.00, 'besiktas cad. no:45, istanbul'),
(3, 'marina sky tower', 5, 220.00, 'dubai marina walk, dubai'),
(4, 'patong bay paradise', 4, 95.00, 'patong beach rd, phuket'),
(5, 'lumiere opera hotel', 4, 185.00, 'rue saint-honore 88, paris'),
(6, 'colosseum grand suites', 4, 150.00, 'via cavour 104, rome'),
(7, 'sagrada vista hotel', 4, 140.00, 'carrer de mallorca 210, barcelona'),
(8, 'shinjuku zen hotel', 4, 175.00, 'shinjuku-ku 3-14, tokyo'),
(9, 'red sea coral bay', 5, 110.00, 'nabq bay, sharm el-sheikh'),
(10, 'old tbilisi boutique', 4, 75.00, 'leselidze st 19, tbilisi'),
(11, 'ocean lagoon villas', 5, 420.00, 'north male atoll, male'),
(12, 'bavaria royal inn', 4, 135.00, 'karlsplatz 7, munich'),
(13, 'myeongdong central hotel', 4, 130.00, 'jung-gu 52, seoul'),
(14, 'corniche pearl hotel', 5, 195.00, 'corniche rd, abu dhabi'),
(15, 'grand canal residence', 4, 170.00, 'san marco 412, venice');

-- 4. әуе рейстері (12 жазба)
insert into flights (flight_number, airline_name, departure_destination_id, arrival_destination_id, departure_time, arrival_time, ticket_price) values
('kc901', 'air astana', 2, 1, '2026-06-10 08:00:00', '2026-06-10 11:30:00', 260.00),
('tk351', 'turkish airlines', 2, 3, '2026-05-15 10:15:00', '2026-05-15 14:00:00', 290.00),
('ek102', 'emirates', 2, 4, '2026-12-05 14:30:00', '2026-12-05 19:15:00', 410.00),
('tg650', 'thai airways', 3, 4, '2026-12-20 22:00:00', '2026-12-21 08:30:00', 540.00),
('af1104', 'air france', 2, 5, '2026-04-18 09:00:00', '2026-04-18 13:10:00', 460.00),
('az402', 'ita airways', 5, 6, '2026-09-12 11:20:00', '2026-09-12 13:30:00', 390.00),
('vy8352', 'vueling', 5, 7, '2026-07-04 07:45:00', '2026-07-04 10:50:00', 370.00),
('jl040', 'japan airlines', 3, 8, '2026-04-10 01:00:00', '2026-04-10 13:45:00', 680.00),
('ms762', 'egyptair', 2, 9, '2026-10-08 06:30:00', '2026-10-08 10:40:00', 330.00),
('kc241', 'air astana', 2, 10, '2026-09-25 12:00:00', '2026-09-25 15:10:00', 210.00),
('qr864', 'qatar airways', 3, 11, '2026-12-15 03:20:00', '2026-12-15 14:50:00', 790.00),
('lh1655', 'lufthansa', 5, 12, '2026-10-02 15:10:00', '2026-10-02 17:45:00', 350.00);

-- 5. көлік / трансфер (12 жазба)
insert into transport (destination_id, transport_type, provider_name, capacity, daily_cost) values
(1, 'transfer', 'antalya vip shuttle', 16, 85.00),
(2, 'bus', 'istanbul city tours', 40, 140.00),
(3, 'transfer', 'dubai luxury rides', 8, 120.00),
(4, 'yacht', 'andaman sea cruisers', 24, 310.00),
(5, 'bus', 'paris panorama coach', 35, 165.00),
(6, 'transfer', 'roma express vans', 12, 95.00),
(7, 'bus', 'catalonia travel fleet', 30, 130.00),
(8, 'train', 'shinkansen group pass', 50, 220.00),
(9, 'transfer', 'sinai desert transport', 20, 75.00),
(10, 'bus', 'caucasus mountain transit', 28, 90.00),
(11, 'yacht', 'atoll speedboat service', 14, 260.00),
(12, 'bus', 'bavaria tour coaches', 32, 125.00);

-- 6. гидтер (12 жазба)
insert into guides (full_name, phone, email, languages, experience_years, daily_rate, is_active) values
('айдар сәдуақасов', '+77011110001', 'aidar.guide@travel.kz', 'kazakh, russian, english', 7, 110.00, true),
('мадина төлеуова', '+77011110002', 'madina.guide@travel.kz', 'kazakh, english, french', 5, 120.00, true),
('ерлан қасымов', '+77011110003', 'erlan.guide@travel.kz', 'russian, turkish, english', 8, 105.00, true),
('асел нұрғалиева', '+77011110004', 'asel.guide@travel.kz', 'kazakh, english, italian', 4, 115.00, true),
('данияр омаров', '+77011110005', 'daniyar.guide@travel.kz', 'russian, english, japanese', 6, 140.00, true),
('зарина ахметова', '+77011110006', 'zarina.guide@travel.kz', 'kazakh, russian, spanish', 3, 95.00, true),
('руслан ілиясов', '+77011110007', 'ruslan.guide@travel.kz', 'russian, arabic, english', 6, 100.00, true),
('қарлығаш баймұханова', '+77011110008', 'karlygash.guide@travel.kz', 'kazakh, english, korean', 5, 125.00, true),
('миржан серікұлы', '+77011110009', 'mirzhan.guide@travel.kz', 'kazakh, russian, german', 4, 110.00, true),
('аида жүнісова', '+77011110010', 'aida.guide@travel.kz', 'kazakh, russian, georgian', 9, 90.00, true),
('темірлан уәлиев', '+77011110011', 'temirlan.guide@travel.kz', 'english, russian', 2, 85.00, false),
('назым мұратқызы', '+77011110012', 'nazym.guide@travel.kz', 'kazakh, english, spanish', 5, 115.00, true);

-- 7. турпакеттер (12 жазба)
insert into tour_packages (package_code, title, destination_id, hotel_id, flight_id, transport_id, duration_days, base_cost, sale_price, is_active) values
('pkg-01', 'анталия күн шуағы 7 күн', 1, 1, 1, 1, 7, 850.00, 1240.00, true),
('pkg-02', 'ыстамбұл тарихы 5 күн', 2, 2, 2, 2, 5, 720.00, 1050.00, true),
('pkg-03', 'дубай люкс демалыс 6 күн', 3, 3, 3, 3, 6, 1350.00, 1920.00, true),
('pkg-04', 'пхукет тропиктері 9 күн', 4, 4, 4, 4, 9, 1480.00, 2150.00, true),
('pkg-05', 'париж көктемгі тур 6 күн', 5, 5, 5, 5, 6, 1290.00, 1850.00, true),
('pkg-06', 'рим және антикалық мұра 7 күн', 6, 6, 6, 6, 7, 1180.00, 1690.00, true),
('pkg-07', 'барселона теңіз бризі 7 күн', 7, 7, 7, 7, 7, 1120.00, 1590.00, true),
('pkg-08', 'токио сакура экспедициясы 8 күн', 8, 8, 8, 8, 8, 1890.00, 2680.00, true),
('pkg-09', 'шарм-эль-шейх дайвинг 7 күн', 9, 9, 9, 9, 7, 780.00, 1130.00, true),
('pkg-10', 'тбилиси кавказ сапары 5 күн', 10, 10, 10, 10, 5, 540.00, 820.00, true),
('pkg-11', 'мальдив виллалары 7 күн', 11, 11, 11, 11, 7, 2950.00, 4150.00, true),
('pkg-12', 'мюнхен альпі тур 6 күн', 12, 12, 12, 12, 6, 1040.00, 1490.00, true);

-- 8. жеңілдіктер (10 жазба)
insert into discounts (promo_code, description, discount_percent, valid_from, valid_to, is_active) values
('spring26', 'көктемгі ерте брондау жеңілдігі', 10.00, '2026-02-01', '2026-05-31', true),
('summer26', 'жазғы отбасылық турларға', 12.00, '2026-05-01', '2026-08-31', true),
('autumn26', 'күзгі саяхат промокоды', 8.00, '2026-08-15', '2026-11-30', true),
('winter26', 'қысқы мерекелік жеңілдік', 15.00, '2026-11-01', '2027-02-28', true),
('vip15', 'тұрақты клиенттерге vip код', 15.00, '2026-01-01', '2026-12-31', true),
('honeymoon10', 'бал айы саяхаттарына', 10.00, '2026-01-01', '2026-12-31', true),
('group5', 'топтық өтінімдерге 5%', 5.00, '2026-01-01', '2026-12-31', true),
('asia10', 'азия бағыттарына арнайы код', 10.00, '2026-03-01', '2026-12-31', true),
('europe12', 'еуропа турларына 12%', 12.00, '2026-03-01', '2026-11-30', true),
('newyear20', 'жаңа жылдық супер ұсыныс', 20.00, '2026-11-20', '2027-01-10', true);

-- 9. клиенттер (150 жазба)
insert into clients (full_name, email, phone, passport_number, birth_date, registered_at)
select
    'клиент_' || i,
    'client' || i || '@mail.kz',
    '+7707' || lpad(i::text, 7, '0'),
    'kz' || lpad((1000000 + i)::text, 7, '0'),
    date '1975-01-01' + ((i * 97) % 11000),
    timestamp '2026-01-05 10:00:00' + ((i * 2) || ' days')::interval
from generate_series(1, 150) as g(i);

-- 10. нақты шығатын турлар (360 жазба)
insert into tours (package_id, guide_id, start_date, end_date, total_seats, available_seats, status)
select
    ((i - 1) % 12) + 1,
    ((i - 1) % 12) + 1,
    date '2026-02-01' + ((i * 3) % 300),
    date '2026-02-01' + ((i * 3) % 300) + (((i - 1) % 12) + 5),
    30,
    (i * 7) % 25,
    case
        when i % 15 = 0 then 'cancelled'
        when (date '2026-02-01' + ((i * 3) % 300)) < current_date then 'completed'
        else 'planned'
    end
from generate_series(1, 360) as g(i);

-- 11. брондаулар (600 жазба)
insert into bookings (booking_code, client_id, tour_id, discount_id, booking_date, participants_count, total_amount, status)
select
    'bk-2026-' || lpad(i::text, 5, '0'),
    ((i - 1) % 150) + 1,
    ((i - 1) % 360) + 1,
    case when i % 3 = 0 then ((i - 1) % 10) + 1 else null end,
    timestamp '2026-02-01 09:00:00' + ((i * 12) || ' hours')::interval,
    ((i - 1) % 3) + 1,
    round((((((i - 1) % 3) + 1) * (1000 + (i % 15) * 180)) * case when i % 3 = 0 then 0.90 else 1.00 end)::numeric, 2),
    case
        when i % 12 = 0 then 'cancelled'
        when i % 5 = 0 then 'pending'
        else 'paid'
    end
from generate_series(1, 600) as g(i);

-- 12. брондау қатысушылары (900 жазба)
insert into booking_participants (booking_id, full_name, passport_number, birth_date, seat_number)
select
    ((i - 1) % 600) + 1,
    'жолаушы_' || i,
    'ps' || lpad((2000000 + i)::text, 7, '0'),
    date '1980-01-01' + ((i * 53) % 12000),
    's-' || ((i % 30) + 1)
from generate_series(1, 900) as g(i);

-- 13. сақтандыру полистері (150 жазба)
insert into insurance (booking_id, participant_id, policy_number, insurance_type, provider_name, coverage_amount, policy_cost, visa_status, issued_at)
select
    i,
    i,
    'ins-2026-' || lpad(i::text, 5, '0'),
    case when i % 2 = 0 then 'visa' else 'medical' end,
    case when i % 3 = 0 then 'nomad insurance' else 'eurasia travel care' end,
    30000.00,
    case when i % 2 = 0 then 45.00 else 25.00 end,
    case
        when i % 2 = 0 and i % 7 = 0 then 'pending'
        when i % 2 = 0 then 'approved'
        else 'not_required'
    end,
    date '2026-02-01' + ((i * 2) % 280)
from generate_series(1, 150) as g(i);

-- 14. төлемдер (520 жазба)
insert into payments (booking_id, payment_date, amount, payment_method, payment_status)
select
    i,
    timestamp '2026-02-01 11:00:00' + ((i * 12) || ' hours')::interval,
    (select total_amount from bookings b where b.booking_id = i),
    case (i % 4)
        when 0 then 'kaspi_qr'
        when 1 then 'card'
        when 2 then 'bank_transfer'
        else 'cash'
    end,
    case when i % 12 = 0 then 'refunded' else 'completed' end
from generate_series(1, 520) as g(i);

-- 15. пікірлер (120 жазба)
insert into reviews (client_id, tour_id, rating, comment, created_at)
select
    ((i - 1) % 150) + 1,
    ((i - 1) % 360) + 1,
    ((i - 1) % 5) + 1,
    'сапар ұнады, қызмет көрсету деңгейі жақсы #' || i,
    timestamp '2026-03-01 14:00:00' + ((i * 2) || ' days')::interval
from generate_series(1, 120) as g(i)
on conflict (client_id, tour_id) do nothing;

-- тексеру: барлық 15 кестедегі жолдар саны
select
    (select count(*) from countries) as countries,
    (select count(*) from destinations) as destinations,
    (select count(*) from hotels) as hotels,
    (select count(*) from flights) as flights,
    (select count(*) from transport) as transport,
    (select count(*) from guides) as guides,
    (select count(*) from tour_packages) as packages,
    (select count(*) from tours) as tours,
    (select count(*) from clients) as clients,
    (select count(*) from discounts) as discounts,
    (select count(*) from bookings) as bookings,
    (select count(*) from booking_participants) as participants,
    (select count(*) from insurance) as insurance,
    (select count(*) from payments) as payments,
    (select count(*) from reviews) as reviews;







	select * from countries
    select * from destinations
    select * from hotels
    select *from flights
    select * from transport
    select * from guides
    select * from tour_packages
    select * from tours
    select *from clients
    select *from discounts
    select *from bookings
    select *from booking_participants
   select * from insurance
    select * from payments
    select * from reviews