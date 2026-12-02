-- 1. Create and select the database
CREATE DATABASE IF NOT EXISTS marketing_db;
USE marketing_db;

-- 2. Create the raw logs table
CREATE TABLE IF NOT EXISTS marketing_raw_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    activity_date DATETIME NOT NULL,
    campaign_id VARCHAR(50) NOT NULL,
    campaign_name VARCHAR(150) NOT NULL,
    channel VARCHAR(50) NOT NULL,
    impressions INT DEFAULT 0,
    clicks INT DEFAULT 0,
    conversions INT DEFAULT 0,
    spend DECIMAL(10, 2) DEFAULT 0.00,
    attributed_revenue DECIMAL(10, 2) DEFAULT 0.00
);

-- 3. Insert sample data to test your dashboard
INSERT INTO marketing_raw_logs 
    (activity_date, campaign_id, campaign_name, channel, impressions, clicks, conversions, spend, attributed_revenue)
VALUES
    ('2025-01-05 10:15:00', 'CMP-101', 'Winter Sale Search', 'Paid Search', 15000, 1200, 85, 450.00, 3200.00),
    ('2025-01-05 14:30:00', 'CMP-101', '  winter sale search ', 'Paid Search', 5000, 400, 25, 150.00, 950.00),
    ('2025-01-06 09:00:00', 'CMP-102', 'Brand Awareness Video', 'Social Media', 45000, 900, 15, 600.00, 750.00),
    ('2025-01-06 16:45:00', 'CMP-103', 'VIP Newsletter Promo', 'Email', 8000, 1600, 140, 50.00, 4900.00),
    ('2025-01-07 11:20:00', 'CMP-102', 'Brand Awareness Video', 'Social Media', 38000, 810, 18, 520.00, 900.00);

-- 4. Create the aggregated view for Power BI (Step 1)
CREATE OR REPLACE VIEW vw_campaign_performance AS
SELECT 
    CAST(activity_date AS DATE) AS campaign_date,
    campaign_id,
    TRIM(UPPER(campaign_name)) AS campaign_name,
    channel,
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks,
    SUM(conversions) AS total_conversions,
    SUM(spend) AS total_spend,
    SUM(attributed_revenue) AS total_revenue
FROM marketing_raw_logs
WHERE activity_date >= '2025-01-01'
GROUP BY 
    CAST(activity_date AS DATE),
    campaign_id,
    TRIM(UPPER(campaign_name)),
    channel;

-- 5. Verify the output
SELECT * FROM vw_campaign_performance;

CREATE VIEW vw_campaign_performance AS
SELECT 
    CAST(activity_date AS DATE) AS campaign_date,
    campaign_id,
    TRIM(UPPER(campaign_name)) AS campaign_name,
    channel,
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks,
    SUM(conversions) AS total_conversions,
    SUM(spend) AS total_spend,
    SUM(attributed_revenue) AS total_revenue
FROM marketing_raw_logs
WHERE activity_date >= '2025-01-01'
GROUP BY 
    CAST(activity_date AS DATE),
    campaign_id,
    TRIM(UPPER(campaign_name)),
    channel;