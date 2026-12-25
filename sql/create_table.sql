
-- 1. Daily Traffic
CREATE TABLE daily_traffic (
    event_date DATE,
    total_events BIGINT,
    page_views BIGINT,
    sessions BIGINT,
    unique_users BIGINT,
    purchasers BIGINT
);

-- 2. Traffic Sources
CREATE TABLE traffic_sources (
    source TEXT,
    medium TEXT,
    campaign TEXT,
    total_events BIGINT,
    unique_users BIGINT,
    sessions BIGINT,
    purchase_events BIGINT,
    purchasers BIGINT
);

-- 3. Conversion Funnel
CREATE TABLE conversion_funnel (
    event_name TEXT,
    total_events BIGINT,
    unique_users BIGINT,
    unique_sessions BIGINT
);

-- 4. Top Pages
CREATE TABLE top_pages (
    page_title TEXT,
    total_page_views BIGINT,
    unique_users BIGINT,
    unique_sessions BIGINT
);

-- 5. Daily Revenue
CREATE TABLE daily_revenue (
    event_date DATE,
    purchase_events BIGINT,
    unique_purchasers BIGINT,
    total_revenue_usd DOUBLE PRECISION,
    average_purchase_revenue_usd DOUBLE PRECISION
);

-- 6. Device Analysis
CREATE TABLE device_analysis (
    device_category TEXT,
    operating_system TEXT,
    browser TEXT,
    total_events BIGINT,
    unique_users BIGINT,
    sessions BIGINT,
    purchase_events BIGINT,
    purchasers BIGINT
);
