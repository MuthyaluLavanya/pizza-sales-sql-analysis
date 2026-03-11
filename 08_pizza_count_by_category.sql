--join relevant tables to find the category_wise distribution of pizzas

select category,count(name) from pizza_types
group by category;