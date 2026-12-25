
-- =====================================================
-- GOOGLE MERCHANDISE STORE
-- Period: November 2020 - January 2021
-- =====================================================


-- 1. DAILY WEBSITE TRAFFIC PERFORMANCE
-- Business Question:
-- How does website traffic change over time?

SELECT
    event_date,
    total_events,
    page_views,
    sessions,
    unique_users,
    purchasers,
    ROUND(page_views::NUMERIC / NULLIF(sessions, 0), 2)
        AS page_views_per_session,
    ROUND(total_events::NUMERIC / NULLIF(unique_users, 0), 2)
        AS events_per_user
FROM daily_traffic
ORDER BY event_date;


-- 2. TRAFFIC PERFORMANCE BY DAY OF WEEK
-- Business Question:
-- Which days of the week generate the highest traffic?

SELECT
    EXTRACT(ISODOW FROM event_date) AS day_number,
    TO_CHAR(event_date, 'FMDay') AS day_of_week,
    ROUND(AVG(unique_users), 0) AS avg_daily_users,
    ROUND(AVG(sessions), 0) AS avg_daily_sessions,
    ROUND(AVG(page_views), 0) AS avg_daily_page_views,
    ROUND(AVG(purchasers), 0) AS avg_daily_purchasers
FROM daily_traffic
GROUP BY
    EXTRACT(ISODOW FROM event_date),
    TO_CHAR(event_date, 'FMDay')
ORDER BY day_number;


-- 3. ACQUISITION CHANNEL PERFORMANCE
-- Business Question:
-- Which acquisition sources generate the most users and purchasers?

SELECT
    source,
    medium,
    SUM(total_events) AS total_events,
    SUM(unique_users) AS unique_users,
    SUM(sessions) AS sessions,
    SUM(purchase_events) AS purchase_events,
    SUM(purchasers) AS purchasers,
    ROUND(
        SUM(purchasers)::NUMERIC
        / NULLIF(SUM(unique_users), 0) * 100, 2
    ) AS purchaser_share_pct
FROM traffic_sources
GROUP BY source, medium
ORDER BY unique_users DESC;


-- 4. PURCHASE FUNNEL ANALYSIS
-- Business Question:
-- How do users interact with each purchase stage?

SELECT
    event_name,
    total_events,
    unique_users,
    unique_sessions,
    ROUND(
        unique_users::NUMERIC
        / NULLIF(MAX(unique_users) OVER (), 0) * 100, 2
    ) AS relative_user_activity_pct
FROM conversion_funnel
ORDER BY
    CASE event_name
        WHEN 'view_item' THEN 1
        WHEN 'add_to_cart' THEN 2
        WHEN 'begin_checkout' THEN 3
        WHEN 'add_shipping_info' THEN 4
        WHEN 'add_payment_info' THEN 5
        WHEN 'purchase' THEN 6
        ELSE 7
    END;


-- 5. TOP PERFORMING WEBSITE PAGES
-- Business Question:
-- Which website pages attract the most visitors?

SELECT
    page_title,
    total_page_views,
    unique_users,
    unique_sessions,
    ROUND(
        total_page_views::NUMERIC
        / NULLIF(unique_users, 0), 2
    ) AS views_per_user,
    ROUND(
        total_page_views::NUMERIC
        / NULLIF(unique_sessions, 0), 2
    ) AS views_per_session
FROM top_pages
ORDER BY total_page_views DESC
LIMIT 20;


-- 6. DAILY REVENUE PERFORMANCE
-- Business Question:
-- How does purchase revenue change over time?

SELECT
    event_date,
    purchase_events,
    unique_purchasers,
    total_revenue_usd,
    average_purchase_revenue_usd,
    ROUND(
        total_revenue_usd
        / NULLIF(unique_purchasers, 0), 2
    ) AS revenue_per_purchaser
FROM daily_revenue
ORDER BY event_date;


-- 7. MONTHLY REVENUE ANALYSIS
-- Business Question:
-- Which months generate the highest purchase revenue?

SELECT
    DATE_TRUNC('month', event_date)::DATE AS revenue_month,
    SUM(purchase_events) AS total_purchase_events,
    SUM(unique_purchasers) AS total_purchasers,
    ROUND(SUM(total_revenue_usd)::NUMERIC, 2)
        AS total_revenue_usd,
    ROUND(AVG(average_purchase_revenue_usd)::NUMERIC, 2)
        AS avg_daily_purchase_revenue
FROM daily_revenue
GROUP BY DATE_TRUNC('month', event_date)
ORDER BY revenue_month;


-- 8. DEVICE AND BROWSER PURCHASE PERFORMANCE
-- Business Question:
-- Which devices, operating systems, and browsers generate the most purchases?

SELECT
    device_category,
    operating_system,
    browser,
    SUM(total_events) AS total_events,
    SUM(unique_users) AS unique_users,
    SUM(sessions) AS sessions,
    SUM(purchase_events) AS purchase_events,
    SUM(purchasers) AS purchasers,
    ROUND(
        SUM(purchasers)::NUMERIC
        / NULLIF(SUM(unique_users), 0) * 100, 2
    ) AS purchaser_share_pct
FROM device_analysis
GROUP BY
    device_category,
    operating_system,
    browser
ORDER BY purchasers DESC;


-- 9. TRAFFIC VS REVENUE PERFORMANCE
-- Business Question:
-- Does higher website traffic translate into more purchasers and revenue?

SELECT
    t.event_date,
    t.unique_users,
    t.sessions,
    t.page_views,
    t.purchasers,
    r.purchase_events,
    r.total_revenue_usd,
    ROUND(
        t.purchasers::NUMERIC
        / NULLIF(t.unique_users, 0) * 100, 2
    ) AS daily_purchaser_share_pct,
    ROUND(
        r.total_revenue_usd
        / NULLIF(t.unique_users, 0), 2
    ) AS revenue_per_user
FROM daily_traffic t
LEFT JOIN daily_revenue r
    ON t.event_date = r.event_date
ORDER BY t.event_date;


-- 10. MONTHLY PURCHASING ACTIVITY
-- Business Question:
-- How does purchasing activity change throughout the analysis period?

SELECT
    DATE_TRUNC('month', t.event_date)::DATE AS activity_month,
    SUM(t.unique_users) AS total_daily_users,
    SUM(t.sessions) AS total_sessions,
    SUM(t.purchasers) AS total_daily_purchasers,
    SUM(r.purchase_events) AS total_purchase_events,
    ROUND(SUM(r.total_revenue_usd)::NUMERIC, 2)
        AS total_revenue_usd,
    ROUND(
        SUM(t.purchasers)::NUMERIC
        / NULLIF(SUM(t.unique_users), 0) * 100, 2
    ) AS daily_purchaser_share_pct
FROM daily_traffic t
LEFT JOIN daily_revenue r
    ON t.event_date = r.event_date
GROUP BY DATE_TRUNC('month', t.event_date)
ORDER BY activity_month;

