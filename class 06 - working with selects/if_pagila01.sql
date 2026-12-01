SELECT
    customer_id,
    first_name,
    last_name,
    total_pagamentos,
    total_gasto
FROM 
customer
INNER JOIN (SELECT customer_id,
            COUNT(*) AS total_pagamentos,
            SUM(amount) AS total_gasto
            FROM payment
            GROUP BY customer_id
            ORDER BY total_gasto DESC, customer_id
            LIMIT 5)
USING(customer_id);