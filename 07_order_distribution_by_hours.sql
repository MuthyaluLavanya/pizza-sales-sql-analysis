--determine the distribution of orders  by hour of the day

select DATEPART(hour,time) as hour,
count(order_id) as order_count
from orders as order_hour
group by DATEPART(hour,time);

