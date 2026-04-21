select hotel_id, count(hotel_id) as total_booking_complete, avg(price) as avg_price
from bookings
where status = 'completed'
group by hotel_id
having count(*) >= 50 and avg(price) > 3000000;