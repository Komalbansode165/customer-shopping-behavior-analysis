--total revenue genrated by male vs female customers
select gender,SUM(purchase_amount) as revenue
from customer
group by gender;

--customer used a discount but still spent more than the average
select customer_id,purchase_amount
from customer
where discount_applied='Yes' and purchase_amount>=
(select AVG(purchase_amount)
from customer
);

--the top 5 products with the highest average review rating
select item_purchased,ROUND(AVG(review_rating::numeric),2)as "average product rating"
from customer
group by item_purchased
order by AVG(review_rating) desc
limit 5

--compare average purchase amounts between standard and express shipping
select shipping_type,ROUND(AVG(purchase_amount),2)
from customer
where shipping_type in('Standard','Express')
group by shipping_type

--which 5 products have the highest percentage of purchase with discount applied ?
select item_purchased,
ROUND(100*SUM(CASE WHEN discount_applied='Yes' THEN 1 ELSE 0 END)/COUNT(*),2)as discount_rate
from customer
group by item_purchased
order by discount_rate
limit 5

--Do subscribed customers spend more? Compare average spend and total revenue between subscribers and non-subscribers
select subscription_status,
COUNT(customer_id)as total_customers,
ROUND(AVG(purchase_amount),2)as avg_spend,
ROUND(SUM(purchase_amount),2)as total_revenue
from customer
group by subscription_status
order by total_revenue,avg_spend desc;

--top 3 products most purchased products in each category
with item_counts as(
select category, item_purchased,
COUNT(customer_id)as total_order,
ROW_NUMBER()OVER(partition by category order by count(customer_id)desc)as item_rank
from customer
group by category,item_purchased
)

select item_rank,category,item_purchased,total_order
from item_counts
where item_rank<=3

--segment customers into new, returning, loyal based on their total number of previous purchases, and show the count of each segment
with customer_type as(
select customer_id,previous_purchases,
CASE
	WHEN previous_purchases=1 THEN 'New'
	WHEN previous_purchases BETWEEN 2 AND 10 THEN 'Returning'
	ELSE 'Loyal'
	END AS customer_segment
from customer
)
select customer_segment ,COUNT(*) as "number of customer"
from customer_type
group by customer_segment