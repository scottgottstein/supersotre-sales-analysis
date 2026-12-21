--Check for minimum and maximum numbers in sales, quantity, discount and profit columns.
SELECT MIN(sales) AS min_sales, 
    MAX(sales) AS max_sales, 
    MIN(quantity) AS min_qty, 
    MAX(quantity) AS max_qty, 
    MIN(discount) AS min_disc, 
    MAX(discount) AS max_disc, 
    MIN(profit) AS min_profit, 
    MAX(profit) AS max_profit
FROM raw_superstore;
--Profit range shows a minimum of 0.44 and a maximum of 22638.48, no negative minimum should prove no returns have been made. Quatity range is reasonable with a minimu of one showing all orders have at least one items. Maximum discount shows 80% which seems very high for retail. Minimum profit shows a -6599.98 loss.Further investigation into discounts effect on profit is necessary.

--Compare discount bucket to avg profit for buck and line item per bucket.
SELECT discount, ROUND(AVG(profit),2) AS avg_profit, COUNT(*) AS disc_row_count
FROM raw_superstore
GROUP BY discount
ORDER BY discount ASC;
--Check returns discounts of 30% and above show a negative profit as compared to discounts under 30% which show a positive profit. Discounts could potentially be cutting into profit margins. 