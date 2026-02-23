-- Festival vs Non-Festival Performance


SELECT festival, COUNT(Order_ID) AS total_orders FROM zomato_deliveries
GROUP BY festival;
