
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Project: Small Business Sales and Profit Tracking System
-- Business Question: Which sales generated the highest revenue?

SELECT
    s.sale_id,
    s.invoice_no,
    SUM(sd.quantity * sd.unit_price) AS sale_revenue,
    RANK() OVER (
        ORDER BY SUM(sd.quantity * sd.unit_price) DESC
    ) AS sales_rank
FROM sales s
JOIN sale_details sd
    ON s.sale_id = sd.sale_id
WHERE s.status = 'COMPLETED'
GROUP BY s.sale_id, s.invoice_no
ORDER BY sales_rank;
