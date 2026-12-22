-- Project 3: SaaS Revenue & Billing Analysis
-- Database: saas_portfolio (MySQL)
-- Tables: plans, accounts, subscriptions, invoices

USE saas_portfolio;

-- 1. Paid subscriptions and collected revenue by plan
SELECT
    p.plan_name,
    COUNT(DISTINCT s.sub_id) AS total_subscriptions,
    SUM(COALESCE(i.amount_paid, 0)) AS collected_revenue
FROM plans AS p
INNER JOIN subscriptions AS s
    ON p.plan_id = s.plan_id
INNER JOIN invoices AS i
    ON i.sub_id = s.sub_id
WHERE i.payment_status = 'Paid'
GROUP BY p.plan_name
ORDER BY collected_revenue DESC;

-- 2. Registered accounts without any subscription
SELECT
    a.account_id,
    a.company_name,
    a.country,
    a.signup_date
FROM accounts AS a
LEFT JOIN subscriptions AS s
    ON a.account_id = s.account_id
WHERE s.sub_id IS NULL
ORDER BY a.signup_date ASC;

-- 3. Invoice count and collected amount by payment status
SELECT
    payment_status,
    COUNT(invoice_id) AS total_invoices,
    SUM(COALESCE(amount_paid, 0)) AS collected_amount
FROM invoices
GROUP BY payment_status
ORDER BY collected_amount DESC;

-- 4. Monthly collected MRR and month-over-month growth percentage ('Paid' invoices)
WITH monthly_mrr AS (
    SELECT
        billing_month,
        SUM(amount_paid) AS monthly_revenue
    FROM invoices
    WHERE payment_status = 'Paid'
    GROUP BY billing_month
)
SELECT
    billing_month,
    monthly_revenue,
    LAG(monthly_revenue) OVER (ORDER BY billing_month) AS prev_month_revenue,
    ROUND(
        (monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY billing_month))
        / NULLIF(LAG(monthly_revenue) OVER (ORDER BY billing_month), 0) * 100,
        2
    ) AS mom_growth_pct
FROM monthly_mrr
ORDER BY billing_month ASC;
