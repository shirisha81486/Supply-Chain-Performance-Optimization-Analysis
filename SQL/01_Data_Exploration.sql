--TO Check Table Structure
PRAGMA TABLE_info(supply_chain);

--TO Count the NUmber of Rows
Select count(*) AS Total_Records from supply_chain;

--To check whether Table has Records
SELECT * FROM supply_chain
LIMIT 10;