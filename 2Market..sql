SELECT 
    CASE
        WHEN income > 100000 THEN '100>'
        WHEN income BETWEEN 80000 AND 100000 THEN '80000-100000'
        WHEN income BETWEEN 50000 AND 80000 THEN '50000-80000'
        WHEN income BETWEEN 30000 AND 50000 THEN '30000-50000'
        WHEN income < 30000 THEN '<30,000'
    END AS income_range,
    COUNT(income)
FROM public.marketing_data
GROUP BY income_range


