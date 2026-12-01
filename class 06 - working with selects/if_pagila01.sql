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

SELECT 
    customer_id,
    sum(amount) 
from payment 
group by customer_id 
having sum(amount)>150
order by sum(amount) DESC;

/*thats faster than a join*/
SELECT 
    customer_id,
    first_name,
    last_name,
    email
FROM customer
WHERE customer_id IN 
        (SELECT 
            customer_id 
        FROM(
            SELECT 
                customer_id, SUM(amount) 
            FROM payment
            GROUP BY customer_id
            HAVING SUM(amount) > 150
            ORDER BY SUM(amount) DESC)
);

SELECT MIN (duracao_media) FROM (
    SELECT ROUND(AVG(length), 2) AS duracao_media
    FROM film
    WHERE length < 60
    GROUP BY rating
);

SELECT MAX (duracao_media) FROM (
    SELECT ROUND(AVG(length), 2) AS duracao_media
    FROM film
    WHERE length < 60
    GROUP BY rating
);

    SELECT title from film
        WHERE
            length >= 
            (SELECT MIN (duracao_media) FROM (
                SELECT ROUND(AVG(length), 2) AS duracao_media
                FROM film
                WHERE length < 60
                GROUP BY rating
            ));

    AND 
    lenght <= 
    (SELECT MAX (duracao_media) FROM (
            SELECT ROUND(AVG(length), 2) AS duracao_media
            FROM film
            WHERE length < 60
            GROUP BY rating
    ));

