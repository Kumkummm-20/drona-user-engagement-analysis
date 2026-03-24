CREATE DATABASE drona_analysis;
USE drona_analysis;

-- 1. Daily Active Users
SELECT DATE(datetime) as date, COUNT(DISTINCT user_id) AS active_users
FROM activity
GROUP BY DATE(datetime)
ORDER BY date;

-- 2. Feature Usage
SELECT feature_grouped,feature_used, COUNT(*) AS usage_count
FROM activity
GROUP BY feature_used,feature_grouped
ORDER BY usage_count DESC;

-- 3. Peak Usage Time
SELECT HOUR(STR_TO_DATE(datetime, '%Y-%m-%dT%H:%i:%s')) AS hour,
COUNT(*) AS activity_count
FROM activity
GROUP BY hour
ORDER BY activity_count DESC;

-- 4. Engagement Segmentation
SELECT user_id,SUM(time_spent) AS total_time,
CASE 
    WHEN SUM(time_spent) > 400 THEN 'High'
    WHEN SUM(time_spent) > 200 THEN 'Medium'
    ELSE 'Low'
END AS engagement_level ,  COUNT(DISTINCT datetime) AS active_days
FROM activity
GROUP BY user_id
ORDER BY total_time DESC;

-- 5. Session engagement
SELECT user_id, COUNT(DISTINCT session_id) AS total_sessions
FROM activity
GROUP BY user_id
ORDER BY total_sessions DESC;

-- 6. Feature wise time spent
SELECT feature_used, feature_grouped , ROUND(AVG(time_spent),2) AS avg_time
FROM activity
GROUP BY feature_used,feature_grouped 
ORDER BY avg_time DESC;

-- 7. First vs Last Activity (User Behavior)
SELECT user_id,
MIN(datetime) AS first_activity,
MAX(datetime) AS last_activity
FROM activity
GROUP BY user_id;

