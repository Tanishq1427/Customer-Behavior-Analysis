use firstproject;

select * 
from customer_shopping 
limit 5;

-- BASIC BUSINESS METRICS

-- Total Customers
select 
    count(distinct customer_id) as total_customers
from customer_shopping;

-- Total Revenue
select 
    round(sum(purchase_amount), 2) as total_revenue
from customer_shopping;

-- Average Purchase Amount
select 
    round(avg(purchase_amount), 2) as average_purchase_amount
from customer_shopping;

-- SECTION 1 — REVENUE & SALES PERFORMANCE

-- 1. Which product categories drive the most sales and revenue?

select 
    category,
    count(*) as total_transactions,
    round(avg(purchase_amount), 2) as avg_purchase_amount,
    round(sum(purchase_amount), 2) as total_revenue
from customer_shopping
group by category
order by total_revenue desc;

-- Insight
-- Clothing is the top-performing product category, generating the highest transaction volume and total revenue.
-- Accessories also contribute significantly to overall sales performance.
-- Although Footwear records the highest average purchase amount, its lower transaction volume reduces its total revenue contribution.
-- Outerwear is the lowest-performing category in terms of both sales volume and revenue generation.


-- 2. Which seasons generate the highest sales?

select 
    season,
    count(*) as total_transactions,
    round(sum(purchase_amount), 2) as total_revenue
from customer_shopping
group by season
order by total_revenue desc;

-- Insight
-- Fall generates the highest total revenue, indicating stronger customer spending during this season.
-- Spring records the highest shopping activity based on total transactions.
-- Winter also performs consistently well, while Summer contributes the lowest sales and revenue.


-- 3. Which locations contribute the highest revenue?

select 
    location,
    count(*) as total_transactions,
    round(sum(purchase_amount), 2) as total_revenue
from customer_shopping
group by location
order by total_revenue desc
limit 10;

-- Insight
-- Montana is the highest revenue-generating location, supported by strong transaction activity.
-- California, Illinois, and Idaho also demonstrate strong and stable sales performance.
-- Nevada and Alabama contribute comparatively lower revenue among the top-performing locations.

-- SECTION 2 — CUSTOMER SEGMENTATION & BEHAVIOR

-- 4. Which customer segments generate the highest revenue?

select 
    customer_segment,
    count(*) as total_transactions,
    round(avg(purchase_amount), 2) as avg_purchase_amount,
    round(sum(purchase_amount), 2) as total_revenue
from customer_shopping
group by customer_segment
order by total_revenue desc;

-- Insight
-- Loyal customers are the most valuable customer segment, contributing the highest transaction volume and total revenue.
-- Returning customers also contribute significantly to business sales.
-- Although New customers show a slightly higher average purchase amount, their lower transaction activity limits total revenue contribution.


-- 5. Does subscription membership increase customer spending?

select 
    subscription_status,
    count(*) as total_transactions,
    round(avg(purchase_amount), 2) as avg_purchase_amount,
    round(sum(purchase_amount), 2) as total_revenue
from customer_shopping
group by subscription_status
order by total_revenue desc;

-- Insight
-- Subscription membership does not significantly increase customer spending.
-- Average purchase amount remains nearly the same for subscribed and non-subscribed customers.
-- Non-subscribed customers contribute higher total revenue mainly because of higher transaction volume.


-- 6. Are repeat customers spending more than new customers?

select 
    customer_segment,
    count(*) as total_transactions,
    round(avg(previous_purchases), 2) as avg_previous_purchases,
    round(avg(purchase_frequency), 2) as avg_purchase_frequency_days,
    round(avg(purchase_amount), 2) as avg_purchase_amount,
    round(sum(purchase_amount), 2) as total_revenue
from customer_shopping
where customer_segment IN ('Returning', 'New')
group by customer_segment
order by total_revenue desc;

-- Insight
-- Returning customers generate significantly higher revenue mainly because they purchase more frequently.
-- New customers have a slightly higher average purchase amount per transaction.
-- However, repeat customers contribute greater long-term business value due to higher purchasing activity and customer retention.

-- SECTION 3 — DEMOGRAPHIC ANALYSIS

-- 7. Which age group spends the most?

select 
    age_group,
    count(*) as total_transactions,
    round(avg(purchase_amount), 2) as avg_purchase_amount,
    round(sum(purchase_amount), 2) as total_revenue
from customer_shopping
group by age_group
order by total_revenue desc;

-- Insight
-- Senior customers are the highest revenue-generating age group.
-- Their higher total revenue is primarily driven by significantly higher transaction activity.
-- Average purchase amount remains relatively similar across all age groups.


-- 8. Which gender purchases more frequently?

select
    gender,
    count(distinct customer_id) as total_customers,
    count(*) as total_transactions,
    round(avg(purchase_amount), 2) as avg_purchase_amount,
    round(sum(purchase_amount), 2) as total_revenue
from customer_shopping
group by gender
order by total_revenue desc;

-- Insight
-- Male customers contribute higher total revenue and transaction volume mainly because the dataset contains a larger number of male customers.
-- Female customers demonstrate a slightly higher average purchase amount per transaction.
-- Customer count appears to influence total revenue more strongly than spending per transaction.

-- SECTION 4 — TRANSACTION & PAYMENT ANALYSIS

-- 9. Which payment method is most preferred?

select 
    payment_method,
    count(*) as total_transactions,
    round(avg(purchase_amount), 2) as avg_purchase_amount,
    round(sum(purchase_amount), 2) as total_revenue
from customer_shopping
group by payment_method
order by total_revenue desc;

-- Insight
-- Credit Card is the most preferred payment method, generating the highest transaction volume and total revenue.
-- PayPal and Cash also perform strongly with very similar transaction counts and revenue contribution.
-- Average purchase amount remains relatively consistent across all payment methods.

-- SECTION 5 — ADVANCED BUSINESS ANALYSIS

-- 10. What factors most influence purchase amount?

select
    age_group,
    gender,
    customer_segment,
    subscription_status,
    payment_method,
    round(avg(purchase_amount), 2) as avg_purchase_amount
from customer_shopping
group by
    age_group,
    gender,
    customer_segment,
    subscription_status,
    payment_method
order by avg_purchase_amount desc
limit 15;

-- Insight
-- The analysis shows that purchase amount is not heavily influenced by a single factor.
-- Average purchase values remain relatively similar across demographic and behavioral groups.
-- Customer segment, age group, and payment method show only minor variations in average purchase amount.
-- Overall, customer volume and transaction activity contribute more to total revenue than differences in individual purchase amounts.

-- FINAL BUSINESS RECOMMENDATIONS

-- 1. Focus marketing campaigns on Clothing and Accessories categories.
-- 2. Target Senior customers with loyalty and retention programs.
-- 3. Improve customer retention strategies to convert New customers into Returning customers.
-- 4. Promote high-performing payment methods for smoother customer transactions.
-- 5. Increase Summer sales using seasonal discounts and promotional campaigns.