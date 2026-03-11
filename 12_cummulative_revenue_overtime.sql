--analyze the cummulative(showing daily revenue by changing )
--revenue generated over time 

select date,
sum(revenue) over (order by date)as cummulative
from 
(select orders.date,
sum(orders_details.quantity*pizzas.price) as revenue
from orders_details join pizzas
on orders_details.pizza_id=pizzas.pizza_id
join orders
on orders.order_id = orders_details.order_id
group by orders.date) AS sales;