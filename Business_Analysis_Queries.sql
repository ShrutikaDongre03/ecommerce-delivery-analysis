-- PROJECT: E-commerce Order Fulfillment & Delivery Performance Analysis
-- DATABASE: PostgreSQL
-- TABLE: shipments
-- TOTAL SQL BUSINESS ANALYSIS QUERIES: 25

select* from shipments;

--Queries--

--Category 1: Overall Delivery Performance

--1.Find the total number of shipments available in the shipments table.
select count(*) as Total_Number_of_shipments from shipments;

--2.Find the total number of shipments that reached customers on time.
select count(*) as Total_Number_of_shipments_Ontime from shipments
where "Reached.on.Time_Y.N"=0;

--3.Find the total number of shipments that did not reach customers on time.
select count(*) as Total_Number_of_Delay_shipments from shipments
where "Reached.on.Time_Y.N"=1;

--4.Calculate the overall percentage of shipments that reached customers on time.
select(select count(*) from shipments
where "Reached.on.Time_Y.N"=0)*100.0/
count(*)as on_time_delivery_percentage from shipments;

--5.Calculate the overall percentage of shipments that did not reach customers on time.
select(select count(*) from shipments
where "Reached.on.Time_Y.N"=1)*100.0/
count(*) as delay_delivery_percentage from shipments;

--Category 2 – Warehouse Performance

--6.Find the total number of shipments handled by each warehouse.
select "Warehouse_block", Count(*) from shipments
group by "Warehouse_block";

--7.Find the total number of delayed shipments handled by each warehouse.
select "Warehouse_block", Count(*) from shipments
where "Reached.on.Time_Y.N"=1
group by "Warehouse_block";

--8.Find the total number of on-time shipments handled by each warehouse.
select "Warehouse_block", Count(*) from shipments
where "Reached.on.Time_Y.N"=0
group by "Warehouse_block";

--9.Calculate the delay percentage for each warehouse.
SELECT
    "Warehouse_block",
    COUNT(CASE
        WHEN "Reached.on.Time_Y.N" = 1 THEN 1
    END) * 100.0 / COUNT(*) AS delay_delivery_percentage
FROM shipments
GROUP BY "Warehouse_block";

--10.Identify the warehouse with the highest delay percentage.
SELECT
    "Warehouse_block",
    COUNT(CASE
        WHEN "Reached.on.Time_Y.N" = 1 THEN 1
    END) * 100.0 / COUNT(*) AS delay_delivery_percentage
FROM shipments
GROUP BY "Warehouse_block"
order by delay_delivery_percentage desc limit 1;

--Category 3 – Shipment Mode Analysis

--11.Find the total number of shipments handled by each shipment mode.
select "Mode_of_Shipment", Count(*) from shipments
group by "Mode_of_Shipment";

--12.Find the total number of delayed shipments for each shipment mode.
select "Mode_of_Shipment", Count(*) from shipments
where "Reached.on.Time_Y.N"=1
group by "Mode_of_Shipment";

--13.Find the total number of on-time shipments for each shipment mode.
select "Mode_of_Shipment", Count(*) from shipments
where "Reached.on.Time_Y.N"=0
group by "Mode_of_Shipment";

--14.Calculate the delay percentage for each shipment mode.
SELECT
    "Mode_of_Shipment",
    COUNT(CASE
        WHEN "Reached.on.Time_Y.N" = 1 THEN 1
    END) * 100.0 / COUNT(*) AS delay_delivery_percentage
FROM shipments
GROUP BY "Mode_of_Shipment";

--15.Identify which shipment mode has the highest delay percentage.
SELECT
    "Mode_of_Shipment",
    COUNT(CASE
        WHEN "Reached.on.Time_Y.N" = 1 THEN 1
    END) * 100.0 / COUNT(*) AS delay_delivery_percentage
FROM shipments
GROUP BY "Mode_of_Shipment"
order by delay_delivery_percentage desc limit 1;

--Category 4 – Product & Discount Analysis

--16.Find the average product cost for each product importance category:
--Low
--Medium
--High
select "Product_importance", avg("Cost_of_the_Product") 
as avg_product_cost_by_product_importance
from shipments
group by "Product_importance";

--17.Calculate the average product weight for each shipment mode (Ship, Flight and Road).
select "Mode_of_Shipment", avg("Weight_in_gms") 
as avg_weight_in_gms_by_Mode_of_shipment
from shipments
group by "Mode_of_Shipment";

--18.Compare the average discount offered on:
-- On-time shipments (0)
-- Delayed shipments (1)
select "Reached.on.Time_Y.N",avg("Discount_offered")
as avg_discount_offered_on_time_or_not
from shipments
group by "Reached.on.Time_Y.N";

--19.Compare the number of on-time and delayed shipments across three discount groups.
SELECT
    CASE
        WHEN "Discount_offered" BETWEEN 1 AND 10 THEN 'Low'
        WHEN "Discount_offered" BETWEEN 11 AND 20 THEN 'Medium'
        ELSE 'High'
    END AS discount_range,

    CASE
        WHEN "Reached.on.Time_Y.N" = 0 THEN 'On-time'
        ELSE 'Delayed'
    END AS delivery_status,

    COUNT(*) AS total_shipments

FROM shipments

GROUP BY
    CASE
        WHEN "Discount_offered" BETWEEN 1 AND 10 THEN 'Low'
        WHEN "Discount_offered" BETWEEN 11 AND 20 THEN 'Medium'
        ELSE 'High'
    END,

    CASE
        WHEN "Reached.on.Time_Y.N" = 0 THEN 'On-time'
        ELSE 'Delayed'
    END

ORDER BY discount_range, delivery_status;

--20.Analyze delivery performance based on product importance.
SELECT
    "Product_importance",
    COUNT(*) AS total_shipments,

    COUNT(CASE
        WHEN "Reached.on.Time_Y.N" = 1 THEN 1
    END) AS delayed_shipments,

    COUNT(CASE
        WHEN "Reached.on.Time_Y.N" = 1 THEN 1
    END) * 100.0 / COUNT(*) AS delay_percentage

FROM shipments
GROUP BY "Product_importance"
ORDER BY delay_percentage DESC;


--Category 5 – Customer Behaviour Analysis

--21.Calculate the average customer rating for On-time and Delayed shipments separately.
select "Reached.on.Time_Y.N" ,avg("Customer_rating")as avg_customer_rating from shipments
group by "Reached.on.Time_Y.N";


--22.Calculate the average number of customer care calls for On-time and Delayed shipments separately.
select "Reached.on.Time_Y.N" ,avg("Customer_care_calls")as avg_customer_care_calls from shipments
group by "Reached.on.Time_Y.N";

--23.Write a SQL query to calculate the average number of prior purchases for On-time and Delayed shipments separately.
select "Reached.on.Time_Y.N" ,avg("Prior_purchases")as avg_prior_purchases from shipments
group by "Reached.on.Time_Y.N";

--24.Write a SQL query to calculate the number of shipments for each customer rating (1 to 5).
select "Customer_rating", count(*)as total_shipments from shipments
group by "Customer_rating"
order by "Customer_rating";

--25.Write a SQL query to calculate the average customer rating for each number of customer care calls.
select "Customer_care_calls", avg("Customer_rating")as avg_customer_rating_by_calls from shipments
group by "Customer_care_calls"
order by"Customer_care_calls";