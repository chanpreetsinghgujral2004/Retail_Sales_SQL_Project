-- DATA ANALYSIS AND BUSINESS KEY PROBLEMS ANALYSIS

-- (a) Write a SQL query to retrieve all columns for sales made on '2022-11-05'

SELECT *
from retail_sales
where sale_date = '2022-11-05';
-- (b) Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022

SELECT *
FROM retail_sales
WHERE
    category = 'Clothing'
    AND
    quantiy >= 4
    AND
    To_CHAR(sale_date, 'YYYY-MM') = '2022-11';
-- (c) Write a SQL query to calculate the total sales (total_sale) for each category

SELECT category, Sum(total_sale) as net_sale
FROM retail_sales
GROUP BY category;

-- (d) Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category

select round(avg(age), 2) as average_age, category
from retail_sales
where category = 'Beauty'
GROUP BY category;

-- (e) Write a SQL query to find all transactions where the total_sale is greater than 1000

SELECT * FROM retail_sales
WHERE total_sale > 1000;

-- (f) Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category

SELECT category, count(transactions_id) as transac_id, gender FROM retail_sales
GROUP BY
    gender, category
ORDER BY 1;

-- (g) Write a SQL query to calculate the average sale for each month. Find out best selling month in each year

SELECT * 
FROM 
    (SELECT 
    EXTRACT(YEAR FROM sale_date) as year,
    EXTRACT(MONTH FROM sale_date) as month,
    avg(total_sale) as all_sale,
    RANK() OVER(PARTITION BY EXTRACT(YEAR FROM sale_date) ORDER BY avg(total_sale) DESC) as rank
    FROM retail_sales
    GROUP BY 1,2
    ) as t1
WHERE rank = 1;
 
-- (h) Write a SQL query to find the top 5 customers based on the highest total sales

SELECT customer_id, sum(total_sale) as tot_sales
FROM retail_sales
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;

-- (i) Write a SQL query to find the number of unique customers who purchased items from each category

SELECT category, COUNT(DISTINCT(customer_id)) as dist_customers
FROM retail_sales
GROUP BY 1;

-- (j) Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17)

WITH hourly_sale
AS (
    SELECT *,
        CASE 
            WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
            WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
            ELSE 'Evening'
        END as shift
    FROM retail_sales
)
SELECT shift, COUNT(*)
FROM hourly_sale
GROUP BY shift;



-- END OF PROJECT