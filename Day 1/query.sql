SELECT 
    product_id, 
    SUM(quantity * price) AS total_revenue
FROM 
    sales
WHERE 
    sale_date >= DATE_TRUNC('month', CURRENT_DATE - INTERVAL '1 month')
    AND sale_date < DATE_TRUNC('month', CURRENT_DATE)
GROUP BY 
    product_id
ORDER BY 
    total_revenue DESC
LIMIT 5;
