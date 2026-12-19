--Total Revenue Generated
SELECT SUM(Price * "Number of products sold") AS Total_Revenue
FROM supply_chain;

--Total Revenue Generated
SELECT SUM(Price * "Number of products sold") AS Total_Revenue
FROM supply_chain;

--Average Manufacturing Lead Time
SELECT avg("Manufacturing lead time") FROM supply_chain;

--Average shipping time 
SELECT avg("Shipping times") From supply_chain;

--Average shipping Costs
SELECT avg("Shipping costs") FROM supply_chain;

--Average Defect Rate
SELECT avg("Defect rates") FROM supply_chain;
