
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Project: Small Business Sales and Profit Tracking System
-- Business Question: How does each sale compare with the previous sale?

SELECT
    sale_id,
    invoice_no,
    sale_revenue,
    LAG(sale_revenue) OVER (
        ORDER BY sale_id
    ) AS previous_sale_revenue,
    sale_revenue - LAG(sale_revenue) OVER (
        ORDER BY sale_id
    ) AS revenue_difference
FROM (
    SELECT
        s.sale_id,
        s.invoice_no,
        SUM(sd.quantity * sd.unit_price) AS sale_revenue
    FROM sales s
    JOIN sale_details sd
        ON s.sale_id = sd.sale_id
    WHERE s.status = 'COMPLETED'
    GROUP BY s.sale_id, s.invoice_no
)
ORDER BY sale_id;
