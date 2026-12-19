-- To check for missing values
SELECT
    COUNT(*) AS Total_Records,
    COUNT("Product type") AS Product_type_filled,
    COUNT(SKU) AS SKU_filled,
    COUNT(Price) AS Price_filled,
    COUNT(Availability) AS Availability_filled,
    COUNT("Number of products sold") AS Number_of_products_sold_filled,
    COUNT("Revenue generated") AS Revenue_generated_filled,
    COUNT("Customer demographics") AS Customer_demographics_filled,
    COUNT("Stock levels") AS Stock_levels_filled,
    COUNT("Lead times") AS Lead_times_filled,
    COUNT("Order quantities") AS Order_quantities_filled,
    COUNT("Shipping times") AS Shipping_times_filled,
    COUNT("Shipping carriers") AS Shipping_carriers_filled,
    COUNT("Shipping costs") AS Shipping_costs_filled,
    COUNT("Supplier name") AS Supplier_name_filled,
    COUNT(Location) AS Location_filled,
    COUNT("Lead time") AS Lead_time_filled,
    COUNT("Production volumes") AS Production_volumes_filled,
    COUNT("Manufacturing lead time") AS Manufacturing_lead_time_filled,
    COUNT("Manufacturing costs") AS Manufacturing_costs_filled,
    COUNT("Inspection results") AS Inspection_results_filled,
    COUNT("Defect rates") AS Defect_rates_filled,
    COUNT("Transportation modes") AS Transportation_modes_filled,
    COUNT(Routes) AS Routes_filled,
    COUNT(Costs) AS Costs_filled
FROM supply_chain;

--To Check Duplicate Records
SELECT count(*) AS Duplicate_Rows
FROM (SELECT * 
       FROM supply_chain
	   GROUP BY
	   "Product type", SKU, Price, Availability, "Number of products sold","Revenue generated",
           "Shipping carriers","Customer demographics","Stock levels","Lead times",
	   "Order quantities","Shipping times","Shipping costs","Supplier name",Location,"Lead time",
           "Production volumes","Manufacturing lead time","Manufacturing costs","Inspection results",
           "Defect rates","Transportation modes",Routes,Costs
	   HAVING count(*)>1
	 ) AS Duplicates

--To Check Distinct SKU appearing more than once
SELECT count(*) AS SKU_Duplicates
FROM (SELECT SKU  
	  FROM supply_chain 
	  GROUP BY SKU 
	  HAVING count(SKU)>1) ;