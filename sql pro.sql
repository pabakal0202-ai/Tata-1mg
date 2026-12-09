use tata1mg_db;

select * from orders;

select count(order_id) total_orders from orders
where year (order_datetime) = 2026 and month(order_datetime) = 10;

select count(order_id) delivered_orders from orders 
where order_status = "delivered" and year (order_datetime) = 2026 and month(order_datetime) = 10;

select sum(order_value) revenue from orders 
where order_status = "delivered" and year (order_datetime) = 2026 and month(order_datetime) = 10;

select round(sum(order_value)/count(order_id),2) aov from orders
where year (order_datetime) = 2026 and month(order_datetime) = 10;

select * from customers;
select * from cities;
select * from orders;

select cities.city_name,
count(orders.order_id) total_orders,
concat(round((count(orders.order_id) / (select count(order_id) from orders))*100,2), "%") percent_of_total
from cities join customers
on cities.city_id = customers.city_id
join orders
on customers.customer_id = orders.customer_id
group by cities.city_name
order by total_orders desc limit 10;

with cte1 as (select cities.city_name, timestampdiff(minute, orders.order_datetime, orders.delivered_datetime) minutes_taken
from cities join customers
using(city_id)
join orders
using(customer_id)
where orders.delivery_type = "express")

select city_name, 
count(minutes_taken) express_orders,
round((sum(minutes_taken > 60) /count(minutes_taken)) * 100,2) percent_of_late_express_orders
from cte1
group by city_name
order by percent_of_late_express_orders desc;

with cte1 as (select cities.region,
orders.order_datetime,
order_items.quantity*order_items.unit_price as sales
from cities join customers
using (city_id)
join orders
using (customer_id)
join order_items
using (order_id)
join products
using (product_id)
where products.category = "fever & cold"
and order_items.item_status = "fulfilled"),

cte2025 as (select region , sum(sales) sales_25
from cte1
where order_datetime  >=  "2025-09-01" and order_datetime <= "2025-10-31"
group by region),

cte2026 as (select region , sum(sales) sales_26
from cte1
where order_datetime  >=  "2026-09-01" and order_datetime <= "2026-10-31"
group by region)

select cte2025.region, cte2025.sales_25, cte2026.sales_26,
round(((cte2026.sales_26-cte2025.sales_25)/cte2025.sales_25)*100,2) yoy
from cte2025 join cte2026
using(region)
order by yoy desc;	
