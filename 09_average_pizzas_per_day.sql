--group the orders by date and calculate the average 
--number of pizzas orderd per day

select avg(quantity) as average from 
(select orders.date,sum(orders_details.quantity) as quantity
from orders join orders_details
on orders.order_id = orders_details.order_id
group by orders.date) as order_quantity;

