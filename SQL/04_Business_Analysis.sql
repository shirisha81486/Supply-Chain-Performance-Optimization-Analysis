--Q1.Which transportation mode offers the best balance between shipping time and shipping cost?
SELECT 
    "Transportation modes",
    ROUND(AVG("Shipping costs"), 2) AS avg_cost,
    ROUND(AVG("Shipping times"), 2) AS avg_time,
    ROUND(AVG("Shipping costs") * AVG("Shipping times"), 2) AS cost_time_index
FROM supply_chain
GROUP BY "Transportation modes"
ORDER BY cost_time_index ASC;

--Q2.Which shipping carrier has the shortest average shipping time for Road Shipments?
SELECT 
    "Shipping carriers" , 
	round(avg("Shipping times"),2) as Average_shipping_times 
FROM supply_chain
WHERE "Transportation modes" = 'Road'
GROUP BY "Shipping carriers"
ORDER BY Average_shipping_times ASC
LIMIT 1;

--Q3.Which product category exceeded the $170,000 revenue target, ranked from highest to lowest?
SELECT 
    "Product type" AS Product_category, 
    round(sum("Revenue generated"),2) as Total_Revenue
FROM supply_chain 
GROUP BY "Product type"
HAVING sum("Revenue generated") > 170000
ORDER BY Total_Revenue DESC;

--Q4.Which product type generates the highest estimated profit?
SELECT 
    "Product type",
    round(sum("Revenue generated"),2) AS Total_Revenue,
    round(sum(Costs),2) as Total_Costs,
    round(sum("Revenue generated"-Costs),2) AS Estimated_Profit
FROM supply_chain
GROUP BY "Product type"
ORDER BY Estimated_Profit DESC;

--Q5.Which product type has the highest manufacturing lead time?
SELECT
    "Product type",
	round(avg("Manufacturing lead time"),2) as Average_Manufacturing_Lead_time
FROM supply_chain
GROUP BY "Product type"
ORDER BY Average_Manufacturing_Lead_time DESC;


--Q6.Which SKUs generate the highest revenue within each product category?
WITH SKU_ranking AS (
    SELECT 
        SKU,
	"Product type",
	ROUND("Revenue generated",2) AS Revenue_generated,
	rank() OVER(PARTITION BY "Product type" ORDER BY "Revenue generated" DESC) as Revenue_rank
    FROM supply_chain
	)
SELECT * FROM SKU_ranking 
WHERE Revenue_rank = 1;

--Q7.Which product type has the highest average defect rate?
SELECT
    "Product type",
	Round(avg("Defect rates"),2) as Average_defect_rates
FROM supply_chain
GROUP BY "Product type"
ORDER BY avg("Defect rates") DESC;

--Q8.Which suppliers have both above-average defect rates and manufacturing lead times?
WITH Supplier_stats AS(
   SELECT 
       "Supplier name" , 
       round(avg("Defect rates"),2) as average_defect_rate,
	   round(avg("Manufacturing lead time"),2) as average_manufacturing_lead_time
   FROM supply_chain
   GROUP by ("Supplier name")
)
SELECT * from Supplier_stats
WHERE average_defect_rate > (SELECT round(avg("Defect rates"),2) FROM supply_chain) 
      AND average_manufacturing_lead_time > (SELECT round(avg("Manufacturing lead time"),2) FROM supply_chain )
ORDER BY average_defect_rate DESC , average_manufacturing_lead_time DESC;

--Q9.How do average defect rates vary across different product inspection outcomes?
SELECT 
    "Inspection results" , 
    round(avg("Defect rates"),2) as Average_defect_rates, 
    count(*) AS Total_records
FROM supply_chain
GROUP BY "Inspection results"
ORDER BY Average_defect_rates DESC;

--Q10.Which suppliers contribute the most to total procurement orders, and how does their quality performance compare?
WITH 
  top_suppliers AS(
    SELECT "Supplier name" , 
	sum("Order quantities") AS Total_order_quantities,
	round(avg("Defect rates"),2) as Average_defect_rates
    FROM supply_chain
    GROUP BY "Supplier name"
  )
SELECT *,
    round(Total_order_quantities*100.0/sum(Total_order_quantities) OVER(),2) AS Order_share_pct,
    rank() OVER(ORDER BY Total_order_quantities DESC) AS Volume_rank 
FROM top_suppliers
ORDER BY Volume_rank ASC;

--Q11.Which products have high sales but insufficient stock availability?	
WITH 
  product_stats AS(
     SELECT 
	     SKU, 
	     "Product type" , 
         "Number of products sold" as units_sold,
	     "Stock levels" as current_stock, 
	     Availability
     FROM supply_chain
  ),
  benchmarks AS (
     SELECT
	     avg("Number of products sold") as overall_avg_sales ,
	     avg("Stock levels") AS overall_avg_current_stock
	 FROM supply_chain
  )
SELECT 
     SKU,
     "Product type",
     units_sold,
     current_stock,
     Availability,	 
     CASE
	    WHEN current_stock = 0 THEN  '1-Immediate Restock (Out of Stock)'
		WHEN current_stock < (overall_avg_current_stock*0.5) THEN '2(Critically Low Stock)'
		ELSE '3(Below Avg Stock)'
		END AS Replenishment_priority_ranking
FROM product_stats 
CROSS JOIN benchmarks
WHERE units_sold > overall_avg_sales
      AND current_stock < overall_avg_current_stock
ORDER BY units_sold DESC;

--Q12.Which products have the largest gap between order quantities and available stock?
WITH 
  product_summary AS( 
     SELECT 
	     "SKU" , 
		 "Product type" , 
		 ("Order quantities" - "Stock levels") as Stock_order_gap,
		 AVG("Order quantities" - "Stock levels") OVER () AS overall_avg_gap
     FROM supply_chain
  )
SELECT * , 
    CASE 
      WHEN Stock_order_gap > overall_avg_gap THEN 'High'
      WHEN Stock_order_gap <= overall_avg_gap and stock_order_gap >0 THEN 'Moderate'
      ELSE 'No immediate gap'
    END AS Risk_Level
FROM product_summary
ORDER BY Stock_order_gap DESC;

--Q13.Which transportation routes have above-average shipping costs?
SELECT 
	Routes , 
    round(avg("Shipping costs"),2) AS average_shipping_cost
FROM supply_chain
GROUP BY Routes
HAVING average_shipping_cost > (SELECT avg("Shipping costs") FROM supply_chain)
ORDER BY average_shipping_cost DESC;

--Q14.Which product categories have high production volumes but elevated defect rates?
WITH production_stats AS (
    SELECT 
        "Product type", 
        SUM("Production volumes") AS Total_production_volumes, 
        AVG("Defect rates") AS Average_defect_rate
    FROM supply_chain
    GROUP BY "Product type"
),
benchmark AS (
    SELECT 
        AVG(Total_production_volumes) AS overall_average_production_volume,
        (SELECT AVG("Defect rates") FROM supply_chain) AS overall_avg_defect_rate
    FROM production_stats
)  
SELECT 
    "Product type",
    Total_production_volumes,
    ROUND(Average_defect_rate, 2) AS Average_defect_rate
FROM production_stats
CROSS JOIN benchmark
WHERE Total_production_volumes > overall_average_production_volume 
  AND Average_defect_rate > overall_avg_defect_rate
ORDER BY Total_production_volumes DESC;